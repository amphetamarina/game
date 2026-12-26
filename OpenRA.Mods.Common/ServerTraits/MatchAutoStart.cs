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

		/// <summary>
		/// Minutes the match lasts, as the "timelimit" lobby option. Empty (the default) leaves the
		/// lobby's own default, which is 0: no time limit, the match ends when one player loses.
		/// The end-to-end test sets 1 so it can watch a match end without waiting.
		/// </summary>
		public static string TimeLimit = "";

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

				// No time limit by default: the match ends by conquest (a player with no required
				// units left loses). A caller that sets TimeLimit gets OpenRA's Experience rule
				// instead, TimeLimitManager expiring and ConquestVictoryConditions picking the winner.
				if (!string.IsNullOrEmpty(TimeLimit) && server.LobbyInfo.GlobalSettings.LobbyOptions.TryGetValue(TimeLimitOption, out var option))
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
