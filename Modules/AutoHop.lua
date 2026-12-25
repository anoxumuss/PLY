-- External server discovery remains unavailable; dormant old code removed.
local M = {Availability = "unavailable", Reason = "External server discovery removed."}
function M.SetEnabled(enabled)
    if enabled then warn("[Local Features] " .. M.Reason) end
    return false
end
function M.StartAutoHop() return M.SetEnabled(true) end
function M.SetTargetEvents() return false end
function M.CreateNotification() return false end
return M
