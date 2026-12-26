// Copyright (c) The OpenRA Developers and Contributors
// This file is part of OpenRA, which is free software. It is made
// available to you under the terms of the GNU General Public License
// as published by the Free Software Foundation, either version 3 of
// the License, or (at your option) any later version. For more
// information, see COPYING.

// The end of the match: ConquestVictoryConditions marks the player who lost all required units as
// Lost and the other as Won, then MissionObjectives ends the world. (A match started with a time
// limit ends the same way, with the win going to the highest Experience.) This module watches for
// that and puts a screen over the game: who won, both players' Experience, and a button that
// reloads the page to host or join another match (the in-page server is one-shot).
//
// The data comes from NetDiagnostics.Result() (NetDiagnostics.cs), which reads the local world's
// Player.WinState and PlayerStatistics.Experience.

const $ = id => document.getElementById(id);

export function installResultScreen(net) {
	const panel = $('result');
	if (!panel)
		return null;

	const status = $('result-status');
	const rows = $('result-rows');
	const again = $('result-again');
	const localName = $('result-local');

	let shown = false;
	let lastGameOver = false;

	const show = result => {
		shown = true;
		const players = (result.players || []).slice().sort((a, b) => b.experience - a.experience);
		const me = players.find(p => p.local);
		const winner = players.find(p => p.winState === 'Won') || players[0];

		if (me && winner)
			status.textContent = winner.local
				? `Você ganhou com ${winner.experience} de Experiência.`
				: `${winner.name} ganhou com ${winner.experience} de Experiência.`;
		else
			status.textContent = 'A partida terminou.';

		if (me)
			localName.textContent = `Você é ${me.name}.`;

		rows.textContent = '';
		for (const p of players) {
			const row = document.createElement('div');
			row.className = 'result-row' + (p.winState === 'Won' ? ' won' : '');
			const name = document.createElement('span');
			name.className = 'result-name';
			name.textContent = p.name + (p.local ? ' (você)' : '');
			const exp = document.createElement('span');
			exp.className = 'result-exp';
			exp.textContent = `${p.experience} de Experiência`;
			const extra = document.createElement('span');
			extra.className = 'result-extra';
			extra.textContent = `${p.kills} unidades, ${p.buildingsKilled} construções destruídas`;
			row.append(name, exp, extra);
			rows.append(row);
		}

		panel.hidden = false;
	};

	again.onclick = () => location.reload();

	const watch = () => {
		let result = null;
		try {
			result = net.Result();
		} catch (e) { /* not booted yet */ }

		if (result) {
			lastGameOver = result.gameOver;
			if (result.gameOver && !shown)
				show(result);
		}

		requestAnimationFrame(watch);
	};

	watch();
	return panel;
}
