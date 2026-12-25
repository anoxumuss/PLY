local count=0
local function check(ok,label)assert(ok,label);count=count+1 end
local f=assert(io.open("Modules/Shop.lua"));local source=f:read("*a");f:close()
local first=assert(source:find("    local function purchaseCategory",1,true))
local last=assert(source:find("\n\tp2:AddParagraph({",first,true))
local now=0;os.clock=function()return now end
task={wait=function(t)now=now+(t or .01)end}
warn=function()end
local inventory={}
local calls,allow,confirm=0,true,true
local observedCategory
local context={shared={modules={library="library"},utils={FischUtils="utils"}},client={legacyControllers={DataController="data"}}}
require=function(name)
 if name=="library"then return {items={["Reinforced Crab Cage"]={},["Crab Cage"]={}},utilities={GPS={}},fish={["Bait Crate"]={}},bait={Worm={}},rods={["Test Rod"]={}},spears={Spear={}},lanterns={Lantern={}}}end
 if name=="utils"then return {CanPurchase=function(_,kind,item)observedCategory=kind;return allow,"Requirements not met",{Price=1000}end}end
 return {InventoryReplicator={TryIndex=function()return inventory end}}
end
local pos=setmetatable({}, {__sub=function()return {Magnitude=0}end})
local char={FindFirstChild=function()return {Position=pos}end}
local player={Character=char}
local purchase={FireServer=function(_,name,kind,unused,qty)
 check(kind=="Item" and unused==nil and qty>=1 and qty<=50 and qty%1==0,"purchase argument shape")
 calls=calls+1
 if confirm then inventory[#inventory+1]={name=name,sub={Stack=qty}}end
end}
local fn=assert(load("local ReplicatedStorage,LocalPlayer,purchase=...;local function v25()return LocalPlayer.display end;local function v18()end;\n"..source:sub(first,last-1).."\nreturn v87"))(context,player,purchase)
check(not fn("Reinforced Crab Cage","Item",1) and calls==0,"missing vendor sends nothing")
player.display={IsA=function()return true end,Position=pos}
check(fn("Reinforced Crab Cage","Item",1),"reinforced purchase confirmed")
check(calls==1,"one request")
check(fn("Crab Cage","Item",51),"multi-batch purchase")
check(calls==3,"50 plus 1 batches")
local prior=calls
for _,bad in ipairs({0,-1,1.2,1001,math.huge,0/0,"bad"})do
 check(not fn("Crab Cage","Item",bad),"invalid quantity rejected")
end
check(calls==prior,"invalid quantities send nothing")
allow=false;check(not fn("Reinforced Crab Cage","Item",1) and calls==prior,"requirements checked")
allow=true;confirm=false
check(not fn("Reinforced Crab Cage","Item",1),"unconfirmed rejected")
check(calls==prior+1,"no blind retry")
confirm=true;check(fn("Reinforced Crab Cage","Item",1),"busy lock released after failure")
allow=false
for _,case in ipairs({{"GPS","Utility"},{"Bait Crate","Fish"},{"Worm","Bait"},{"Test Rod","Rod"},{"Spear","Spear"},{"Lantern","Lantern"}})do
 fn(case[1],"Item",1)
 check(observedCategory==case[2],"actual catalogue type selected")
end
print(count.." verified-purchase assertions passed")
