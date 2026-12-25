# Special purchase adapters

Source: user-supplied newest export, client prompt handler. AuroraTotem/Purchase and NorthstarNuke/Purchase take one display-context argument and return a success value with a failure reason. These dedicated routes now dispatch one unit at a time and require true acknowledgment.

LocalCurrency metadata no longer blocks the ordinary event route: the supplied prompt handler uses that route for ordinary local-currency items, and FischUtils.CanPurchase remains responsible for current eligibility. Standard delivery still requires inventory delta.

The buyer reacquires the display after streaming/approach. Its context comes from the existing supplied display resolver, consistent with the existing helper's fifth prompt argument. Exact live vendor/context compatibility is not established by offline tests. Missing displays stop with an error rather than inventing context.

Added 15-second RPC timeout handling and uncertain-outcome protection. Timeout or transport errors block another special request for that item in the current session to avoid duplicate purchases. A timed-out request can still complete on the server. Rejoin/check inventory before retrying. No synthetic purchase confirmation prompt is opened or destroyed by these adapters.

328 offline assertions pass, including 14 new special-route assertions. Four bootstrap scenarios pass. No features removed. Live server purchase behavior remains untested. Other separate shop routes (black market, merchant-specific shops, rods) are not claimed comprehensively verified by this change.
