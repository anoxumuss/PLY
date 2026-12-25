-- For authorized use in the server code of an experience you control.
-- No custom external backend, client executor, or automatic farming logic.
local RunService = game:GetService("RunService")
assert(RunService:IsServer(), "ServerDirectory must run on a game server")
local Players = game:GetService("Players")
local MemoryStoreService = game:GetService("MemoryStoreService")
local TeleportService = game:GetService("TeleportService")

local Directory = {}
local HEARTBEAT, TTL, CACHE_TIME, COOLDOWN = 25, 90, 8, 30
local page = MemoryStoreService:GetSortedMap("PLY_PublicServers_v1_" .. tostring(game.PlaceId))
local running, generation = false, 0
local cache, cachedAt, fetching = {}, -math.huge, false
local lastJoin, pending = {}, {}
local removing, failed

local function isPublic()
    return game.PrivateServerId == "" and game.JobId ~= ""
end
local function publish()
    local now = os.time()
    local ok, result = pcall(function()
        return page:SetAsync(game.JobId, {
            players = #Players:GetPlayers(),
            capacity = Players.MaxPlayers,
            updated = now,
        }, TTL, now)
    end)
    if not ok or result == false then
        warn("[ServerDirectory] Heartbeat failed; will retry on the next interval")
    end
    return ok and result ~= false
end
local function copyRows(rows)
    local result = {}
    for i, row in ipairs(rows) do
        result[i] = {id = row.id, players = row.players, capacity = row.capacity}
    end
    return result
end

function Directory.Start()
    if running then return true end
    if not isPublic() then return false, "Only live public servers are listed" end
    running = true
    generation = generation + 1
    local epoch = generation
    removing = Players.PlayerRemoving:Connect(function(player)
        lastJoin[player.UserId] = nil
        pending[player.UserId] = nil
    end)
    failed = TeleportService.TeleportInitFailed:Connect(function(player)
        pending[player.UserId] = nil
    end)
    task.spawn(function()
        while running and epoch == generation do
            local ok = publish()
            task.wait(ok and HEARTBEAT or HEARTBEAT * 2)
        end
    end)
    return true
end

function Directory.Stop()
    if not running then return end
    running = false
    generation = generation + 1
    if removing then removing:Disconnect(); removing = nil end
    if failed then failed:Disconnect(); failed = nil end
    cache, cachedAt, fetching = {}, -math.huge, false
    lastJoin, pending = {}, {}
    pcall(function() page:RemoveAsync(game.JobId) end)
end

function Directory.List()
    if not running then return nil, "Directory is not running" end
    if os.clock() - cachedAt < CACHE_TIME then
        local fresh = true
        for _, row in ipairs(cache) do
            if os.time() - row.updated >= TTL then fresh = false; break end
        end
        if fresh then return copyRows(cache) end
    end
    if fetching then return nil, "Directory refresh in progress" end
    fetching = true
    local epoch = generation
    local ok, rows = pcall(function()
        return page:GetRangeAsync(Enum.SortDirection.Descending, 100)
    end)
    if epoch ~= generation or not running then return nil, "Directory stopped" end
    fetching = false
    if not ok or type(rows) ~= "table" then return nil, "Directory temporarily unavailable" end
    local now = os.time()
    local found = {}
    for _, item in ipairs(rows) do
        local v = type(item) == 'table' and item.value
        if v and type(item.key) == "string" and #item.key <= 128 and item.key ~= "" and item.key ~= game.JobId
            and type(v) == "table" and type(v.players) == "number" and type(v.capacity) == "number"
            and type(v.updated) == "number" and v.updated <= now + 5 and now - v.updated < TTL
            and v.players >= 0 and v.players % 1 == 0 and v.capacity > v.players
            and v.capacity % 1 == 0 then
            found[#found + 1] = {id = item.key, players = v.players, capacity = v.capacity, updated = v.updated}
        end
    end
    table.sort(found, function(a, b)
        if a.players == b.players then return a.id < b.id end
        return a.players < b.players
    end)
    cache, cachedAt = found, os.clock()
    return copyRows(cache)
end

-- A trusted server handler may call this once when a player requests a move.
-- Omit serverId to automatically choose a listed server with free slots.
function Directory.Join(player, serverId)
    if not running then return false, "Directory is not running" end
    if typeof(player) ~= "Instance" or not player:IsA("Player") or player.Parent ~= Players then
        return false, "Invalid player"
    end
    local id = player.UserId
    local now = os.clock()
    if pending[id] then return false, "Teleport already in progress" end
    if lastJoin[id] and now - lastJoin[id] < COOLDOWN then return false, "Please wait before moving again" end
    local ticket = {}
    pending[id] = ticket
    local rows, err = Directory.List()
    if pending[id] ~= ticket then return false, "Request expired" end
    if not rows then pending[id] = nil; return false, err end
    if not running or player.Parent ~= Players then pending[id] = nil; return false, "Request expired" end
    local target
    for _, row in ipairs(rows) do
        if serverId == nil or row.id == serverId then target = row; break end
    end
    if not target then pending[id] = nil; return false, "No available destination" end
    lastJoin[id] = os.clock()
    local ok = pcall(function()
        local opts = Instance.new("TeleportOptions")
        opts.ServerInstanceId = target.id
        TeleportService:TeleportAsync(game.PlaceId, {player}, opts)
    end)
    if not ok then
        if pending[id] == ticket then pending[id] = nil end
        return false, "Teleport could not start"
    end
    if pending[id] ~= ticket then return false, "Transfer interrupted" end
    task.delay(COOLDOWN, function()
        if pending[id] == ticket then pending[id] = nil end
    end)
    return true
end

function Directory.AutoHop(player)
    return Directory.Join(player, nil)
end

game:BindToClose(Directory.Stop)
return Directory
