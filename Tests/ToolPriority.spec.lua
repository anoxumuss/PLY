local checks=0
local function check(ok,msg) assert(ok,msg);checks=checks+1 end
local function fragment(file,start,stop)
    local f=assert(io.open("Modules/"..file..".lua"))
    local s=f:read("*a");f:close()
    local i=assert(s:find(start,1,true))
    return s:sub(i,assert(s:find(stop,i,true))-1)
end
local function fixture(mode)
    local time,activations,casts,equips=10,0,0,0
    local config={AutoCast=true,isEquipRpd=true,AutoOpenBait=true}
    local env=setmetatable({_G={Config=config},os={clock=function()return time end},
        task={wait=coroutine.yield,spawn=function(fn)fn()end},
        warn=function()end,tick=function()return time end},{__index=_G})
    local tools=assert(loadfile("Modules/Utils.lua","t",env))()
    env._G.getMod=function()return tools end
    local player={Name="Test"}
    env.LocalPlayer=player
    local pack,char,gui={},{},{}
    player.Character=char
    local function tool(name,parent)
        return {Name=name,Parent=parent,Enabled=false,IsA=function(_,k)return k=="Tool"end,
            FindFirstChild=function(self,k)return self[k] end}
    end
    local rod=tool("Bait Rod",char)
    local crate=tool("Bait Crate",pack)
    local other=tool("Compass",nil)
    if mode=="empty" then crate.Parent=nil end
    function crate:Activate()
        activations=activations+1
        if mode=="throw" then error("test activation failure") end
        if mode=="consumed" then self.Parent=nil end
    end
    function player:FindFirstChild(k)
        if k=="Backpack" then return pack elseif k=="PlayerGui" then return gui end
    end
    function gui:FindFirstChild(k)return self[k]end
    function char:GetAttribute(k)return self[k]end
    function char:GetChildren()
        local items={}
        for _,item in ipairs({rod,crate,other}) do
            if item.Parent==self then items[#items+1]=item end
        end
        return items
    end
    pack.GetChildren=char.GetChildren
    function pack:FindFirstChild(name)if name==rod.Name and rod.Parent==pack then return rod end end
    function char:FindFirstChild(k)if k=="HumanoidRootPart"then return {} end end
    function char:FindFirstChildOfClass(k)
        if k=="Humanoid" then return {EquipTool=function(_,v)equips=equips+1;v.Parent=char end} end
        return self:GetChildren()[1]
    end
    local stats={Value=rod.Name}
    function stats:FindFirstChild()return stats end
    env.workspace=stats
    local equip=assert(load(fragment("MiscFishing","local tools =","local function v12").."return v7","equip","t",env))()
    local open=assert(load(fragment("AutoBuyBait","local locations =","local function v18").."return v5","open","t",env))()
    local heartbeat
    env.RunService={Heartbeat={Connect=function(_,fn)heartbeat=fn end}}
    env.v49=function()return char:FindFirstChildOfClass("Tool")end
    env.v58=function()casts=casts+1 end
    env.resetAutoCastState=function()end
    local cast=fragment("AutoCast","local n1 = 1","local function getTargetPosition")
        ..fragment("AutoCast","task.spawn(function()\n\tif connection","local function v73")
        .."return function(state)n1=state;n3=tick() end"
    local phase=assert(load(cast,"heartbeat","t",env))()
    local function run()return open(nil,function()return config.AutoOpenBait end,true)end
    local co=coroutine.create(run)
    local function step()
        local ok,delay=coroutine.resume(co)
        assert(ok,delay)
        time=time+(type(delay)=="number" and delay or .1)
        return delay
    end
    if mode=="empty" then
        check(step()==false and rod.Parent==char and not tools.BaitTurnPending(),"no swap with empty inventory")
        return
    end
    if mode=="queuedCancel" then
        phase(2)
        check(step()==.05 and tools.BaitTurnPending(),"waiting for cast")
        config.AutoOpenBait=false
        check(step()==false and not tools.BaitTurnPending() and rod.Parent==char,"cancelled queue leaves rod equipped")
        phase(1)
        heartbeat()
        check(casts==1,"no pending reservation after cancellation")
        return
    end
    if mode=="active" then
        phase(2)
        check(step()==.05 and rod.Parent==char,"cast takes priority")
        heartbeat()
        phase(1)
        env._G.IsReeling=true
        check(step()==.05 and rod.Parent==char,"reel takes priority")
        env._G.IsReeling=false
        gui.shakeui={Enabled=true}
        check(step()==.05 and rod.Parent==char,"shake takes priority")
        gui.shakeui=nil
        rod.bobber={}
        check(step()==.05 and rod.Parent==char,"bobber takes priority")
        rod.bobber=nil
        heartbeat()
        check(casts==0,"pending turn prevents another cast")
    end
    check(step()==.2 and rod.Parent==pack,"rod stowed only after idle")
    check(tools.BaitToolBusy(),"owns slot")
    if mode=="active" then
        local entered=false
        local ok,why=tools.WithBaitTurn(player,char,function()return true end,function()entered=true end)
        check(not ok and why=="busy" and not entered,"second opener excluded")
    end
    equip()
    check(equips==0,"rod worker does not take the slot")
    check(step()==.25 and crate.Parent==char,"container equipped")
    heartbeat()
    check(casts==0,"no cast with container equipped")
    if mode=="cancel" then config.AutoOpenBait=false end
    if mode=="respawn" then player.Character={} end
    if mode=="manual" then crate.Parent=pack;other.Parent=char end
    if mode=="reel" then gui.reel={Enabled=true} end
    if step()==.65 then step() end
    check(coroutine.status(co)=="dead" and not tools.BaitTurnPending(),"slot released after "..mode)
    if mode=="respawn" then
        check(rod.Parent==pack and activations==0,"old turn leaves new character alone")
    elseif mode=="manual" then
        check(other.Parent==char and rod.Parent==pack and activations==0,"manual selection kept")
    else
        check(rod.Parent==char and crate.Parent~=char,"original tool restored after "..mode)
        local attempted=mode=="active" or mode=="throw" or mode=="consumed"
        check(activations==(attempted and 1 or 0),"activation count "..mode)
        if mode=="consumed" then check(crate.Parent==nil,"consumed tool stays gone") end
        if mode=="active" then heartbeat();check(casts==1,"casting resumes") end
    end
end
for _,mode in ipairs({"empty","queuedCancel","active","cancel","respawn","manual","reel","throw","consumed"}) do fixture(mode) end
local queue,enabled,visits={},nil,0
local scope=setmetatable({
    _G={Config={}},task={spawn=function(fn)queue[#queue+1]=coroutine.create(fn)end,wait=coroutine.yield},
    v7=function()return {OpenNext=function(valid)
        visits=visits+1
        coroutine.yield()
        if valid() then visits=visits+10 end
        return true
    end} end,
    p10={AddToggle=function(_,opt)enabled=opt.Callback end}
},{__index=_G})
local panel=fragment("Autos",'Title = "Auto Open Bait",',"local function v681")
assert(load("local baitGeneration=0; p10:AddToggle({"..panel,"toggle","t",scope))()
enabled(true)
check(coroutine.resume(queue[1]) and visits==1,"first worker starts")
enabled(false);enabled(true)
check(coroutine.resume(queue[2]) and visits==2,"replacement worker starts")
check(coroutine.resume(queue[1]) and visits==2,"old activation rejected")
check(coroutine.resume(queue[1]) and coroutine.status(queue[1])=="dead","old loop exits")
check(coroutine.resume(queue[2]) and visits==12,"only newest activation commits")
enabled(false)
check(coroutine.resume(queue[2]) and coroutine.status(queue[2])=="dead","final worker exits")
local shared=dofile("Modules/Utils.lua")
local notices={}
shared.ActivityNotice=function(msg)notices[#notices+1]=msg end
shared.CastActive=function()return true end
check(not shared.ReserveBackground("Auto Sell") and notices[1]:find("fishing"),"active cast protected")
shared.CastActive=nil
shared.BackgroundConflict=function()return "Freeze Character"end
check(not shared.ReserveBackground("Storage") and notices[2]:find("Freeze Character"),"conflict reported")
shared.BackgroundConflict=nil
local release=shared.ReserveBackground("Storage")
check(release and shared.BackgroundOwner()=="Storage","reserved during background work")
check(not shared.ReserveBackground("Auto Sell"),"no simultaneous inventory work")
local success,cause=shared.WithBaitTurn()
check(not success and cause=="busy","bait waits during storage")
release()
local release2=shared.ReserveBackground("Auto Sell")
release()
check(shared.BackgroundOwner()=="Auto Sell","old cleanup cannot release new task")
release2()
check(not shared.BackgroundOwner(),"inventory released")
print(checks.." tool priority assertions passed")
