local count=0
local function check(ok,label)assert(ok,label);count=count+1 end
local function read(p)local f=assert(io.open(p));local s=f:read("*a");f:close();return s end
local esp=read("Modules/ESP.lua")
local n=0
for call in esp:gmatch("=[ \t]*(forMeta%d*%['__iter'%]%([^\n]+%))") do
    local name=assert(call:match("^(forMeta%d*)"))
    local a,b,c=assert(load("local "..name.."={__iter=function()return 'iterator','state','key' end};return "..call))()
    check(a=="iterator" and b=="state" and c=="key","ESP iterator triple preserved")
    n=n+1
end
check(n==13,"13 iterator factories tested")
local function runWorker(start,setting)
    local queue={}
    task={spawn=function(fn)queue[#queue+1]=coroutine.create(fn)end,wait=function()coroutine.yield()end}
    _G.Config={[setting]=true,AutoStorageInterval=1}
    start();start()
    check(#queue==1,"only one worker scheduled")
    check(coroutine.resume(queue[1]),"worker starts")
    start();check(#queue==1,"running worker stays unique")
    _G.Config=nil
    check(coroutine.resume(queue[1]) and coroutine.status(queue[1])=="dead","worker exits after config removal")
    _G.Config={[setting]=true}
    start();check(#queue==2,"worker can restart")
end
warn=function()end
local storage=read("Modules/AutoStorage.lua")
local first=assert(storage:find("local storageWorkerRunning=false",1,true))
local last=assert(storage:find("local function v68()",first,true))
local snippet=storage:sub(first,last-1)
local start=assert(load("local u4=false;local function v18()end\n"..snippet.."\nreturn v67"))()
runWorker(start,"AutoStorageEnabled")
local failing=assert(load("local u4=false;local function v18()error('injected failure')end\n"..snippet.."\nreturn v67"))()
local queue={}
task.spawn=function(fn)queue[#queue+1]=fn end
_G.Config={AutoStorageEnabled=true}
failing();queue[1]();failing()
check(#queue==2,"storage failure releases worker lock")
local rods=read("Modules/AutoBuyRod.lua")
first=assert(rods:find("local rodWorkerRunning=false",1,true))
start=assert(load("local t3={};\n"..rods:sub(first)))().StartLoop
runWorker(start,"AutoBuyAllRods")
local potion=read("Modules/AutoPotion.lua")
first=assert(potion:find("local potionWorkerRunning=false",1,true))
last=assert(potion:find("task.spawn(function()",first,true))
local guard=potion:sub(first,last-1)
local queued=0
task.spawn=function()queued=queued+1 end
_G.Config={AutoPotionEnabled=true,AutoPotionRunning=true}
start=assert(load(guard.."task.spawn(function()end)\nend\nreturn v47"))()
start();start()
check(queued==1,"persisted potion flag cannot block or duplicate worker")
print(count.." worker-guard and iterator assertions passed")
