-- Legacy resource-script support, with explicit reporting for newer controllers.
local player = game:GetService("Players").LocalPlayer
local M = {}
local enabled = false
local originals = setmetatable({}, {__mode="k"})
local targets = {oxygen=true, ["oxygen(peaks)"]=true, snow=true, gas=true,
    temperature=true, ["temperature(heat)"]=true}
local connection
local function apply(character)
    if not enabled or not character then return false end
    local folder = character:FindFirstChild("Resources")
    if not folder then return false end
    local found = false
    for _, child in ipairs(folder:GetChildren()) do
        if targets[child.Name] and child:IsA("LocalScript") then
            if originals[child]==nil then originals[child]=child.Disabled end
            child.Disabled = true
            found = true
        end
    end
    return found
end
local function bind(character)
    if connection then connection:Disconnect(); connection=nil end
    if not enabled or not character then return end
    apply(character)
    connection=character.DescendantAdded:Connect(function() apply(character) end)
end
function M.SetEnabled(value)
    enabled = value == true
    if type(_G.Config)=="table" then _G.Config.DisableOxygen=enabled end
    if not enabled then
        if connection then connection:Disconnect();connection=nil end
        for child, previous in pairs(originals) do
            pcall(function()child.Disabled=previous end)
            originals[child]=nil
        end
        return true
    end
    bind(player.Character)
    if apply(player.Character) then return true end
    enabled=false
    if connection then connection:Disconnect();connection=nil end
    if type(_G.Config)=="table" then _G.Config.DisableOxygen=false end
    return false, "No legacy oxygen scripts found. This game uses the newer server-fed resource controller; this client option cannot stop its drain."
end
player.CharacterAdded:Connect(function(character)bind(character)end)
return setmetatable(M,{__call=function(_,value)return M.SetEnabled(value)end})
