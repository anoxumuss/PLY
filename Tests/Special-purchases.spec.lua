local checks=0
local function check(ok,label)assert(ok,label);checks=checks+1 end
local f=assert(io.open("Modules/Shop.lua"));local src=f:read("*a");f:close()
local a=assert(src:find("    local function purchaseCategory",1,true))
local b=assert(src:find("\n\tp2:AddParagraph({",a,true))
local snippet=src:sub(a,b-1)
local function fixture(mode,missingDisplay,currency)
 local now,queue=0,{}
 os.clock=function()return now end
 task={
  spawn=function(fn)queue[#queue+1]=coroutine.create(fn)end,
  wait=function(dt)
   now=now+(dt or .1)
   local jobs=queue;queue={}
   for _,job in ipairs(jobs)do
    if coroutine.status(job)~="dead"then
     local ok,err=coroutine.resume(job);assert(ok,err)
     if coroutine.status(job)~="dead"then queue[#queue+1]=job end
    end
   end
  end,
 }
 warn=function()end
 local pos=setmetatable({}, {__sub=function()return {Magnitude=0}end})
 local display={Position=pos,IsA=function(_,kind)return kind=="BasePart"end}
 local char={FindFirstChild=function()return {Position=pos}end}
 local player={Character=char}
 local inventory,stats={}, {rpc=0,generic=0}
 local context={shared={modules={library="library"},utils={FischUtils="utils"}},client={legacyControllers={DataController="data"}},packages={Net="net"}}
 local net={RemoteFunction=function(_,route)
  stats.route=route
  return {InvokeServer=function(_,argument)
   stats.rpc=stats.rpc+1;stats.argument=argument
   if mode=="timeout"then while true do coroutine.yield()end end
   if mode=="error"then error("transport failed")end
   if mode=="reject"then return false,"Requirement failed"end
   return true
  end}
 end}
 require=function(name)
  if name=="library"then return {items={["Aurora Totem"]={},["Northstar Nuke"]={},["Currency Item"]={}}}end
  if name=="utils"then return {CanPurchase=function()return true,nil,{Price=10,LocalCurrency=currency}end}end
  if name=="net"then return net end
  return {InventoryReplicator={TryIndex=function()return inventory end}}
 end
 local purchase={FireServer=function(_,name,_,_,qty)stats.generic=stats.generic+1;inventory[#inventory+1]={name=name,sub={Stack=qty}}end}
 local loader=assert(load("local ReplicatedStorage,LocalPlayer,purchase,target=...;local function v25()return target end;local function v18()end;\n"..snippet.."\nreturn v87"))
 local fn=loader(context,player,purchase,not missingDisplay and display or nil)
 return fn,stats,display
end
local fn,stats,display=fixture("accept")
check(fn("Aurora Totem","Item",2),"aurora accepted")
check(stats.rpc==2 and stats.generic==0,"one RPC per special unit")
check(stats.route=="AuroraTotem/Purchase" and stats.argument==display,"aurora route and display argument")
fn,stats,display=fixture("accept")
check(fn("Northstar Nuke","Item",1),"northstar accepted")
check(stats.route=="NorthstarNuke/Purchase" and stats.argument==display,"northstar route")
fn,stats=fixture("reject")
local ok,message=fn("Aurora Totem","Item",1)
check(not ok and message:match("Requirement failed"),"server rejection reported")
check(stats.rpc==1 and stats.generic==0,"no generic fallback")
fn,stats=fixture("timeout")
check(not fn("Aurora Totem","Item",1),"RPC deadline")
check(not fn("Aurora Totem","Item",1) and stats.rpc==1,"uncertain purchase not resent")
fn,stats=fixture("error")
check(not fn("Northstar Nuke","Item",1),"transport error")
check(not fn("Northstar Nuke","Item",1) and stats.rpc==1,"error outcome not blindly retried")
fn,stats=fixture("accept",true)
check(not fn("Aurora Totem","Item",1) and stats.rpc==0,"missing display blocks request")
fn,stats=fixture("accept",false,"Pearls")
check(fn("Currency Item","Item",3),"local currency uses validated standard route")
check(stats.generic==1 and stats.rpc==0,"local currency route kept generic")
print(checks.." special-purchase assertions passed")
