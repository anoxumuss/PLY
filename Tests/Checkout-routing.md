# Checkout routing review

The regular item, bait, cage and rod Buy buttons and auto-buy workers use the same Shop checkout. The game confirmation is dispatched once. Inventory changes confirm the result. A partial order stops the worker to prevent repeated partial purchases. A busy checkout defers the next worker attempt.

Both existing rod modes use that checkout. Rod ownership now uses the full tool name and returns the replicated inventory result. Substring names no longer suppress a different rod.

Merlin retains the NPC dialog remote contract. Each request travels to Merlin and returns. The relic amount dropdown uses the chosen numerical value. A nil remote return establishes only that no explicit rejection was received. This does not prove delivery of a boost.

Black Market retains its stock-ID remote contract. It uses a loaded matching display position when available and otherwise stays at the current location. No fixed market destination has been verified. Return and mutual exclusion are applied, but stock fulfilment has not been verified live.

Carrot uses the regular checkout and requires a matching vendor. Unknown locations, moving vendors, quest rewards and crafting selections cannot be made purchasable by routing alone.

All features remain present. This is an offline code review and simulated testing, with no live game session. Lua 5.3 structural approximations are used where native Luau syntax is present.
