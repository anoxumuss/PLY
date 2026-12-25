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
local function fragment(path,a,b)
    local f=assert(io.open(path))
    local s=f:read("*a");f:close()
    local start=assert(s:find(a,1,true))
    return s:sub(start,assert(s:find(b,start,true))-1)
end
local settings=Integration.validateProfile({Config={AutoOpenBaitCrate=false}},_G.Config)
check(settings.AutoOpenBaitCrate==false)
local state={currentConfigFile="Default"}
local previous={X=1,Y=2,Z=3}
local candidate={X=4,Y=5,Z=6}
local config={SavedPosition=previous}
local accept=false
local encoded
local env=setmetatable({
    getgenv=function()return state end,_G={Config=config},Integration=Integration,
    profileFolder="profiles/",isfolder=function()return true end,makefolder=function()end,
    writefile=function()return accept end,typeof=function()return "CFrame" end,
    warn=function()end,print=function()end,
    game={GetService=function()return {JSONEncode=function(_,data)encoded=data;return "{}"end}end}
},{__index=_G})
local body=fragment("Main.client.lua","    getgenv().saveConfig = function","    local listOK, files")
assert(load(body,"save","t",env))()
check(not state.saveConfig("Test",candidate) and config.SavedPosition==previous)
check(state.currentConfigFile=="Default" and state.totalSaves==nil)
accept=true
check(not state.saveConfig(false,candidate) and config.SavedPosition==previous)
check(state.saveConfig("Test",candidate) and config.SavedPosition==candidate)
check(encoded.Config.SavedPosition.x==4 and state.currentConfigFile=="Test")
local refs={}
local section={}
function section:AddInput(opt)
    refs[opt.Title]=opt
    function opt:Set(v) self.Value=v end
    function opt:SetValues(_,v) self:Set(v) end
    return opt
end
section.AddDropdown=section.AddInput
section.AddButton=section.AddInput
env.AutoSaveSection=section
env.getMod=function() return {GetConfigs=function()return {"Test","Default"} end,
    DeleteConfig=function(name)return name=="Test" end} end
local panel=fragment("Modules/Exclusive.lua",'    local AutoConfig = getMod("AutoConfig")',"\nend\nreturn Init")
assert(load(panel,"profiles","t",env))()
local input,drop=refs["Config Name"],refs["Saved Configs"]
check(input.Default=="Test" and drop.Default=="Test")
input.Callback("Default")
check(drop.Value=="Default")
drop.Callback("Test")
check(input.Value=="Test")
refs["Delete Config"].Callback()
check(input.Value=="" and drop.Value=="")
print(tostring(checks) .. " offline profile adapter assertions passed")
