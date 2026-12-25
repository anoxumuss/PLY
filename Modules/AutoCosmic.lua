-- External server discovery remains unavailable; dormant old code removed.
local M = {Availability = "unavailable", Reason = "External cosmic server discovery removed."}
function M.SetEnabled(enabled)
    if type(_G.Config) == "table" then _G.Config.AutoHopCosmic = false end
    if enabled then warn("[Local Features] " .. M.Reason) end
    return false
end
function M.StartLoop()
    return M.SetEnabled(true)
end
return M
