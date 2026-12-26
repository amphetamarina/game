// Copyright (c) The OpenRA Developers and Contributors
// This file is part of OpenRA, which is free software. It is made
// available to you under the terms of the GNU General Public License
// as published by the Free Software Foundation, either version 3 of
// the License, or (at your option) any later version. For more
// information, see COPYING.

// The serverless invite flow: the host's page runs the game server, and the two players exchange
// two text codes (the invite code and the answer code) out of band. This module is the small
// panel over the main menu that makes those codes: "Host a match" shows the invite code to send,
// "Join a match" takes the invite code and shows the answer code to send back.
//
// The engine side is SessionTransport.cs (exports HostSession, CreateInvite, AcceptAnswer,
// AcceptInvite, JoinSession); the DataChannel lives in playra-rtc.js.

const $ = id => document.getElementById(id);

export function installSessionPanel(session, host) {
	const panel = $('session');
	if (!panel)
		return null;

	const status = $('session-status');
	const hostBox = $('session-host');
	const joinBox = $('session-join');
	const inviteOut = $('session-invite');
	const answerIn = $('session-answer-in');
	const inviteIn = $('session-invite-in');
	const answerOut = $('session-answer-out');

	const say = text => {
		status.textContent = text;
	};

	const show = which => {
		hostBox.hidden = which !== 'host';
		joinBox.hidden = which !== 'join';
	};

	// The invite travels in the URL hash: the guest opens the link and the code is already there.
	// The hash is never sent to the server, so the code stays out of any request log.
	const HASH = '#invite=';
	const linkOf = code => `${location.origin}${location.pathname}${location.search}${HASH}${code}`;
	const codeOf = text => {
		const t = text.trim();
		const at = t.indexOf(HASH);
		if (at >= 0)
			return t.slice(at + HASH.length).trim();

		// A bare link whose hash got mangled by the chat app: take the last path fragment.
		if (/^https?:\/\//i.test(t)) {
			const hash = t.slice(t.indexOf('#') + 1);
			return hash.startsWith('invite=') ? hash.slice(7) : hash;
		}

		return t;
	};

	panel.hidden = false;
	show(null);

	$('session-host-button').onclick = async () => {
		try {
			show('host');
			say('Iniciando o servidor da partida nesta página...');
			const map = session.HostSession('');
			say('Criando o link de convite...');
			const code = await session.CreateInvite();
			inviteOut.value = linkOf(code);
			say(`Link de convite pronto (mapa ${map}). Envie para o seu adversário e cole a resposta dele abaixo.`);
		} catch (e) {
			say(`Não foi possível hospedar: ${e && e.message || e}`);
		}
	};

	$('session-join-button').onclick = () => {
		show('join');
		say('Cole o link de convite que você recebeu.');
	};

	// Opened from an invite link: go straight to the join box with the code filled in.
	const fromHash = () => {
		const m = new RegExp(HASH + '(.+)$').exec(location.hash);
		if (!m)
			return false;

		show('join');
		inviteIn.value = linkOf(decodeURIComponent(m[1]));
		say('Link de convite aberto. Clique em Aceitar convite e envie o código de resposta de volta.');
		return true;
	};

	$('session-accept-invite').onclick = async () => {
		try {
			const code = codeOf(inviteIn.value);
			if (!code) {
				say('Cole o link de convite primeiro.');
				return;
			}

			say('Lendo o link de convite...');
			answerOut.value = await session.AcceptInvite(code);
			say('Código de resposta pronto. Envie de volta para quem hospedou e a partida começa.');
			session.JoinSession();
		} catch (e) {
			say(`Não foi possível entrar: ${e && e.message || e}`);
		}
	};

	$('session-accept-answer').onclick = async () => {
		try {
			const code = answerIn.value.trim();
			if (!code) {
				say('Cole o código de resposta primeiro.');
				return;
			}

			say('Conectando ao seu adversário...');
			await session.AcceptAnswer(code);
			say('Conectado. Esperando a partida começar...');
		} catch (e) {
			say(`Não foi possível conectar: ${e && e.message || e}`);
		}
	};

	const copy = (button, field) => {
		button.onclick = async () => {
			try {
				await navigator.clipboard.writeText(field.value);
				say('Copiado.');
			} catch (e) {
				field.select();
				say('Selecione e copie o código.');
			}
		};
	};

	copy($('session-copy-invite'), inviteOut);
	copy($('session-copy-answer'), answerOut);

	// Once the match is running the panel is in the way: hide it, and bring it back when the
	// player is back in the menu (the match ended).
	let inMatch = false;
	const watch = () => {
		let world = 'none';
		try {
			world = host.WorldType();
		} catch (e) { /* not booted yet */ }

		const now = world === 'Regular';
		if (now !== inMatch) {
			inMatch = now;
			panel.hidden = inMatch;
		}

		requestAnimationFrame(watch);
	};

	watch();
	fromHash();
	return panel;
}
