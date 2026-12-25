# PLY

PLY contains the original GUI library, 28 active feature module registrations, a modular GitHub bootstrapper, and a game-owned server directory.

## Running the client

Bootstrap.lua pins a specific source commit so all files come from one version. It downloads and compiles the source before initialization, preserves project imports, and blocks duplicate initialization. It now includes Client/ServerDirectoryPanel.lua.

## Server finder

Home → Servers provides refresh, selection, join, and automatic destination selection for a single player-requested move. The server-owned MemoryStore directory requires deployment of Server/ServerDirectory.lua and Server/ServerDirectoryService.server.lua in the game. No third-party backend is used. A client loader cannot install those server scripts.

AutoCosmic, automatic cosmic collection, legacy event-specific hopping, and uptime-target controls have been removed. Home → Servers retains manual server selection and a normal Join another server action. No event/uptime criteria or automatic background teleport loop is included.

## Validation

See Tests/Release-review.md for current checks and unresolved limitations. No live gameplay or measured long-session performance certification is claimed.

## Compatibility

Existing configuration names are retained. The archived volleyball source remains in the repository, outside active registration and bootstrap downloads.
