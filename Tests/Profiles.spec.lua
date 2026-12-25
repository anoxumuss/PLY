-- Offline tests using in-memory stand-ins. No real filesystem operations or Roblox gameplay.
local Integration = dofile("Integration.lua")
local originalRequire = require
local root = {FindFirstChild=function(_, name) return name end}
script = {Parent={Parent=root}}
require = function(name)
    assert(name == "Integration")
    return Integration
end
local Config = dofile("Modules/Config.lua")
local AutoConfig = dofile("Modules/AutoConfig.lua")
local checks = 0
local function check(ok)
    assert(ok)
    checks = checks + 1
end
check(type(_G.Config) == "table" and type(_G.__var) == "table")
check(Config.SaveConfig("Default") == false)
check(Config.LoadConfig("Default") == false)
local saved, loaded
_G.saveConfig = function(name) saved=name; return true end
_G.loadConfig = function(name, teleport) loaded=name; assert(teleport==false); return true end
_G.getMod = function(name) if name=="Config" then return Config end end
check(AutoConfig.SaveConfig("Sample") == true and saved=="Sample")
check(AutoConfig.LoadConfig("Sample") == true and loaded=="Sample")
check(AutoConfig.SaveConfig("../other") == false and saved=="Sample")
check(AutoConfig.LoadConfig("a/b") == false and loaded=="Sample")
check(Config.SaveConfig(false)==false and saved=="Sample")
check(Config.LoadConfig(false)==false and loaded=="Sample")
check(Config.SaveConfig()==true and saved=="Sample")
check(Config.LoadConfig()==true and loaded=="Sample")

check(#AutoConfig.GetConfigs()==1)
isfolder = function(path) return path=="NewFishLocalConfigs/" end
listfiles = function()
    return {"NewFishLocalConfigs/Default.json", "NewFishLocalConfigs/Sample.json",
            "NewFishLocalConfigs/Sample.json", "NewFishLocalConfigs/Bad.Name.json",
            "NewFishLocalConfigs/not-json.txt"}
end
local names=AutoConfig.GetConfigs()
check(#names==2 and names[1]=="Default" and names[2]=="Sample")
check(AutoConfig.DeleteConfig("Sample")==false)
local deleted
isfile = function(path) return path=="NewFishLocalConfigs/Sample.json" end
delfile = function(path) deleted=path end
check(AutoConfig.DeleteConfig("../other")==false and deleted==nil)
check(AutoConfig.DeleteConfig("Sample")==true and deleted=="NewFishLocalConfigs/Sample.json")
check(AutoConfig.DeleteConfig("Missing")==false)
delfile=function() error("mock permission denied") end
check(AutoConfig.DeleteConfig("Sample")==false)
delfile=function() return false, "permission denied" end
check(AutoConfig.DeleteConfig("Sample")==false)
_G.saveConfig=function() return "not a success result" end
check(Config.SaveConfig("Sample")==false)
_G.loadConfig=function() return 1 end
check(Config.LoadConfig("Sample")==false)
_G.getMod=function()error("module unavailable")end
check(AutoConfig.SaveConfig("Sample")==false)
_G.getMod=function()return {SaveConfig=function()error("adapter unavailable")end}end
check(AutoConfig.SaveConfig("Sample")==false)
getgenv=function()error("environment unavailable")end
_G.saveConfig=function()return true end
check(Config.SaveConfig("Sample")==true)
getgenv=function()return true end
check(Config.SaveConfig("Sample")==true)
require=originalRequire
print(tostring(checks) .. " offline profile adapter assertions passed")
