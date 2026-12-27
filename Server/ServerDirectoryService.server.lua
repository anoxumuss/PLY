local RunService = game:GetService("RunService")
assert(RunService:IsServer(), "ServerDirectoryService must run on a game server")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local directoryModule = script.Parent:WaitForChild("ServerDirectory", 10)
assert(directoryModule and directoryModule:IsA("ModuleScript"), "Install ServerDirectory beside ServerDirectoryService")
local Directory = require(directoryModule)

local NAME = "PLYServerDirectoryRequest"
assert(not ReplicatedStorage:FindFirstChild(NAME), "Directory endpoint already exists")
local started, startError = Directory.Start()
local endpoint = Instance.new("RemoteFunction")
endpoint.Name = NAME
local lastList, lastTransfer, inFlight = {}, {}, {}
local function response(ok, message, servers)
    return {ok = ok, message = message, servers = servers}
end
local function dispatch(player, action, destination)
    if player.Parent ~= Players then return response(false, "Player is no longer connected.") end
    if not started then return response(false, startError or "Server directory unavailable.") end
    if action ~= "list" and action ~= "join" and action ~= "choose" then
        return response(false, "Unknown request.")
    end
    if action == "join" then
        if type(destination) ~= "string" or #destination == 0 or #destination > 128 then
            return response(false, "Select a listed server.")
        end
    elseif destination ~= nil then
        return response(false, "Unexpected request parameter.")
    end
    local userId = player.UserId
    -- A refresh should never consume the player's transfer allowance.
    local lastRequest = action == "list" and lastList or lastTransfer
    local now = os.clock()
    if inFlight[userId] or (lastRequest[userId] and now - lastRequest[userId] < 2) then
        return response(false, "Please wait before trying again.")
    end
    lastRequest[userId], inFlight[userId] = now, player
    local ok, result = pcall(function()
        if action == "list" then
            local rows, err = Directory.List()
            if not rows then return response(false, err) end
            return response(true, nil, rows)
        end
        local moved, err
        if action == "join" then
            moved, err = Directory.Join(player, destination)
        else
            moved, err = Directory.AutoHop(player)
        end
        return response(moved == true, moved and "Transfer requested." or err)
    end)
    if inFlight[userId] == player then inFlight[userId] = nil end
    if not ok then return response(false, "Directory temporarily unavailable.") end
    return result
end
endpoint.OnServerInvoke = dispatch
endpoint.Parent = ReplicatedStorage
Players.PlayerRemoving:Connect(function(player)
    lastList[player.UserId], lastTransfer[player.UserId], inFlight[player.UserId] = nil, nil, nil
end)
