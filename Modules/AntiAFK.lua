-- Only restore listeners this session actually paused. Never disconnect a
-- listener, or enable one that was already disabled by another script.
local Players = game:GetService("Players")
local paused = {}
local generation = 0
local active = false
local function setEnabled(_, value)
    local enabled = value == true
    if _G.Config then _G.Config.AntiAFK = enabled end
    if enabled == active then return end
    active = enabled
    generation = generation + 1
    if not enabled then
        local previous = paused
        paused = {}
        for conn in pairs(previous) do
            pcall(function() conn:Enable() end)
        end
        return
    end
    local token = generation
    task.spawn(function()
        for _ = 1,30 do
            if token ~= generation then return end
            local ok, listeners = pcall(function()
                return getconnections(Players.LocalPlayer.Idled)
            end)
            if token ~= generation then return end
            if ok and type(listeners) == "table" and next(listeners) then
                for _,conn in pairs(listeners) do
                    if token ~= generation then return end
                    pcall(function()
                        if not paused[conn] and conn.Enabled == true and conn.Enable and conn.Disable then
                            if conn:Disable() ~= false then paused[conn] = true end
                        end
                    end)
                end
                return
            end
            task.wait(1)
        end
    end)
end
return setmetatable({}, {__call=setEnabled})
