// Copyright (c) The OpenRA Developers and Contributors
// This file is part of OpenRA, which is free software. It is made
// available to you under the terms of the GNU General Public License
// as published by the Free Software Foundation, either version 3 of
// the License, or (at your option) any later version. For more
// information, see COPYING.

// The serverless session transport: one RTCPeerConnection and one DataChannel, with the offer and
// the answer exchanged out of band as text codes (the players paste them). The page module
// "playra-rtc" is imported by SessionTransport.cs; the game's bytes travel over the DataChannel.
//
// Two roles:
//   host  - creates the offer (the invite code), accepts the answer, and its page runs the game
//           server; the server's end of the channel is InPageServer.RemoteEnd.
//   guest - accepts the invite code, returns the answer code, and its client talks to the host's
//           server through the channel.

// A public STUN server only tells each side its own public address; no traffic goes through it.
// Without it, two players behind different NATs cannot find each other.
const STUN_SERVERS = [{ urls: 'stun:stun.l.google.com:19302' }];

// The ICE servers for a build: STUN always, plus the TURN relay the build names (data/build.json
// "turn": { urls, username, credential }), which is what gets two players behind strict symmetric
// NATs connected. A TURN server relays the game's bytes, so it costs bandwidth; without one the
// connection is STUN only and may fail.
const iceServersFor = build => {
	const turn = build && build.turn;
	if (!turn || !turn.urls || !turn.urls.length)
		return STUN_SERVERS;

	return STUN_SERVERS.concat([{ urls: turn.urls, username: turn.username, credential: turn.credential }]);
};

// How long to wait for ICE gathering before giving up and sending the code as it is (the
// candidates that have arrived are in the SDP; the rest would need trickle ICE, which a single
// pasted code cannot carry).
const GATHER_TIMEOUT_MS = 4000;

// The codes travel in chat and, for the invite, in a URL hash, so they are base64url: no +, / or =
// to be escaped or broken by a chat app. decode accepts the plain base64 of older codes too.
const encode = value => btoa(unescape(encodeURIComponent(JSON.stringify(value))))
	.replace(/\+/g, '-').replace(/\//g, '_').replace(/=+$/, '');
const decode = text => {
	const b64 = text.trim().replace(/-/g, '+').replace(/_/g, '/');
	return JSON.parse(decodeURIComponent(escape(atob(b64 + '='.repeat((4 - b64.length % 4) % 4)))));
};

function waitForIce(pc) {
	return new Promise(resolve => {
		if (pc.iceGatheringState === 'complete') {
			resolve();
			return;
		}

		const done = () => {
			clearTimeout(timer);
			pc.removeEventListener('icegatheringstatechange', onChange);
			resolve();
		};

		const onChange = () => {
			if (pc.iceGatheringState === 'complete')
				done();
		};

		const timer = setTimeout(done, GATHER_TIMEOUT_MS);
		pc.addEventListener('icegatheringstatechange', onChange);
	});
}

// getTransport() returns the SessionTransport exports (OpenRA.Web.SessionTransport); build is
// data/build.json, read for its TURN relay.
export function createRtcModule(getTransport, build) {
	const iceServers = iceServersFor(build);
	let pc = null;
	let channel = null;
	let role = null;
	let closed = false;

	// The channel closed, or the peer connection failed under it (the host closed the tab, the
	// network dropped): tell the engine once, so the guest sees "the host left" instead of a frozen
	// battlefield.
	let ended = false;
	const end = (reason, error) => {
		if (ended || closed)
			return;

		ended = true;
		if (role === 'host')
			getTransport().OnHostClose(reason, error);
		else
			getTransport().OnGuestClose(reason, error);
	};

	const wireChannel = ch => {
		ch.binaryType = 'arraybuffer';
		ch.onopen = () => {
			if (role === 'host')
				getTransport().OnHostChannel();
			else
				getTransport().OnGuestOpen();
		};

		ch.onmessage = e => {
			const bytes = new Uint8Array(e.data);
			if (role === 'host')
				getTransport().OnHostMessage(bytes);
			else
				getTransport().OnGuestMessage(bytes);
		};

		ch.onclose = () => end(
			role === 'host' ? 'O convidado saiu' : 'Quem hospedou saiu',
			role === 'host' ? 'O outro jogador saiu da partida.' : 'Quem hospedou saiu da partida. Recarregue a página para hospedar ou entrar de novo.');
	};

	const newPeer = () => {
		pc = new RTCPeerConnection({ iceServers });
		pc.onconnectionstatechange = () => {
			if (!pc || closed || pc.connectionState !== 'failed' && pc.connectionState !== 'disconnected')
				return;

			console.warn(`[playra] session connection ${pc.connectionState}`);
			// disconnected can recover on its own; failed cannot. Give disconnected a moment.
			if (pc.connectionState === 'failed')
				end('A conexão falhou', 'A conexão com o outro jogador foi perdida. Recarregue a página para hospedar ou entrar de novo.');
			else {
				const peer = pc;
				setTimeout(() => {
					if (pc === peer && !closed && peer.connectionState === 'disconnected')
						end('A conexão caiu', 'A conexão com o outro jogador foi perdida. Recarregue a página para hospedar ou entrar de novo.');
				}, 5000);
			}
		};

		return pc;
	};

	const codeOf = description => encode({ type: description.type, sdp: description.sdp });

	return {
		// Host: returns the invite code.
		async createOffer() {
			role = 'host';
			closed = false;
			ended = false;
			newPeer();
			channel = pc.createDataChannel('game', { ordered: true });
			wireChannel(channel);
			const offer = await pc.createOffer();
			await pc.setLocalDescription(offer);
			await waitForIce(pc);
			return codeOf(pc.localDescription);
		},

		// Host: takes the guest's answer code.
		async acceptAnswer(code) {
			const answer = decode(code);
			await pc.setRemoteDescription({ type: answer.type, sdp: answer.sdp });
		},

		// Guest: takes the host's invite code and returns the answer code.
		async acceptOffer(code) {
			role = 'guest';
			closed = false;
			ended = false;
			newPeer();
			pc.ondatachannel = e => {
				channel = e.channel;
				wireChannel(channel);
			};

			const offer = decode(code);
			await pc.setRemoteDescription({ type: offer.type, sdp: offer.sdp });
			const answer = await pc.createAnswer();
			await pc.setLocalDescription(answer);
			await waitForIce(pc);
			return codeOf(pc.localDescription);
		},

		send(view) {
			if (channel && channel.readyState === 'open')
				channel.send(view.slice());
		},

		// True while a session is open: the host's tab is the server, so leaving it ends the match
		// for both players and the page asks before unloading.
		active() {
			return pc !== null && !closed;
		},

		close() {
			closed = true;
			try {
				if (channel)
					channel.close();
			} catch (e) { /* already closed */ }

			try {
				if (pc)
					pc.close();
			} catch (e) { /* already closed */ }

			channel = null;
			pc = null;
		},
	};
}
