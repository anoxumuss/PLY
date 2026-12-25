# Normal server hopping cleanup

Removed: AutoCosmic module, legacy unavailable AutoHop module, automatic cosmic collection toggle/worker, obsolete cosmic/uptime configuration defaults, uptime-target UI and its repeating polling worker, stale discovery-disabled message.

Retained: Home → Servers manual selection, refresh, Join another server, server-owned MemoryStore directory, all unrelated features. Cosmic Relic remains a selectable item name for unrelated fishing/relic controls.

Checks: 28 active module registrations match the bootstrap manifest; 29 gameplay module source files including the archived volleyball source. 229 offline assertions pass; four bootstrap scenarios pass with the 33-file runtime manifest and client-folder import. Integrity scan found no empty, NUL-containing, conflict-marked or invalid UTF-8 Lua files. Standard-Lua files parse. Twelve gameplay sources still use approximate Luau checks.

Known limitation: Join another server requires the game-owned server directory to be deployed. It performs one transfer on request; no automatic repeated hopping. Live teleport behavior and sustained CPU/memory measurements remain unverified.
