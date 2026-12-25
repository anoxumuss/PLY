# Standard item purchase review

Generic Shop item/bait purchases now use the existing game-owned purchase event directly without opening a synthetic prompt. The source of this contract is the supplied exported prompt controller. Each request checks FischUtils.CanPurchase and waits up to five seconds for a positive named-item inventory delta. No missing-currency success assumption; no unconfirmed automatic retry. Auto-buy stops on failure.

Reinforced Crab Cage exists in the supplied items catalogue with literal Price=1000. That proves metadata presence, not live sellability. The game server can still reject distance, stock, quest, currency or category constraints.

Special-route exclusions: Aurora Totem, Northstar Nuke and local-currency metadata. Their existing standard prompt/special game controls remain available; this change does not automate their separate purchase contracts. Rod and black-market routes remain separate. The buyer does not destroy or secretly accept existing game/Robux confirmations.

## Every explicit fallback option

| Option | Export metadata | Literal price, if found |
|---|---|---|
| Crab Cage | Present in items catalogue | 45 |
| Reinforced Crab Cage | Present in items catalogue | 1000 |
| GPS | Not in items catalogue; may belong to fish/rod/other library |  |
| Fish Radar | Present in items catalogue | 8000 |
| Glider | Not in items catalogue; may belong to fish/rod/other library |  |
| Advanced Glider | Present in items catalogue | 10000 |
| Flippers | Not in items catalogue; may belong to fish/rod/other library |  |
| Super Flippers | Present in items catalogue | 30000 |
| Tidebreaker | Not in items catalogue; may belong to fish/rod/other library |  |
| Basic Diving Gear | Present in items catalogue | 3000 |
| Advanced Diving Gear | Present in items catalogue | 15000 |
| Conception Conch | Present in items catalogue | 444 |
| The Depths Key | Not in items catalogue; may belong to fish/rod/other library |  |
| Enchant Relic | Not in items catalogue; may belong to fish/rod/other library |  |
| Exalted Relic | Not in items catalogue; may belong to fish/rod/other library |  |
| Cosmic Relic | Not in items catalogue; may belong to fish/rod/other library |  |
| Clearcast Totem | Present in items catalogue | 1000 |
| Sundial Totem | Present in items catalogue | 2000 |
| Aurora Totem | Present in items catalogue | 500000 |
| Windset Totem | Present in items catalogue | 2000 |
| Smokescreen Totem | Present in items catalogue | 2000 |
| Tempest Totem | Present in items catalogue | 2000 |
| Eclipse Totem | Present in items catalogue | 200000 |
| Meteor Totem | Present in items catalogue | 75000 |
| Avalanche Totem | Present in items catalogue | 150000 |
| Blizzard Totem | Present in items catalogue | 150000 |
| Starfall Totem | Present in items catalogue |  |
| Shiny Totem | Present in items catalogue |  |
| Sparkling Totem | Present in items catalogue |  |
| Kraken Hunt Totem | Present in items catalogue |  |
| Megalodon Hunt Totem | Present in items catalogue |  |
| Scylla Hunt Totem | Present in items catalogue |  |
| Firework | Not in items catalogue; may belong to fish/rod/other library |  |
| Fish Barrel | Not in items catalogue; may belong to fish/rod/other library |  |
| Carrot | Not in items catalogue; may belong to fish/rod/other library |  |
| Common Crate | Not in items catalogue; may belong to fish/rod/other library |  |
| Carbon Crate | Not in items catalogue; may belong to fish/rod/other library |  |
| Bait Crate | Not in items catalogue; may belong to fish/rod/other library |  |
| Quality Bait Crate | Not in items catalogue; may belong to fish/rod/other library |  |
| Tropical Bait Crate | Not in items catalogue; may belong to fish/rod/other library |  |
| Coral Geode | Not in items catalogue; may belong to fish/rod/other library |  |
| Volcanic Geode | Not in items catalogue; may belong to fish/rod/other library |  |
| Festive Bait Crate | Not in items catalogue; may belong to fish/rod/other library |  |
| Bloop Cosmetic Crate | Not in items catalogue; may belong to fish/rod/other library |  |

44 explicit fallback options reviewed. Additional dynamic options are checked against the current CanPurchase result at runtime. No claim that all catalogue entries can be bought, or that purchases were live-tested.

314 offline assertions pass, including 27 new buyer tests. Four bootstrap scenarios pass. Test doubles cover the standard event contract, reinforced cages, batching, invalid amounts, rejected requirements, missing inventory confirmation, and recovery after failure. Live server acceptance remains unverified.

Category routing now checks the supplied runtime library (Item/Fish/Utility/Rod/Bait/Spear/Lantern) before sending a generic purchase. The former name-based Crate/Rod/Item guess is removed.
