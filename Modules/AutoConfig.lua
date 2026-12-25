-- Local profile compatibility adapter. All profile I/O uses the local namespace.
local Integration = require(script.Parent.Parent:FindFirstChild("Integration"))
local folder = "NewFishLocalConfigs/"
local function getConfigs()
    local ok, files = pcall(function()
        if type(isfolder) == "function" and type(listfiles) == "function" and isfolder(folder) then
            return listfiles(folder)
        end
    end)
    return Integration.listProfiles(ok and files or nil, true)
end
local function callConfig(method, name)
    if not Integration.profileName(name) or type(_G.getMod) ~= "function" then return false end
    local ok, result = pcall(function()
        local config = _G.getMod("Config")
        if type(config) ~= "table" or type(config[method]) ~= "function" then return false end
        return config[method](name)
    end)
    return ok and result == true
end
return {
    GetConfigs = getConfigs,
    SaveConfig = function(name) return callConfig("SaveConfig", name) end,
    LoadConfig = function(name) return callConfig("LoadConfig", name) end,
    DeleteConfig = function(name)
        if not Integration.profileName(name) or type(isfile) ~= "function" or type(delfile) ~= "function" then return false end
        local path = folder .. name .. ".json"
        local ok, deleted = pcall(function()
            if not isfile(path) then return false end
            return Integration.tryStorage(delfile, path)
        end)
        return ok and deleted == true
    end
}
