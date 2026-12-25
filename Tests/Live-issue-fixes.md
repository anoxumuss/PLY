# Reported live issue fixes

Removed duplicated WalkSpeed and Infinite Jump controls from Player → General. Retained their Movement controls, and moved No Clip to Movement. Teleport modules are untouched.

Purchase cleanup helpers in Shop, AutoBuyBait and AutoBuyRod now preserve a pending game confirmation instead of cancelling or destroying it. Rod confirmation checks now recognize GuiButton events correctly rather than looking for event names as children. Rod purchasing waits up to five seconds for existing ownership/currency evidence. Successful purchases still depend on the game accepting the existing purchase requests; no live success claim.

The uploaded runtime log reports an ESP nil Name error and excessive Auto Angler diagnostics. Added a nil/removed-instance guard and gated diagnostic logging behind _G.PLYDebug=true. The quest logic itself is unchanged.

Oxygen diagnosis from the supplied export: the environment resource controller consumes server updates, and the character Resources LocalScripts expected by the old implementation are absent. Legacy support now applies on spawn/descendant arrival, restores original script state when disabled, and reports unsupported current controllers instead of silently doing nothing. The current server-fed drain remains unresolved; the GUI reverts the toggle on unsupported characters. No attempt is made to claim invulnerability by hiding the bar.

237 offline assertions pass, including 8 regressions for confirmation preservation and legacy oxygen restore/unsupported reporting. Four bootstrap scenarios pass. Twelve gameplay modules still use approximate syntax checks. Requires live retesting for auto-buy, ESP and oxygen compatibility.
