# PLY active module integrity review

All 30 active registrations were checked individually. The archived volleyball module was excluded from the active count. The newer supplied export archive passed ZIP CRC verification; it is a static snapshot, not a live runtime. No private game interface was remapped.

Export: `roblox-lua-export-20261224-225543.zip` (48,644 archive entries across 2 snapshots; newest manifest: `place-20261225-035221-8845359-0/instances.lua`).

Checks: readable UTF-8, nonempty source, no embedded NUL or merge markers, local module reference names, Lua syntax parsing or approximate Luau structure, and byte comparison against the earlier PLY source package.

| Active module | Parser check | Earlier PLY comparison | Finding |
|---|---|---|---|
| AntiAFK | Direct Lua parse | Identical | No source integrity issue found; runtime unverified |
| AreaTP | Direct Lua parse | Changed | Earlier presentation-only edits; runtime unverified |
| AutoBuyBait | Approximate Luau check | Identical | No source integrity issue found; runtime unverified |
| AutoBuyRod | Approximate Luau check | Identical | No source integrity issue found; runtime unverified |
| AutoCast | Approximate Luau check | Identical | No source integrity issue found; runtime unverified |
| AutoConfig | Direct Lua parse | Identical | Profile adapter tests passed; unchanged |
| AutoCosmic | Direct Lua parse | Identical | Previously unavailable placeholder; unchanged |
| AutoHop | Direct Lua parse | Identical | Previously unavailable placeholder; unchanged |
| AutoPotion | Approximate Luau check | Identical | No source integrity issue found; runtime unverified |
| AutoQuest | Direct Lua parse | Identical | No source integrity issue found; runtime unverified |
| AutoQuestShady | Approximate Luau check | Changed | Earlier presentation-only edits; runtime unverified |
| AutoReel | Direct Lua parse | Identical | No source integrity issue found; runtime unverified |
| AutoSell | Approximate Luau check | Identical | No source integrity issue found; runtime unverified |
| AutoShake | Approximate Luau check | Identical | No source integrity issue found; runtime unverified |
| AutoStorage | Direct Lua parse | Identical | No source integrity issue found; runtime unverified |
| Autos | Approximate Luau check | Changed | Earlier presentation-only edits; runtime unverified |
| Config | Direct Lua parse | Changed | Fixed invalid explicit profile-name fallback; offline tests |
| DisableOxygen | Direct Lua parse | Identical | No source integrity issue found; runtime unverified |
| ESP | Direct Lua parse | Identical | No source integrity issue found; runtime unverified |
| Exclusive | Direct Lua parse | Changed | Earlier presentation-only edits; runtime unverified |
| InstantBobber | Direct Lua parse | Identical | No source integrity issue found; runtime unverified |
| MiscFeatures | Approximate Luau check | Identical | No source integrity issue found; runtime unverified |
| MiscFishing | Direct Lua parse | Identical | No source integrity issue found; runtime unverified |
| PerfectCatch | Direct Lua parse | Identical | No source integrity issue found; runtime unverified |
| Shop | Approximate Luau check | Changed | Earlier presentation-only edits; runtime unverified |
| TeleportArea | Approximate Luau check | Identical | No source integrity issue found; runtime unverified |
| TeleportNPC | Direct Lua parse | Identical | No source integrity issue found; runtime unverified |
| TeleportZone | Approximate Luau check | Identical | No source integrity issue found; runtime unverified |
| Utils | Direct Lua parse | Changed | Fixed English formatting and sub-minute durations; offline tests |
| WalkSpeed | Direct Lua parse | Identical | No source integrity issue found; runtime unverified |

Offline regression assertions: 195/195 (70 GUI, 76 integration, 25 profile, 24 utility).

The previous dependency audit documented snapshot gaps; this review does not resolve or retest game-dependent interfaces. The runtime behavior of gameplay modules and server contracts remains unverified. The 12 approximate Luau checks are not native Luau compiler validation. No feature was removed during this review.
