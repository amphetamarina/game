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
using System.Runtime.InteropServices.JavaScript;
using System.Runtime.Versioning;
using System.Threading.Tasks;
using OpenRA.Network;
using OpenRA.Server;

namespace OpenRA.Web
{
	/// <summary>
	/// The session transport of the browser host: no server process, no relay. The host's page runs the
	/// game server in memory (InPageServer), its own client joins it over an in-memory loopback, and
	/// the guest's client reaches it over a WebRTC DataChannel.
	/// </summary>
	/// <remarks>
	/// The page module "playra-rtc" owns the RTCPeerConnection and the DataChannel and answers two
	/// questions: what is the invite code (an offer, SDP plus gathered ICE candidates) and what is the
	/// answer code. The codes are exchanged out of band (the players paste them), which is what makes
	/// the whole thing serverless.
	/// </remarks>
	[SupportedOSPlatform("browser")]
	public static partial class SessionTransport
	{
		const string ModuleName = "playra-rtc";

		// The endpoint names the page gives the two connections the factory must build. They never
		// reach a socket: the factory below answers both itself.
		public const string HostEndpoint = "inpage";
		public const string GuestEndpoint = "rtc";

		static InPageServer inPage;
		static InPageServer.RemoteEnd hostEnd;
		static GuestEnd guestEnd;
		static bool guestChannelOpen;
		static readonly System.Collections.Generic.Queue<byte[]> pendingGuestMessages = new();

		/// <summary>The server's end of the guest's DataChannel, or null until the channel opens.</summary>
		public static InPageServer.RemoteEnd HostEnd => hostEnd;

		[JSImport("createOffer", ModuleName)]
		[return: JSMarshalAs<JSType.Promise<JSType.String>>]
		private static partial Task<string> JsCreateOffer();

		[JSImport("acceptOffer", ModuleName)]
		[return: JSMarshalAs<JSType.Promise<JSType.String>>]
		private static partial Task<string> JsAcceptOffer(string code);

		[JSImport("acceptAnswer", ModuleName)]
		[return: JSMarshalAs<JSType.Promise<JSType.Void>>]
		private static partial Task JsAcceptAnswer(string code);

		[JSImport("send", ModuleName)]
		private static partial void JsSend([JSMarshalAs<JSType.MemoryView>] ArraySegment<byte> data);

		[JSImport("close", ModuleName)]
		private static partial void JsClose();

		/// <summary>
		/// Starts the match server inside this page and joins the host's own client to it. The map is a
		/// map uid, or empty to let the server pick a suitable one. Returns the map uid the server chose.
		/// </summary>
		[JSExport]
		public static string HostSession(string map)
		{
			if (inPage != null)
				throw new InvalidOperationException("This page is already hosting a session.");

			inPage = InPageServer.Start(Game.ModData, map ?? "");
			Game.RemoteDirectConnect(new ConnectionTarget(HostEndpoint, 1));
			return inPage.Server.LobbyInfo.GlobalSettings.Map;
		}

		/// <summary>
		/// Minutes the match lasts once it starts (the "timelimit" lobby option). Empty, the default,
		/// leaves the lobby default of 0: no time limit. The end-to-end test sets 1 so it can watch
		/// the match end without waiting.
		/// </summary>
		[JSExport]
		public static void SetTimeLimit(string minutes)
		{
			OpenRA.Mods.Common.Server.MatchAutoStart.TimeLimit = minutes;
		}

		/// <summary>Builds the invite code (offer + ICE candidates) the host gives the guest.</summary>
		[JSExport]
		public static Task<string> CreateInvite() => JsCreateOffer();

		/// <summary>Takes the guest's answer code and completes the connection.</summary>
		[JSExport]
		public static Task AcceptAnswer(string code) => JsAcceptAnswer(code);

		/// <summary>
		/// On the guest: takes the host's invite code and returns the answer code to give back. The
		/// guest's own client is joined to the host by <see cref="JoinSession"/>.
		/// </summary>
		[JSExport]
		public static Task<string> AcceptInvite(string code) => JsAcceptOffer(code);

		/// <summary>On the guest: joins this page's client to the host over the DataChannel.</summary>
		[JSExport]
		public static void JoinSession()
		{
			guestEnd = null;
			guestChannelOpen = false;
			pendingGuestMessages.Clear();
			Game.RemoteDirectConnect(new ConnectionTarget(GuestEndpoint, 1));
		}

		/// <summary>The transport factory for both session endpoints; anything else goes to the relay.</summary>
		public static IStreamTransport Open(DnsEndPoint endpoint, IStreamTransportListener listener)
		{
			if (endpoint.Host == HostEndpoint && inPage != null)
				return inPage.ConnectLoopback(listener);

			if (endpoint.Host == GuestEndpoint)
			{
				guestEnd = new GuestEnd(listener);
				if (guestChannelOpen)
					guestEnd.Open();

				// Bytes that arrived before the client was connected (the host's handshake, sent the
				// moment the channel opened) are delivered now.
				while (pendingGuestMessages.Count > 0)
					guestEnd.Receive(pendingGuestMessages.Dequeue());

				return guestEnd;
			}

			return WebSocketTransport.Open(endpoint, listener);
		}

		// --- Host side: the server's end of the guest's DataChannel. ---

		/// <summary>Called by the page when the guest's DataChannel opens.</summary>
		[JSExport]
		public static void OnHostChannel()
		{
			if (inPage == null || hostEnd != null)
				return;

			hostEnd = new InPageServer.RemoteEnd(
				data => JsSend(data),
				() => JsClose());

			inPage.AcceptRemote(hostEnd, new IPEndPoint(IPAddress.Loopback, 0));
		}

		[JSExport]
		public static void OnHostMessage(byte[] data)
		{
			hostEnd?.Receive(data);
		}

		[JSExport]
		public static void OnHostClose(string reason, string error)
		{
			hostEnd?.StreamClosed();
		}

		// --- Guest side: the client's end of the DataChannel. ---

		[JSExport]
		public static void OnGuestOpen()
		{
			guestChannelOpen = true;
			guestEnd?.Open();
		}

		[JSExport]
		public static void OnGuestMessage(byte[] data)
		{
			if (guestEnd == null)
				pendingGuestMessages.Enqueue(data);
			else
				guestEnd.Receive(data);
		}

		[JSExport]
		public static void OnGuestClose(string reason, string error)
		{
			// error is a sentence for the player when the connection was lost (the host left or the
			// network dropped); null when the player closed the session themselves.
			guestEnd?.Closed(reason, error);
		}

		/// <summary>Runs one frame of the in-page server, if this page is hosting.</summary>
		public static void Tick()
		{
			var server = InPageServer.Current;
			if (server == null)
			{
				hostEnd = null;
				return;
			}

			server.Tick();
		}

		sealed class GuestEnd : IStreamTransport
		{
			readonly IStreamTransportListener listener;
			bool closed;

			public GuestEnd(IStreamTransportListener listener)
			{
				this.listener = listener;
			}

			public void Send(ArraySegment<byte> data)
			{
				if (!closed)
					JsSend(data);
			}

			public void Close()
			{
				if (closed)
					return;

				closed = true;
				JsClose();
			}

			public void Open()
			{
				if (!closed)
					listener.OnOpen();
			}

			public void Receive(byte[] data)
			{
				if (!closed)
					listener.OnReceive(data);
			}

			public void Closed(string reason, string error)
			{
				if (closed)
					return;

				closed = true;
				listener.OnClose(reason, error);
			}
		}
	}
}
