-- Run from repository root with Lua 5.3+ in a separate process.
local signal = {Connect = function() return {Disconnect = function() end} end}
local players = {PlayerRemoving = signal}
local player = {UserId = 1, Parent = players, IsA = function(_, name) return name == "Player" end}
players.LocalPlayer = player
local endpoint, transfers, message = nil, 0, ""
local map = {GetRangeAsync = function()
    return {
        {key = "other", value = {players = 1, capacity = 10, updated = os.time()}},
        {key = "oversized", value = {players = 1, capacity = 2147483648, updated = os.time()}},
    }
end}
local services = {
    RunService = {IsServer = function() return true end},
    Players = players,
    MemoryStoreService = {GetSortedMap = function() return map end},
    TeleportService = {TeleportInitFailed = signal, TeleportAsync = function() transfers = transfers + 1 end},
    ReplicatedStorage = {FindFirstChild = function() return endpoint end},
}
game = {PlaceId = 1, JobId = "here", PrivateServerId = "", BindToClose = function() end,
    GetService = function(_, name) return services[name] end}
task = {spawn = function() end, delay = function() end}
Enum = {SortDirection = {Descending = 1}}
typeof = function(value) return value == player and "Instance" or type(value) end
Instance = {new = function(name)
    if name == "TeleportOptions" then return {} end
    endpoint = {IsA = function(_, class) return class == name end,
        InvokeServer = function(self, ...) return self.OnServerInvoke(player, ...) end}
    return endpoint
end}
local directory = dofile("Server/ServerDirectory.lua")
script = {Parent = {WaitForChild = function() return {IsA = function() return true end} end}}
local nativeRequire = require
require = function() return directory end
dofile("Server/ServerDirectoryService.server.lua")
require = nativeRequire
local buttons, options = {}, {}
local section = {
    AddButton = function(_, spec) buttons[spec.Title] = spec.Callback end,
    AddParagraph = function() return {SetContent = function(_, value) message = value end} end,
    AddDropdown = function() return {Refresh = function(_, rows) options = rows end} end,
}
local panel = dofile("Client/ServerDirectoryPanel.lua").Attach(section)
panel.Refresh()
assert(#directory.List() == 1 and #options == 1, "capacity limits must agree")
buttons["Join selected server"]()
assert(transfers == 1, "refresh blocked the first join")
assert(endpoint:InvokeServer("choose").message == "Please wait before trying again.", "transfer throttle")
panel.Refresh()
assert(message == "Please wait before trying again." and #options == 0, "failed refresh retained options")
buttons["Join selected server"]()
assert(message == "Refresh and select a server first.", "stale selection")
endpoint = nil
panel.Refresh()
assert(message:find("not been deployed"), "missing endpoint")
panel.Destroy()
panel.Destroy()
print("Directory regression checks passed")