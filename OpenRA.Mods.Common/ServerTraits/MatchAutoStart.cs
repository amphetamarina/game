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

using System.Linq;
using OpenRA.Network;
using OpenRA.Server;
using S = OpenRA.Server.Server;

namespace OpenRA.Mods.Common.Server
{
	/// <summary>
	/// Starts a match on its own once the expected number of human players has joined and
	/// loaded the map. 10 Minutes of Dune has no lobby UI: the page connects straight to a
	/// server that was spawned for one pair, so nobody is there to click Start.
	/// </summary>
	public class MatchAutoStart : ServerTrait, ITick
	{
		// ServerTrait instances are created with no arguments, so these are constants.
		const int Players = 2;
		const string TimeLimitOption = "timelimit";
		const string TimeLimit = "10";

		bool started;

		public void Tick(S server)
		{
			if (started || server.State != ServerState.WaitingPlayers)
				return;

			lock (server.LobbyInfoLock)
			{
				// NonBotPlayers are the clients that hold a slot (observers have Slot == null).
				var humans = server.LobbyInfo.NonBotPlayers.ToList();
				if (humans.Count < Players)
					return;

				// A client sends "state NotReady" once it has the map, so State != Invalid means
				// it is actually able to receive StartGame.
				if (humans.Any(c => c.State == Session.ClientState.Invalid))
					return;

				// The 10 minute rule is OpenRA's built-in Experience victory: TimeLimitManager
				// reads this lobby option and ConquestVictoryConditions awards the win when it expires.
				if (server.LobbyInfo.GlobalSettings.LobbyOptions.TryGetValue(TimeLimitOption, out var option))
				{
					option.Value = TimeLimit;
					option.PreferredValue = TimeLimit;
					server.SyncLobbyGlobalSettings();
				}

				foreach (var c in humans)
					c.State = Session.ClientState.Ready;

				server.SyncLobbyClients();
				server.StartGame();
				started = true;
			}
		}
	}
}
