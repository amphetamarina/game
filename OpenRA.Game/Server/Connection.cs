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
using System.Collections.Concurrent;
using System.Collections.Generic;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.Net;
using System.Net.Sockets;
using System.Threading;
using OpenRA.Network;

namespace OpenRA.Server
{
	public sealed class Connection : IDisposable
	{
		public const int MaxOrderLength = 131072;

		// Cap ping history at 15 seconds as a balance between expiring stale state and having enough data for decent statistics
		const int MaxPingSamples = 15;

		public readonly int PlayerIndex;
		public readonly string AuthToken;
		public readonly EndPoint EndPoint;
		public readonly Stopwatch ConnectionTimer = Stopwatch.StartNew();

		public long TimeSinceLastResponse => Game.RunTime - lastReceivedTime;

		public bool TimeoutMessageShown;
		public bool Validated;
		public int LastOrdersFrame;

		long lastReceivedTime = 0;

		readonly BlockingCollection<byte[]> sendQueue = [];
		readonly Queue<int> pingHistory = [];

		// Set when the connection runs over a byte stream instead of a socket (the in-page server, whose
		// clients arrive over a WebRTC DataChannel). Such a connection has no thread: the host feeds it
		// bytes with Receive() and calls Tick() once per frame.
		readonly Server server;
		readonly IStreamTransport stream;
		readonly List<byte> streamReadBuffer = [];
		ReceiveState streamState = ReceiveState.Header;
		int streamExpectLength = 8;
		int streamFrame;
		readonly Stopwatch streamLastPingSent = Stopwatch.StartNew();

		// endPoint is the client's address: the socket's remote end point, or the one named by a trusted proxy.
		public Connection(Server server, Socket socket, EndPoint endPoint, string authToken)
		{
			PlayerIndex = server.ChooseFreePlayerIndex();
			AuthToken = authToken;
			EndPoint = endPoint;

			new Thread(SendReceiveLoop)
			{
				Name = $"Client communication ({EndPoint}",
				IsBackground = true
			}.Start((server, socket));
		}

		// A connection over a byte stream, driven by the host (no socket, no thread).
		public Connection(Server server, IStreamTransport stream, EndPoint endPoint, string authToken)
		{
			PlayerIndex = server.ChooseFreePlayerIndex();
			AuthToken = authToken;
			EndPoint = endPoint;
			this.server = server;
			this.stream = stream;

			if (stream is InPageServer.ServerEnd end)
				end.Connection = this;
			else if (stream is InPageServer.RemoteEnd remote)
				remote.Connection = this;
		}

		/// <summary>True when this connection runs over a byte stream instead of a socket.</summary>
		public bool IsStream => stream != null;

		/// <summary>The client's end of a stream was closed: drop the client.</summary>
		public void StreamClosed()
		{
			server.OnConnectionDisconnect(this);
		}

		/// <summary>Bytes from the client, in stream mode. Called on the host's thread.</summary>
		public void Receive(byte[] data)
		{
			if (data.Length == 0)
				return;

			lastReceivedTime = Game.RunTime;
			TimeoutMessageShown = false;
			streamReadBuffer.AddRange(data);
			ParseStream();
		}

		/// <summary>Once per frame in stream mode: sends the server's ping and parses what has arrived.</summary>
		public void Tick()
		{
			if (streamLastPingSent.ElapsedMilliseconds > 1000 && TrySendData(CreatePingFrame()))
				streamLastPingSent.Restart();
		}

		void ParseStream()
		{
			try
			{
				while (streamReadBuffer.Count >= streamExpectLength)
				{
					var bytes = streamReadBuffer.GetRange(0, streamExpectLength).ToArray();
					streamReadBuffer.RemoveRange(0, streamExpectLength);

					if (streamState == ReceiveState.Header)
					{
						streamExpectLength = BitConverter.ToInt32(bytes, 0) - 4;
						streamFrame = BitConverter.ToInt32(bytes, 4);
						streamState = ReceiveState.Data;

						if (streamExpectLength < 0 || (server.IsMultiplayer && streamExpectLength > MaxOrderLength))
						{
							Log.Write("server", $"Closing connection to {EndPoint} because of excessive order length: {streamExpectLength}");
							server.OnConnectionDisconnect(this);
							return;
						}
					}
					else
					{
						if (streamExpectLength == 10 && bytes[0] == (byte)OrderType.Ping)
						{
							if (pingHistory.Count == MaxPingSamples)
								pingHistory.Dequeue();

							pingHistory.Enqueue((int)(Game.RunTime - BitConverter.ToInt64(bytes, 1)));
							server.OnConnectionPing(this, pingHistory.ToArray(), bytes[9]);
						}
						else
							server.OnConnectionPacket(this, streamFrame, bytes);

						streamExpectLength = 8;
						streamState = ReceiveState.Header;
					}
				}
			}
			catch (Exception e)
			{
				Log.Write("server", $"Closing connection to {EndPoint} because of an invalid stream: {e.Message}");
				server.OnConnectionDisconnect(this);
			}
		}

		static byte[] CreatePingFrame()
		{
			var ms = new MemoryStream(21);
			ms.Write(13);
			ms.Write(0);
			ms.Write(0);
			ms.WriteByte((byte)OrderType.Ping);
			ms.Write(Game.RunTime);
			return ms.GetBuffer();
		}

		void SendReceiveLoop(object s)
		{
			var (server, socket) = ((Server, Socket))s;
			socket.Blocking = false;
			socket.NoDelay = true;

			var receiveBuffer = new byte[1024];
			var readBuffer = new List<byte>();
			var state = ReceiveState.Header;
			var expectLength = 8;
			var frame = 0;
			var lastPingSent = Stopwatch.StartNew();

			try
			{
				while (true)
				{
					// Wait up to 100ms for data to arrive before checking for data to send
					if (socket.Poll(100000, SelectMode.SelectRead))
					{
						var read = socket.Receive(receiveBuffer);
						if (read == 0)
						{
							// Empty packet signals that the client has been dropped
							return;
						}

						if (read > 0)
						{
							readBuffer.AddRange(receiveBuffer.Take(read));
							lastReceivedTime = Game.RunTime;
							TimeoutMessageShown = false;
						}

						while (readBuffer.Count >= expectLength)
						{
							var bytes = readBuffer.GetRange(0, expectLength).ToArray();
							readBuffer.RemoveRange(0, expectLength);

							switch (state)
							{
								case ReceiveState.Header:
								{
									expectLength = BitConverter.ToInt32(bytes, 0) - 4;
									frame = BitConverter.ToInt32(bytes, 4);
									state = ReceiveState.Data;

									if (expectLength < 0 || (server.IsMultiplayer && expectLength > MaxOrderLength))
									{
										Log.Write("server", $"Closing socket connection to {EndPoint} because of excessive order length: {expectLength}");
										return;
									}

									break;
								}

								case ReceiveState.Data:
								{
									// Ping packets are sent and processed internally within this thread to reduce
									// server-introduced latencies from polling loops
									if (expectLength == 10 && bytes[0] == (byte)OrderType.Ping)
									{
										if (pingHistory.Count == MaxPingSamples)
											pingHistory.Dequeue();

										pingHistory.Enqueue((int)(Game.RunTime - BitConverter.ToInt64(bytes, 1)));
										server.OnConnectionPing(this, pingHistory.ToArray(), bytes[9]);
									}
									else
										server.OnConnectionPacket(this, frame, bytes);

									expectLength = 8;
									state = ReceiveState.Header;

									break;
								}
							}
						}
					}

					// Client has been dropped by the server
					if (sendQueue.IsCompleted)
						return;

					// Regularly check player ping
					if (lastPingSent.ElapsedMilliseconds > 1000 && TrySendData(CreatePingFrame()))
						lastPingSent.Restart();

					// Send all data immediately, we will block again on read
					while (sendQueue.TryTake(out var data, 0))
					{
						var start = 0;
						var length = data.Length;

						// Non-blocking sends are free to send only part of the data
						while (start < length)
						{
							var sent = socket.Send(data, start, length - start, SocketFlags.None, out var error);
							if (error == SocketError.WouldBlock)
							{
								Log.Write("server", $"Non-blocking send of {length - start} bytes failed. Falling back to blocking send.");
								socket.Blocking = true;
								sent = socket.Send(data, start, length - start, SocketFlags.None);
								socket.Blocking = false;
							}
							else if (error != SocketError.Success)
								throw new SocketException((int)error);

							start += sent;
						}
					}
				}
			}
			catch (SocketException e)
			{
				Log.Write("server", $"Closing socket connection to {EndPoint} because of socket error: {e}");
			}
			finally
			{
				server.OnConnectionDisconnect(this);
				socket.Dispose();
			}
		}

		public bool TrySendData(byte[] data)
		{
			if (stream != null)
			{
				if (sendQueue.IsAddingCompleted)
					return false;

				stream.Send(new ArraySegment<byte>(data));
				return true;
			}

			if (sendQueue.IsAddingCompleted)
				return false;

			try
			{
				sendQueue.Add(data);
				return true;
			}
			catch (InvalidOperationException)
			{
				// Occurs if the collection is marked completed for adding by another thread.
				return false;
			}
		}

		public void Dispose()
		{
			// Tell the sendReceiveThread that the socket should be closed
			sendQueue.CompleteAdding();
			stream?.Close();
		}
	}

	public enum ReceiveState { Header, Data }
}
