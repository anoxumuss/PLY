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
print(n.." session cleanup assertions passed")
