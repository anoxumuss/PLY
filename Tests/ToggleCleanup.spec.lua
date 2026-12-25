local count = 0
local function check(ok, message)
    assert(ok, message)
    count = count + 1
end
local function fragment(path, first, last)
    local f = assert(io.open(path))
    local text = f:read("*a")
    f:close()
    local a = assert(text:find(first,1,true))
    return text:sub(a,assert(text:find(last,a,true))-1)
end
local function signal()
    local list = {}
    return {
        Connect = function(_,fn)
            list[fn] = true
            return {Disconnect = function() list[fn] = nil end}
        end,
        fire = function(_,...) for fn in pairs(list) do fn(...) end end,
        empty = function() return next(list) == nil end,
    }
end
local light = {FogStart=15, FogEnd=340, ChildAdded=signal(), Changed=signal()}
local function atmosphere(d,h)
    return {Density=d,Haze=h,Parent=light,IsA=function(_,k)return k=="Atmosphere" end}
end
local sky = atmosphere(.3,1.5)
light.GetChildren = function() return {sky} end
local fog = assert(load("local Lighting=...\n"..fragment("Modules/MiscFeatures.lua","local fogSession","local connection4").."return v36"))(light)
light.FogStart = 42
fog(false)
check(light.FogStart==42,"idle off is harmless")
fog(true)
fog(true)
check(sky.Density==0 and sky.Haze==0,"atmosphere cleared")
local late = atmosphere(.1,2)
light.ChildAdded:fire(late)
check(late.Haze==0,"late atmosphere")
light.FogEnd=650
light.Changed:fire("FogEnd")
check(light.FogEnd==1000000,"active fog")
fog(false)
check(light.FogStart==42 and light.FogEnd==340,"activation values restored")
check(sky.Density==.3 and sky.Haze==1.5 and late.Density==.1 and late.Haze==2,"both skies restored")
check(light.Changed.empty() and light.ChildAdded.empty(),"fog listeners disconnected")
light.FogEnd=975
fog(true)
fog(false)
check(light.FogEnd==975,"new snapshot each time")
local run = {Heartbeat=signal(),Stepped=signal()}
local player = {CharacterAdded=signal()}
game = {Players={LocalPlayer=player},RunService=run,UserInputService={JumpRequest=signal()}}
function game:GetService(key) return self[key] end
Vector3={new=function()return {}end}
_G.Config={}
local function character(speed,anchors)
    local hum={WalkSpeed=speed,JumpPower=34,JumpHeight=8,GetPropertyChangedSignal=signal}
    local root={Anchored=anchors,CanCollide=true,IsA=function()return true end}
    local other={CanCollide=false,IsA=root.IsA}
    player.Character={FindFirstChildOfClass=function()return hum end,FindFirstChild=function()return root end,
        GetDescendants=function()return {root,other}end}
    return hum,root,other
end
local freeze=assert(load(fragment("Main.client.lua","    local freezeConn = nil","    local _tInfJump").."return SetFreezeCharacter"))()
local ws=dofile("Modules/WalkSpeed.lua")
local first,root,other=character(21,true)
freeze(false)
ws.SetSpeed(false)
ws.SetJumpPower(false)
check(first.WalkSpeed==21 and first.JumpHeight==8 and root.Anchored,"no reset without activation")
ws.SetSpeed(true,40)
ws.SetSpeed(true,55)
ws.SetJumpPower(true,60)
ws.SetNoClip(true)
freeze(true)
run.Heartbeat:fire()
run.Stepped:fire()
check(first.WalkSpeed==55 and first.JumpHeight==60 and not root.CanCollide,"overrides applied")
local second,nextRoot=character(19,false)
run.Heartbeat:fire()
run.Stepped:fire()
check(nextRoot.Anchored and not nextRoot.CanCollide,"new root tracked")
ws.SetSpeed(false)
check(first.WalkSpeed==21 and second.WalkSpeed==19 and first.JumpHeight==60,"independent speed restoration")
ws.SetJumpPower(false)
ws.SetNoClip(false)
freeze(false)
check(root.Anchored and not nextRoot.Anchored,"restore both anchor states")
check(root.CanCollide and nextRoot.CanCollide and not other.CanCollide,"restore only modified collisions")
check(first.JumpPower==34 and second.JumpHeight==8,"custom jump settings")
check(run.Heartbeat.empty() and run.Stepped.empty(),"frame listeners disconnected")
player.Character.WaitForChild=coroutine.yield
_G.Config=nil
local co=coroutine.create(function()ws.SetInfJump(true)end)
assert(coroutine.resume(co))
ws.SetInfJump(false)
assert(coroutine.resume(co,second))
check(coroutine.status(co)=="dead" and game.UserInputService.JumpRequest.empty(),"cancel pending mobile bind")
print(count.." toggle cleanup assertions passed")
