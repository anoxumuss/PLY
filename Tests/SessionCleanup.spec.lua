-- Exercise delayed callbacks without a running game.
local n=0
local function check(ok,label) assert(ok,label); n=n+1 end
local function section(path,a,b)
    local f=assert(io.open(path))
    local s=f:read("*a")
    f:close()
    local i=assert(s:find(a,1,true))
    return s:sub(i,assert(s:find(b,i,true))-1)
end
local function signal()
    return {Connect=function(self,func) self.fire=func end}
end
local controls,objects,rendering={},{},true
local cfg={}
local env=setmetatable({
    _G={Config=cfg},
    RunService={Set3dRenderingEnabled=function(_,enabled) rendering=enabled end},
    LocalPlayer={FindFirstChild=function() return {} end},
    Color3={new=function() return {} end},UDim2={new=function() return {} end},
    Enum={Font={GothamBold=1}},
    Instance={new=function(class)
        local obj={Activated=signal(),Destroying=signal()}
        function obj:Destroy() self.Destroying.fire() end
        objects[class]=obj
        return obj
    end},
    Window={Instance={Destroying=signal()}},
    ScreenSection={AddToggle=function(_,opt)
        function opt:Set(value) self.Value=value end
        controls[opt.Title]=opt
        return opt
    end}
},{__index=_G})
local saver=section("Modules/MiscFeatures.lua","local ScreenGui","\nreturn {")
local misc={SetScreenSaver=assert(load(saver.."\nreturn v48","overlay","t",env))()}
env.getMod=function() return misc end
local ui=section("Main.client.lua","    local screenControls = {}","    GraphicsSection:AddToggle({")
assert(load(ui,"controls","t",env))()
local black,white=controls["Black screen"],controls["White screen"]
black.Callback(true)
check(not rendering and black.Value and cfg.BlackScreen,"black active")
local stale=objects.TextButton.Activated.fire
white.Callback(true)
stale()
check(not rendering and not black.Value and white.Value and cfg.WhiteScreen,"stale tap ignored")
objects.TextButton.Activated.fire()
check(rendering and not white.Value and not cfg.WhiteScreen,"tap restores rendering")
black.Callback(true)
objects.ScreenGui:Destroy()
check(rendering and not black.Value and not cfg.BlackScreen,"external destruction")
white.Callback(true)
env.Window.Instance.Destroying.fire()
check(rendering and not cfg.WhiteScreen,"window closed")
local saved=dofile("Integration.lua").profileSettings({BlackScreen=true,WhiteScreen=true,LowGraphics=true})
check(saved.BlackScreen==nil and saved.WhiteScreen==nil and saved.LowGraphics,"overlay is session only")

local loop=section("Modules/AutoBuyBait.lua","local function v78()","\nv78()")
local function simulate(autoOpen,interrupt)
    local first,opened,equipped=true,0,0
    local config={AutoBuyBait=true,AutoOpenBaitCrate=autoOpen,AutoEquipBait=true}
    local scope=setmetatable({
        _G={Config=config},purchaseBait=function() return true end,
        v5=function() opened=opened+1 end,v75=function() equipped=equipped+1 end,
        task={spawn=function(fn) fn() end,wait=function(seconds)
            if seconds==1.5 then local run=first;first=false;return run end
            if interrupt then interrupt(config) end
        end}
    },{__index=_G})
    assert(load(loop.."\nv78()","bait","t",scope))()
    return opened,equipped
end
local opened,equipped=simulate(false)
check(opened==0 and equipped==1,"honor off setting independently")
opened,equipped=simulate(true)
check(opened==1 and equipped==1,"enabled actions run once")
opened,equipped=simulate(true,function(c) c.SelectedBait="Other" end)
check(opened==0 and equipped==0,"selection changed")
opened,equipped=simulate(true,function(c) c.AutoBuyBait=false end)
check(opened==0 and equipped==0,"cancelled during delay")
check(simulate(true,function(c) c.AutoOpenBaitCrate=false end)==0,"disabled during delay")
check(simulate(true,function(c) c.AutoOpenBait=true end)==0,"inventory opener takes ownership of purchases")
-- Each release must survive failures in earlier cleanup handlers.
local restored={}
local function track(name)
    return function(on)
        if on==false then restored[name]=true end
    end
end
misc.SetRemoveFog=function() error("lighting gone") end
misc.SetBoostFPS=track("boost")
misc.SetLowGraphics=track("quality")
env.SetFreezeCharacter=track("freeze")
env.WalkSpeed={SetNoClip=track("collision"),SetSpeed=track("speed"),SetJumpPower=track("jump"),SetInfJump=track("inf")}
env.DisableOxygen={SetEnabled=track("oxygen")}
env.ESP={Shutdown=track("esp")}
env.AntiAFK=setmetatable({},{__call=function(_,v)track("idle")(v)end})
env.Window.Instance.Destroying.fire()
for _,key in ipairs({"boost","quality","freeze","collision","speed","jump","inf","oxygen","esp","idle"}) do
    check(restored[key],"restored "..key)
end

local U=dofile("Modules/Utils.lua")
local mixed=U.CatalogNames({Rod={},[1]={Name="Rod"},[2]="Cage",[3]={Name=123},[4]=false,[5]="  ",__index={},Template={Name="Bait"}})
table.sort(mixed)
check(table.concat(mixed,",")=="Bait,Cage,Rod","mixed catalog sorted once")
check(#U.CatalogNames(false)==0,"invalid catalog ignored")

local later,listeners,paused,resumed,disconnected=nil,{},0,0,0
local function listener(enabled)
    return {Enabled=enabled,Disable=function()paused=paused+1 end,Enable=function()resumed=resumed+1 end,
        Disconnect=function()disconnected=disconnected+1 end}
end
local idleEnv=setmetatable({
    _G={Config={}}, game={GetService=function()return {LocalPlayer={}}end},
    getconnections=function()return listeners end,
    task={spawn=function(fn)later=fn end,wait=function()end}
},{__index=_G})
local idle=assert(loadfile("Modules/AntiAFK.lua","t",idleEnv))()
idle(true)
local old=later
idle(false)
listeners={listener(true),listener(false),{Disconnect=function()disconnected=disconnected+1 end}}
idle(true)
old()
check(paused==0,"cancelled listener scan stays cancelled")
later()
idle(false)
idle(false)
check(paused==1 and resumed==1 and disconnected==0,"only reversible owned listeners restored")

local espSource=section("Modules/ESP.lua","local t1 = {","local t2 = {")
local made={}
local espEnv=setmetatable({
    Instance={new=function(kind)
        local obj={Destroy=function(self)self.deleted=true end,FindFirstChildWhichIsA=function()end}
        if kind=="BillboardGui" then made[#made+1]=obj end
        return obj
    end}, UDim2={new=function()end},Vector3={new=function()end},Color3={new=function()end,fromRGB=function()end},
    Enum={Font={GothamBold=1}}
},{__index=_G})
local add,remove,clearGroup,clearAll=assert(load(espSource.."return v35,removeTarget,v17,v22","esp","t",espEnv))()
local other={Name="BF_ESP",Destroy=function(self)self.deleted=true end}
local target={Parent={},GetChildren=function()return {other}end}
add(target,"first",nil,"NPCs")
add(target,"second",nil,"Zones")
clearGroup("NPCs")
check(made[1].deleted and not made[2].deleted and not other.deleted,"only chosen group cleared")
add(target,"new",nil,"Zones")
check(made[2].deleted and not made[3].deleted,"replacement releases previous owner")
remove(target)
check(made[3].deleted and not other.deleted,"target cleanup preserves unrelated objects")
add(target,"custom")
clearAll()
check(made[4].deleted and not other.deleted,"clear custom objects by reference")

local storage=section("Modules/AutoStorage.lua","local function selectedEvent","local function v68()")
local status="Goldstorm 04:21"
local config={AutoSellStorage=true,AutoSellEvents={"goldstorm"}}
local match,current=assert(load(storage.."return selectedEvent,activeEvent","events","t",
    setmetatable({_G={Config=config},v14=function()return status end},{__index=_G})))()
check(current()=="goldstorm","event selected")
status="Buffed Goldstorm 04:20"
check(current()==nil,"similar event rejected")
config.AutoSellEvents={"buffed goldstorm"}
check(current()=="buffed goldstorm","explicit buffed event")
config.AutoSellStorage=false
check(current()==nil,"disabled while waiting")
check(match("Blackout",{blackout=false})==nil,"unchecked entry")
check(match("Blackout",{"","[",".*",true,5})==nil,"invalid selections")
check(match("Blackout Goldstorm",{"blackout","goldstorm"})==nil,"ambiguous label")
check(match("NotGoldstorm",{"goldstorm"})==nil,"partial word")
local drop=section("Modules/Exclusive.lua",'Title = "Select Admin Events"', '    ExclusiveSection:AddToggle({')
local save=assert(load("return {"..drop:match("(.-)%)%s*$"),"dropdown","t",{_G={Config=config},pairs=pairs,type=type,table=table}))()
save.Callback({Goldstorm=false,Blackout=true})
check(#config.AutoSellEvents==1 and config.AutoSellEvents[1]=="blackout","skip unchecked map entries")

local pending,dispatches,removed={},0,0
local workerEnv=setmetatable({
    _G={Config=config},v14=function()return "Blackout" end,
    Workspace={FindFirstChild=function()end},
    Instance={new=function()return {Destroy=function()removed=removed+1 end}end},
    task={spawn=function(fn)pending[#pending+1]=fn end,wait=coroutine.yield},
    ReplicatedStorage={WaitForChild=function()return {WaitForChild=function()
        config.AutoSellStorage=false
        return {InvokeServer=function()dispatches=dispatches+1 end}
    end}end}
},{__index=_G})
local body=section("Modules/AutoStorage.lua","local function selectedEvent","\nreturn {")
local start=assert(load("local u7,u8\n"..body.."return v68","storage","t",workerEnv))()
config.AutoSellStorage=true
start()
local co=coroutine.create(pending[1])
check(coroutine.resume(co) and #pending==2,"one sale scheduled")
pending[2]()
check(dispatches==0,"cancel pending sale after toggle off")
check(coroutine.resume(co) and removed==1,"temporary object removed on stop")
print(n.." session cleanup assertions passed")
