-- Offline-only test doubles for the server directory; no real Roblox calls.
local n=0
local function check(ok, label) assert(ok,label);n=n+1 end
local function signal()
    local s={handlers={}}
    function s:Connect(fn)
        self.handlers[#self.handlers+1]=fn
        return {Disconnect=function()end}
    end
    return s
end
local now=1000
os.time=function()return now end
os.clock=function()return now end
local spawned, delayed, writes, removal, selected={},{},0,nil,nil
task={spawn=function(fn) spawned[#spawned+1]=fn end,wait=function()coroutine.yield()end,delay=function(_,fn) delayed[#delayed+1]=fn end}
Enum={SortDirection={Descending="desc"}}
local players={MaxPlayers=10,PlayerRemoving=signal()}
function players:GetPlayers()return {}end
local function player(id)
    return {UserId=id,Parent=players,IsA=function(_,name)return name=="Player"end}
end
typeof=function(v)return type(v)=="table" and "Instance" or type(v)end
Instance={new=function()return {}end}
local map={}
function map:SetAsync(id,value,ttl) writes=writes+1;check(id=="current" and ttl==90 and value.capacity==10,"heartbeat")return true end
function map:RemoveAsync(id)removal=id end
function map:GetRangeAsync()return {
    {key="current",value={players=0,capacity=10,updated=now}},
    {key="full",value={players=10,capacity=10,updated=now}},
    {key="stale",value={players=0,capacity=10,updated=now-999}},
    {key="b",value={players=4,capacity=10,updated=now}},
    {key="a",value={players=2,capacity=10,updated=now}},
}end
local tele={TeleportInitFailed=signal()}
function tele:TeleportAsync(place,users,opts)
    check(place==123 and #users==1,"same-place authorized move")
    selected=opts.ServerInstanceId
end
local services={RunService={IsServer=function()return true end},Players=players,MemoryStoreService={GetSortedMap=function()return map end},TeleportService=tele}
game={PrivateServerId="",JobId="current",PlaceId=123,GetService=function(_,name)return services[name]end,BindToClose=function()end}
warn=function()end
local d=dofile("Server/ServerDirectory.lua")
check(d.List()==nil,"stopped directory")
check(d.Start() and d.Start() and #spawned==1,"single heartbeat")
local co=coroutine.create(spawned[1]);check(coroutine.resume(co) and writes==1,"heartbeat ran")
local rows=d.List()
check(#rows==2 and rows[1].id=="a" and rows[2].id=="b","available sorted servers only")
rows[1].id="tamper";check(d.List()[1].id=="a","independent results")
local p=player(1)
check(d.AutoHop(p) and selected=="a","auto selection")
check(d.AutoHop(p)==false,"duplicate request blocked")
delayed[1]();check(d.Join(p,"b")==false,"cooldown")
now=now+31;check(d.Join(p,"b") and selected=="b","explicit selection")
check(d.Join(player(2),"missing")==false,"invalid destination blocked")
check(d.Join(nil)==false,"invalid player")
check(d.Join(player(2),"b"),"missing destination does not consume transfer cooldown")
now=now+31
local stamp=now
function map:GetRangeAsync()
    return {false, {key=string.rep("x",129),value={players=1,capacity=5,updated=now}},
        {key="expires",value={players=1,capacity=5,updated=stamp-89}}}
end
check(#d.List()==1,"skip malformed rows and long IDs")
now=now+1
check(#d.List()==0,"expire cached records at TTL")
now=now+10
local original=map.GetRangeAsync
function map:GetRangeAsync() coroutine.yield();return {} end
local old=coroutine.create(d.List)
check(coroutine.resume(old),"old request suspended")
d.Stop()
check(d.Start(),"directory restart")
local fresh=coroutine.create(d.List)
check(coroutine.resume(fresh) and coroutine.status(fresh)=="suspended","new request allowed during stale lookup")
local resumed,ignored,reason=coroutine.resume(old)
check(resumed and ignored==nil and reason=="Directory stopped","stale response ignored")
local denied,why=d.List()
check(denied==nil and why=="Directory refresh in progress","old fetch cannot unlock new fetch")
check(coroutine.resume(fresh),"fresh request completes")
map.GetRangeAsync=original
d.Stop();check(removal=="current" and d.List()==nil,"shutdown removes registration")
game.PrivateServerId="private";check(d.Start()==false,"private servers not listed")
print(n.." offline server-directory assertions passed")
