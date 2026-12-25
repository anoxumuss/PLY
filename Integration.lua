-- Local-only integration utilities; no Roblox game APIs or external requests.
local M = {}

function M.newLoader(allowed, findModule, requireLocal, report)
    local cache, status = {}, {}
    local approved = {}
    for name, enabled in pairs(allowed) do
        if type(name) == "string" and enabled then
            approved[name] = true
            status[name] = {state = "not loaded"}
        end
    end
    local function record(name, state, detail)
        status[name] = {state = state, detail = detail}
        if report and (state == "missing" or state == "error") then
            pcall(report, name .. ": " .. state .. " (" .. tostring(detail) .. ")")
        end
    end
    local function get(name)
        if type(name) ~= "string" or not approved[name] then return nil end
        if cache[name] ~= nil then return cache[name] end
        local entry = status[name]
        if type(entry) ~= "table" then return nil end
        local state = entry.state
        if state == "loading" or state == "missing" or state == "error" then return nil end
        record(name, "loading")
        local found, node = pcall(findModule, name)
        if not found then record(name, "error", node); return nil end
        if not node then record(name, "missing", "expected local ModuleScript"); return nil end
        local ok, value = pcall(requireLocal, node)
        if not ok then record(name, "error", value); return nil end
        if type(value) ~= "table" and type(value) ~= "function" then
            record(name, "error", "expected a table or function module export"); return nil
        end
        cache[name] = value
        if type(value) == "table" and rawget(value, "Availability") == "unavailable" then
            record(name, "unavailable", rawget(value, "Reason"))
        else
            record(name, "ready")
        end
        return value
    end
    return get, cache, status
end

-- A partially initialized client can hold live connections. Do not blindly
-- start another copy or reset its shared configuration in the same session.
function M.claimSession(env)
    if type(env) ~= "table" or env.NewFishLocalSession ~= nil then return nil end
    local entry = {state = "initializing"}
    env.NewFishLocalSession = entry
    return entry
end

function M.profileName(name)
    if type(name) ~= "string" or #name == 0 or #name > 64 then return nil end
    if not name:match("^[%w_%-][%w _%-]*$") or name:match(" $") then return nil end
    local upper = name:upper()
    if upper == "CON" or upper == "PRN" or upper == "AUX" or upper == "NUL"
        or upper:match("^COM[1-9]$") or upper:match("^LPT[1-9]$") then return nil end
    return name
end

function M.finite(n)
    return type(n) == "number" and n == n and n ~= math.huge and n ~= -math.huge
end

function M.copyJSON(value, ancestors, depth)
    local t = type(value)
    if t == "boolean" or t == "string" or M.finite(value) then return value end
    if t ~= "table" then return nil end
    ancestors, depth = ancestors or {}, depth or 0
    if ancestors[value] or depth >= 32 then return nil end
    ancestors[value] = true
    local out = {}
    for k, v in pairs(value) do
        if (type(k) == "string" and not k:match("^<Function>")) or M.finite(k) then
            out[k] = M.copyJSON(v, ancestors, depth + 1)
        end
    end
    ancestors[value] = nil
    return out
end

-- Import validation is stricter than export copying: don't silently truncate
-- malformed input or accept arrays where settings dictionaries are expected.
local function jsonTree(value, ancestors, depth, budget)
    budget.left = budget.left - 1
    if budget.left < 0 or depth > 24 then return false end
    local kind = type(value)
    if kind == "string" then return #value <= 65536 end
    if kind == "boolean" or M.finite(value) then return true end
    if kind ~= "table" or ancestors[value] then return false end
    ancestors[value] = true
    local shape, count, maxIndex = nil, 0, 0
    for key, child in pairs(value) do
        local keyType = type(key)
        if keyType == "string" then
            if #key > 256 or key:match("^<Function>") then return false end
        elseif M.finite(key) and key >= 1 and key % 1 == 0 then
            maxIndex = math.max(maxIndex, key)
        else
            return false
        end
        if shape and shape ~= keyType then return false end
        shape, count = keyType, count + 1
        if not jsonTree(child, ancestors, depth + 1, budget) then return false end
    end
    ancestors[value] = nil
    return shape ~= "number" or maxIndex == count
end
local function dictionary(value)
    if type(value) ~= "table" then return false end
    for key in pairs(value) do if type(key) ~= "string" then return false end end
    return true
end

-- Session state must neither replace a running worker nor survive a restart.
local transient = {
    AutoPotionRunning=true, AutoTotemRunning=true, InfSundialRunning=true,
    TotemLock=true, TotemSummoned=true, LastCycle=true, isFishing=true,
    BreakStreakCurrent=true, PotionCooldowns=true, BlackScreen=true, WhiteScreen=true,
}
function M.profileSettings(config)
    local settings = {}
    for key, value in pairs(config) do
        if not transient[key] then settings[key] = value end
    end
    return M.copyJSON(settings)
end

function M.validateProfile(data, current)
    if not dictionary(data) or not jsonTree(data, {}, 0, {left=20000}) then return nil end
    local config = data.Config
    if config == nil then config = data end
    if not dictionary(config) or (data.Var ~= nil and not dictionary(data.Var)) then return nil end
    local result = M.profileSettings(config)
    local p = result.SavedPosition
    if p ~= nil and (type(p) ~= "table" or not M.finite(p.x) or not M.finite(p.y) or not M.finite(p.z)) then
        return nil
    end
    -- Loading a profile must not introduce unknown setting keys or change
    -- the type of an existing setting. SavedPosition is the nullable exception.
    if current ~= nil then
        if type(current) ~= "table" then return nil end
        for k, v in pairs(result) do
            if k ~= "SavedPosition" then
                if current[k] == nil then
                    result[k] = nil
                elseif type(current[k]) ~= type(v) then
                    return nil
                end
            end
        end
    end
    return result, M.copyJSON(data.Var or {})
end

-- File adapters may return nil on success; an explicit false or exception is
-- a failure. Keep callers from recording false success metadata.
function M.tryStorage(op, ...)
    if type(op) ~= "function" then return false, "storage operation unavailable" end
    local ok, result, detail = pcall(op, ...)
    if not ok then return false, result end
    if result == false then return false, detail or "storage operation failed" end
    return true, result
end

function M.listProfiles(files, includeDefault)
    local names, candidates, seen = {}, {}, {}
    if type(files) == "table" then
        for _, file in pairs(files) do
            local name = type(file) == "string" and file:match("([^/\\]+)%.json$")
            if M.profileName(name) then candidates[#candidates + 1] = name end
        end
    end
    -- Process actual filenames in a deterministic order before deduplication.
    table.sort(candidates)
    for _, name in ipairs(candidates) do
        local folded = name:lower()
        if not seen[folded] then
            names[#names + 1], seen[folded] = name, true
        end
    end
    if includeDefault and not seen.default then names[#names + 1] = "Default" end
    table.sort(names)
    return names
end

function M.displayText(value)
    if value == nil then return "" end
    return tostring(value)
end

function M.normalizeOptions(values)
    local out, seen = {}, {}
    if type(values) ~= "table" then return out end
    for _, v in ipairs(values) do
        if (type(v) == "string" or M.finite(v) or type(v) == "boolean") and not seen[v] then
            out[#out + 1], seen[v] = v, true
        end
    end
    return out
end

function M.normalizeSelection(options, value, multi)
    local allowed = {}
    for _, v in ipairs(M.normalizeOptions(options)) do allowed[v] = true end
    if multi then
        local out = {}
        if type(value) == "table" then
            for _, v in ipairs(value) do
                if allowed[v] then out[#out + 1], allowed[v] = v, nil end
            end
        end
        return out
    end
    if type(value) == "table" then value = value[1] end
    if value ~= nil and allowed[value] then return value end
    return nil
end

return M
