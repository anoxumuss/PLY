# v1.7 dependency audit

Export: `place-20261225-035221-8845359-0` (161,035 instances).

All 31 existing feature-module files are unchanged. The local loader now rejects invalid export types and labels deliberately unavailable modules correctly. No gameplay dependency was remapped to a new private controller or remote interface.

## Findings

- 15/16 previously checked distinct explicitly named client-module paths are present with source. The absent path is an older alternative, not proof of a missing required dependency.
- Across the individual module sources, 26/28 examined client-module reference occurrences and 54/61 examined literal first-hop root-object references match the export.
- Six modules have at least one root lookup not represented in the snapshot. The export cannot establish whether these objects are generated during a session or absent from the live game.
- No source was present under ServerScriptService or ServerStorage in the export, so server-side contracts are not verified.

| Module | Root object presence | Named client module presence | Status |
|---|---:|---:|---|
| AntiAFK.lua | — | — | No gap in checked references; runtime unverified |
| AreaTP.lua | 2/2 | — | No gap in checked references; runtime unverified |
| AutoBuyBait.lua | 3/3 | 1/1 | No gap in checked references; runtime unverified |
| AutoBuyRod.lua | 3/3 | 3/3 | No gap in checked references; runtime unverified |
| AutoCast.lua | 3/3 | — | No gap in checked references; runtime unverified |
| AutoConfig.lua | — | — | Local helper; offline tests |
| AutoCosmic.lua | — | — | Previously unavailable |
| AutoHop.lua | — | — | Previously unavailable |
| AutoMinigames.lua | — | — | No gap in checked references; runtime unverified |
| AutoPotion.lua | 1/1 | — | No gap in checked references; runtime unverified |
| AutoQuest.lua | 2/2 | 1/2 | Snapshot gap; runtime verification needed |
| AutoQuestShady.lua | 5/6 | 2/3 | Snapshot gap; runtime verification needed |
| AutoReel.lua | 4/4 | 1/1 | No gap in checked references; runtime unverified |
| AutoSell.lua | 4/5 | 1/1 | Snapshot gap; runtime verification needed |
| AutoShake.lua | — | — | No gap in checked references; runtime unverified |
| AutoStorage.lua | 2/3 | 3/3 | Snapshot gap; runtime verification needed |
| Autos.lua | 6/8 | 8/8 | Snapshot gap; runtime verification needed |
| Config.lua | — | — | Local helper; offline tests |
| DisableOxygen.lua | — | — | No gap in checked references; runtime unverified |
| ESP.lua | 3/3 | — | No gap in checked references; runtime unverified |
| Exclusive.lua | 2/2 | 2/2 | No gap in checked references; runtime unverified |
| InstantBobber.lua | 1/1 | — | No gap in checked references; runtime unverified |
| MiscFeatures.lua | — | — | No gap in checked references; runtime unverified |
| MiscFishing.lua | 3/4 | — | Snapshot gap; runtime verification needed |
| PerfectCatch.lua | — | — | No gap in checked references; runtime unverified |
| Shop.lua | 4/5 | 4/4 | Snapshot gap; runtime verification needed |
| TeleportArea.lua | 4/4 | — | No gap in checked references; runtime unverified |
| TeleportNPC.lua | 1/1 | — | No gap in checked references; runtime unverified |
| TeleportZone.lua | 1/1 | — | No gap in checked references; runtime unverified |
| Utils.lua | — | — | Local helper; offline tests |
| WalkSpeed.lua | — | — | No gap in checked references; runtime unverified |

Counts are limited to explicit literal first-hop lookups and direct named dependencies plus a few explicit indirect paths. A dash means none matched the extraction rule, not that a module requires no game state. No dynamic replacements were guessed or applied. This is a static audit, not a working-gameplay certificate.
