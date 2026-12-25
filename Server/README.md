# Server directory for an owned Roblox experience

`ServerDirectory.lua` is a server-only ModuleScript using Roblox MemoryStoreService and TeleportService. It does not contact an external database.

Place this module in your game's trusted server code. Call `Directory.Start()` once per public server. Each participating server advertises its current occupancy every 25 seconds, and inactive records expire. `Directory.List()` returns available public servers in the same place. `Directory.Join(player, serverId)` joins a selected server. `Directory.AutoHop(player)` automatically selects an available destination for a single player-requested move. Rate limits and pending-teleport tracking prevent repeated requests. No background teleport loop is installed.

A game-owned server handler must authorize requests from its own UI before calling the join methods. The module installs no remote endpoint or client-side hook. It does not integrate with PLY's existing client bootstrapper. Server registration must be deployed on the game's servers; merely adding this file to GitHub does not deploy it.

The listing is a recent sample of up to 100 heartbeats, not an exhaustive global search. Occupancy can change while a player transfers; failed transfers are handled, and the player can request another transfer after the cooldown.

## Game-owned GUI integration

Deploy `ServerDirectoryService.server.lua` beside the ServerDirectory module in trusted server code. It creates a validated, rate-limited RemoteFunction that belongs to your experience.

Use `Client/ServerDirectoryPanel.lua` on the game's normal client UI. Its `Attach(section)` interface accepts a GUI section using the existing PLY-style AddParagraph, AddDropdown and AddButton methods. The panel contains refresh, selection, join and one-time automatic destination selection controls. No automatic background teleport loop is installed.

These are game-owned server and client components. They cannot install themselves into a game through the existing executor bootstrapper. The current client bootstrapper remains independent.
