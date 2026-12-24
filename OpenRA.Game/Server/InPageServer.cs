#region Copyright & License Information
/*
 * Copyright (c) The OpenRA Developers and Contributors
 * This file is part of OpenRA, which is free software. It is made
 * available to you under the terms of the GNU General Public License
 * as published by the Free Software Foundation, either version 3 of
 * the License, or (at your option) any later version. For more
 * information, see COPYING.
 */
#endregion

using System;
using System.Net;
using OpenRA.Network;

namespace OpenRA.Server
{
	/// <summary>
	/// Runs an OpenRA game server inside the browser page that hosts a match.
	/// The server is the same class the dedicated server uses, but with no sockets and no threads:
	/// the host feeds it connections over byte streams (a WebRTC DataChannel for the guest, and an
	/// in-memory loopback for the host's own client) and calls Tick() once per frame.
	/// </summary>
	public sealed class InPageServer
	{
		/// <summary>The live in-page server, or null. Set by Start and cleared when it shuts down.</summary>
		public static InPageServer Current { get; private set; }

		public OpenRA.Server.Server Server { get; private set; }

		/// <summary>True once the server has been asked to shut down.</summary>
		public bool Stopped => Server == null || Server.State == ServerState.ShuttingDown;

		public static InPageServer Start(ModData modData, string map)
		{
			if (Current != null)
				throw new InvalidOperationException("An in-page server is already running.");

			var settings = new ServerSettings
			{
				Name = "10 Minutes of Dune",
				Map = map,
				ListenPort = 0,
				AdvertiseOnline = false,
				AdvertiseOnLocalNetwork = false,
				EnableGeoIP = false,
				EnableLintChecks = false,
				ShareAnonymizedIPs = false,
				RecordReplays = false
			};

			var instance = new InPageServer
			{
				Server = new OpenRA.Server.Server(settings, modData, ServerType.Multiplayer)
			};

			Current = instance;
			return instance;
		}

		/// <summary>Once per browser frame: drains the server's events and ticks its traits.</summary>
		public void Tick()
		{
			if (Server == null)
				return;

			Server.Tick();

			if (Server.State == ServerState.ShuttingDown)
				Current = null;
		}

		/// <summary>
		/// A client connection whose bytes never leave the page: the host's own client joins its own
		/// server through this. Returns the client side; the server side is handed to the server.
		/// </summary>
		public IStreamTransport ConnectLoopback(IStreamTransportListener listener)
		{
			var client = new ClientEnd(listener);
			var server = new ServerEnd();
			client.Peer = server;
			server.Peer = client;

			Server.AcceptStreamConnection(server, new IPEndPoint(IPAddress.Loopback, 0));
			return client;
		}

		/// <summary>Accepts a remote client whose bytes arrive over a stream (a WebRTC DataChannel).</summary>
		public void AcceptRemote(IStreamTransport serverSide, EndPoint endPoint)
		{
			Server.AcceptStreamConnection(serverSide, endPoint);
		}

		/// <summary>
		/// The server's end of a remote client's stream: the guest's WebRTC DataChannel. The page owns the
		/// channel and gives it to us as two delegates (send bytes, close); the page calls Receive() when
		/// a message arrives and StreamClosed() when the channel closes.
		/// </summary>
		public sealed class RemoteEnd : IStreamTransport
		{
			public Connection Connection;
			readonly Action<ArraySegment<byte>> send;
			readonly Action close;
			bool closed;

			public RemoteEnd(Action<ArraySegment<byte>> send, Action close)
			{
				this.send = send;
				this.close = close;
			}

			public void Send(ArraySegment<byte> data)
			{
				if (!closed)
					send(data);
			}

			public void Close()
			{
				if (closed)
					return;

				closed = true;
				close();
			}

			/// <summary>Bytes from the remote client (called by the page when a DataChannel message arrives).</summary>
			public void Receive(byte[] data)
			{
				if (!closed)
					Connection?.Receive(data);
			}

			/// <summary>The DataChannel closed (called by the page).</summary>
			public void StreamClosed()
			{
				if (closed)
					return;

				closed = true;
				Connection?.StreamClosed();
			}
		}

		/// <summary>The server's end of an in-memory byte stream.</summary>
		internal sealed class ServerEnd : IStreamTransport
		{
			public ClientEnd Peer;
			public Connection Connection;
			bool closed;

			public void Send(ArraySegment<byte> data)
			{
				if (closed)
					return;

				var copy = new byte[data.Count];
				Buffer.BlockCopy(data.Array, data.Offset, copy, 0, data.Count);
				Peer.Deliver(copy);
			}

			public void Close()
			{
				if (closed)
					return;

				closed = true;
				Peer.ClosedByServer("The host closed the connection");
			}
		}

		/// <summary>The client's end of an in-memory byte stream.</summary>
		internal sealed class ClientEnd : IStreamTransport
		{
			public ServerEnd Peer;
			readonly IStreamTransportListener listener;
			bool closed;

			public ClientEnd(IStreamTransportListener listener)
			{
				this.listener = listener;
			}

			public void Send(ArraySegment<byte> data)
			{
				if (closed)
					return;

				var copy = new byte[data.Count];
				Buffer.BlockCopy(data.Array, data.Offset, copy, 0, data.Count);
				Peer.Connection?.Receive(copy);
			}

			public void Close()
			{
				if (closed)
					return;

				closed = true;
				Peer.Connection?.StreamClosed();
			}

			public void Deliver(byte[] data)
			{
				if (!closed)
					listener.OnReceive(data);
			}

			public void ClosedByServer(string reason)
			{
				if (closed)
					return;

				closed = true;
				listener.OnClose(reason, null);
			}
		}
	}
}
