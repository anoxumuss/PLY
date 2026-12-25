local co
task={spawn=function(fn)co=coroutine.create(fn)end,wait=coroutine.yield}
local players={LocalPlayer={},GetPlayers=function()return {}end}
game={GetService=function()return players end}
local zones={}
local zone={Name="A",Parent=zones,Position=10,IsA=function(_,kind)return kind=="BasePart"end}
local list={zone}
zones.FindFirstChild=function(_,key) if key=="fishing" then return {GetChildren=function()return list end} end end
workspace={FindFirstChild=function(_,key)if key=="zones" then return zones end end}
local made={}
local function count()
 local n=0
 for _,x in ipairs(made) do if x.Parent then n=n+1 end end
 return n
end
Instance={new=function(kind)
 local x={Destroy=function(self) self.Parent=nil end,FindFirstChildWhichIsA=function()end}
 if kind=="BillboardGui" then made[#made+1]=x end
 return x
end}
Enum={Font={GothamBold=1}}
UDim2={new=function()return {}end};Vector3=UDim2
Color3={new=UDim2.new,fromRGB=UDim2.new}
local folder=setmetatable({IsA=function()return false end,FindFirstChild=function()end},{__index=function(_,k)error("Folder has no "..k)end})
local npc={Name="Merchant",FindFirstChild=function()return zone end}
local contents={folder,npc}
local world={FindFirstChild=function()return {GetChildren=function()return contents end}end}
workspace.world=world
workspace.FindFirstChild=function(_,k)if k=="world"then return world elseif k=="zones" then return zones end end
players.GetPlayers=function()return {{Name="Test",Character=npc}}end
zones.Parent=workspace
local function model() return true end
local fish={Name="Fish",IsA=model,GetAttribute=function()return "Fish"end,FindFirstChild=function()return zone end}
local rarity={Name="Rare",IsA=model,GetChildren=function()return {fish}end}
local active={FindFirstChild=function(_,k)if k=="roamingFish"then return {GetChildren=function()return {rarity}end}end end}
local prior=workspace.FindFirstChild
workspace.FindFirstChild=function(w,k)if k=="active"then return active end return prior(w,k)end
zone.Name="Kraken"
local total=0
local function check(ok,why) assert(ok,why);total=total+1 end
local function tick()
    local ok,msg=coroutine.resume(co)
    assert(ok,msg)
    assert(coroutine.status(co)=="suspended","refresh loop stopped")
    return msg
end
local esp=dofile("Modules/ESP.lua")
debug.sethook(co,function()error("loop did not yield")end,"",1000000)
for _,key in ipairs({"Players","Hunts","Zones","ZonesAll","Roaming","NPCs"})do
    esp(key,true)
    tick();tick()
    check(count()==1,key.." renders once")
    tick()
    check(count()==1,key.." stable after refresh")
    esp(key,false)
    check(count()==0,key.." off")
end
esp("NPCs",true)
tick();tick()
contents={folder}
tick()
check(count()==0,"removed NPC still has parented root")
esp.PurgeAll()
local controls,clear={},nil
local section={}
function section:AddToggle(options)
    function options:Set(v) self.Value=v end
    controls[options.Title]=options
    return options
end
function section:AddButton(options) clear=options.Callback end
local file=assert(io.open("Main.client.lua"))
local text=file:read("*a");file:close()
local start=assert(text:find("    local espControls = {}",1,true))
local panel=text:sub(start,assert(text:find("    local clientFolder",start,true))-1)
assert(load(panel,"panel","t",setmetatable({
    getMod=function()return esp end,EspEventSection=section,EspCharacterSection=section
},{__index=_G})))()
local function turnOn(key)
    controls[key]:Set(true)
    controls[key].Callback(true)
    tick();tick()
end
local all,regular="ESP All Fishing Zones","ESP Fishing Zones"
turnOn(all)
turnOn(regular)
check(count()==1 and not controls[all].Value,"all to regular")
turnOn(all)
check(count()==1 and not controls[regular].Value,"regular to all")
list={}
tick()
check(count()==0,"zone removed without unparenting")
list={zone};contents={npc,folder}
for key in pairs(controls) do turnOn(key) end
check(count()==5,"all independent groups active together")
clear()
check(count()==0,"clear releases labels immediately")
for key,control in pairs(controls) do check(control.Value==false,key.." visually reset") end
tick();tick()
check(count()==0,"clear persists")
turnOn("ESP NPC")
check(count()==1,"explicit reactivation")
esp.Shutdown()
check(count()==0,"shutdown releases labels")
print(total.." ESP lifecycle checks passed")
