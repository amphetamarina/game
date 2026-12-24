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
const ICE_SERVERS = [{ urls: 'stun:stun.l.google.com:19302' }];

// How long to wait for ICE gathering before giving up and sending the code as it is (the
// candidates that have arrived are in the SDP; the rest would need trickle ICE, which a single
// pasted code cannot carry).
const GATHER_TIMEOUT_MS = 4000;

const encode = value => btoa(unescape(encodeURIComponent(JSON.stringify(value))));
const decode = text => JSON.parse(decodeURIComponent(escape(atob(text.trim()))));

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

// getTransport() returns the SessionTransport exports (OpenRA.Web.SessionTransport).
export function createRtcModule(getTransport) {
	let pc = null;
	let channel = null;
	let role = null;
	let closed = false;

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

		ch.onclose = () => {
			if (role === 'host')
				getTransport().OnHostClose('The guest left');
			else
				getTransport().OnGuestClose('The host left');
		};
	};

	const newPeer = () => {
		pc = new RTCPeerConnection({ iceServers: ICE_SERVERS });
		pc.onconnectionstatechange = () => {
			if (pc && (pc.connectionState === 'failed' || pc.connectionState === 'disconnected') && !closed)
				console.warn(`[playra] session connection ${pc.connectionState}`);
		};

		return pc;
	};

	const codeOf = description => encode({ type: description.type, sdp: description.sdp });

	return {
		// Host: returns the invite code.
		async createOffer() {
			role = 'host';
			closed = false;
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
