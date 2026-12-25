-- For authorized use only.
-- PLY GitHub bootstrapper. Source version pinned for consistent dependencies.
local env = (type(getgenv) == "function" and getgenv()) or _G
local previous = env.PLYBootstrap
if previous then
    warn("[PLY] Bootstrap already " .. tostring(previous.state) .. ". Rejoin before restarting a partial session.")
    return previous
end
assert(type(loadstring) == "function" and type(setfenv) == "function", "[PLY] Runtime needs loadstring and setfenv")
local nativeRequire = require
local hostEnvironment = getfenv(0)
local state = {state = "downloading", files = {}, started = os.clock()}
env.PLYBootstrap = state
local revision = "bb1c9db27f42b3cd10c6167bfb06a7467bb25266"
local base = "https://raw.githubusercontent.com/anoxumuss/PLY/" .. revision .. "/"
local names = {
    "AntiAFK", "AreaTP", "AutoBuyBait", "AutoBuyRod", "AutoCast", "AutoConfig",
    "AutoCosmic", "AutoHop", "AutoPotion", "AutoQuest",
    "AutoQuestShady", "AutoReel", "AutoSell", "AutoShake", "AutoStorage", "Autos",
    "Config", "DisableOxygen", "ESP", "Exclusive", "InstantBobber", "MiscFeatures",
    "MiscFishing", "PerfectCatch", "Shop", "TeleportArea", "TeleportNPC",
    "TeleportZone", "Utils", "WalkSpeed",
}
local paths = {"Integration.lua", "ReferenceGUI.lua", "UILibrary.lua", "Main.client.lua", "Client/ServerDirectoryPanel.lua"}
for _, name in ipairs(names) do paths[#paths + 1] = "Modules/" .. name .. ".lua" end
local sources, compiled, workers = {}, {}, {}
local function stopWorkers()
    for _, worker in ipairs(workers) do pcall(task.cancel, worker) end
end
local function download(path)
    local lastError
    for attempt = 1, 2 do
        local reply = {done = false}
        local thread = task.spawn(function()
            local ok, body = pcall(function() return game:HttpGet(base .. path) end)
            reply.ok, reply.body, reply.done = ok, body, true
        end)
        local deadline = os.clock() + 12
        while not reply.done and os.clock() < deadline do task.wait(0.03) end
        if not reply.done then
            pcall(task.cancel, thread)
            lastError = "request timed out"
        elseif reply.ok and type(reply.body) == "string" and reply.body:match("%S")
            and #reply.body <= 2 * 1024 * 1024 and not reply.body:match("^%s*<")
            and not reply.body:match("^%s*404:") then
            return reply.body
        else
            lastError = "HTTP failed or response was not Lua; check repository access"
        end
        if attempt == 1 then task.wait(0.3) end
    end
    error(path .. ": " .. tostring(lastError), 0)
end
local function run()
    local cursor, finished, failure = 0, 0, nil
    for _ = 1, 4 do
        workers[#workers + 1] = task.spawn(function()
            while not failure do
                cursor = cursor + 1
                local path = paths[cursor]
                if not path then return end
                state.files[path] = "downloading"
                local ok, source = pcall(download, path)
                if not ok then failure = tostring(source); return end
                sources[path] = source
                state.files[path] = "downloaded"
                finished = finished + 1
            end
        end)
    end
    local deadline = os.clock() + 240
    while finished < #paths and not failure and os.clock() < deadline do task.wait(0.03) end
    stopWorkers()
    assert(not failure, failure)
    assert(finished == #paths, "[PLY] Overall download deadline exceeded")
    state.state = "compiling"
    for _, path in ipairs(paths) do
        local fn, err = loadstring(sources[path], "@PLY/" .. path)
        assert(fn, path .. ": " .. tostring(err))
        compiled[path] = fn
        sources[path] = nil
        state.files[path] = "compiled"
        task.wait()
    end
    -- Only project imports use these lightweight nodes. Game imports retain native require.
    local owned = {}
    local function node(name, class, parent, path)
        local n = {Name = name, ClassName = class, Parent = parent, Path = path, children = {}}
        function n:IsA(wanted) return self.ClassName == wanted end
        function n:FindFirstChild(wanted) return self.children[wanted] end
        function n:GetChildren()
            local result = {}
            for _, child in pairs(self.children) do result[#result + 1] = child end
            return result
        end
        if parent then parent.children[name] = n end
        owned[n] = true
        return n
    end
    local root = node("PLY", "Folder")
    local modules = node("Modules", "Folder", root)
    local client = node("Client", "Folder", root)
    local byPath, cache, loading = {}, {}, {}
    for _, path in ipairs(paths) do
        local parent = path:match("^Modules/") and modules or (path:match("^Client/") and client or root)
        local name = path:match("([^/]+)%.lua$")
        if name == "Main.client" then name = "Main" end
        byPath[path] = node(name, path == "Main.client.lua" and "LocalScript" or "ModuleScript", parent, path)
    end
    local projectRequire
    projectRequire = function(target)
        if not owned[target] then return nativeRequire(target) end
        local path = target.Path
        assert(path and compiled[path], "[PLY] Unknown project import")
        if cache[path] ~= nil then return cache[path] end
        assert(not loading[path], "[PLY] Circular or concurrent import: " .. path)
        loading[path] = true
        local context = setmetatable({script = target, require = projectRequire}, {__index = hostEnvironment})
        local ok, value = pcall(setfenv(compiled[path], context))
        loading[path] = nil
        if not ok then state.files[path] = "failed"; error(path .. ": " .. tostring(value), 0) end
        assert(value ~= nil, "[PLY] Module returned nil: " .. path)
        cache[path] = value
        state.files[path] = "ready"
        return value
    end
    state.state = "initializing"
    local entry = setfenv(compiled["Main.client.lua"], setmetatable({
        script = byPath["Main.client.lua"], require = projectRequire,
    }, {__index = hostEnvironment}))
    entry()
    local session = env.NewFishLocalSession
    assert(session and session.state == "ready", "[PLY] Main did not finish GUI initialization; check warnings")
    state.state, state.elapsed = "ready", os.clock() - state.started
    print(string.format("[PLY] Initialized in %.2fs. Check module diagnostics in the GUI.", state.elapsed))
end
local ok, err = xpcall(run, function(message) return debug.traceback(tostring(message), 2) end)
if not ok then
    stopWorkers()
    state.state, state.error = "failed", tostring(err)
    warn("[PLY] " .. state.error)
    -- Retrying is safe only before any project code has started executing.
    if not env.NewFishLocalSession then env.PLYBootstrap = nil end
end
return state
