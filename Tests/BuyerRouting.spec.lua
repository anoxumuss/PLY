local count=0
local function check(ok,label)assert(ok,label);count=count+1 end
local function read(path)local f=assert(io.open(path));local s=f:read("*a");f:close();return s end
local function fragment(text,a,b)local i=assert(text:find(a,1,true));return text:sub(i,assert(text:find(b,i,true))-1)end
local rods=read("Modules/AutoBuyRod.lua")
local calls={}
local env=setmetatable({t1={},t2={},t3={},v59=function()end,task={spawn=function()end}},{__index=_G})
local api=assert(load(rods:sub((assert(rods:find("local configuredBuyer",1,true)))),"rod","t",env))()
api.SetBuyer(function(name,qty)calls[#calls+1]={name,qty};return true end)
check(api.BuyRod("Kings Rod") and api.BuyRodTP("Steady Rod"),"both rod paths delegated")
check(#calls==2 and calls[1][2]==1 and calls[2][1]=="Steady Rod","rod arguments preserved")
local bait=read("Modules/AutoBuyBait.lua")
local source=fragment(bait,"local configuredBuyer","local function v78")
local buyer,setter=assert(load(source.."return purchaseBait,function(fn)configuredBuyer=fn end"))()
check(buyer("Worm",2)==nil,"startup waits for shop")
setter(function(name,qty)check(name=="Worm" and qty==25,"bait quantity preserved");return true end)
check(buyer("Worm",25),"bait delegated")
local ownership=fragment(rods,"local function v22(","local function v38")
local named={Name="Super Rod",IsA=function()return true end}
local char={GetChildren=function()return {named}end}
local player={Character=char,FindFirstChild=function()end}
local inventory={{name="Rod",sub={}}}
local owns=assert(load("local LocalPlayer,ReplicatedStorage,require=...\n"..ownership.."return v22"))(
 player,{client={legacyControllers={DataController=true}}},function()return {InventoryReplicator={TryIndex=function()return inventory end}}end)
check(owns("Rod"),"replicated ownership used")
inventory={}
check(not owns("Rod") and owns("Super Rod"),"substring ownership rejected")
local shop=read("Modules/Shop.lua")
local tasks={}
local workerSource=fragment(shop,"    local shopWorkers={}","    -- NPC checkouts")
local start=assert(load(workerSource.."return worker","worker","t",setmetatable({
 task={spawn=function(fn)tasks[#tasks+1]=fn end},warn=function()end},{__index=_G})))()
local runs=0
start("market",true,function()runs=runs+1;error("failed")end)
start("market",true,function()runs=runs+100 end)
check(#tasks==1,"duplicate special worker blocked")
tasks[1]()
start("market",true,function()runs=runs+1 end)
check(#tasks==2 and runs==1,"worker released after error")
tasks[2]()
check(runs==2,"worker can restart")
-- Same captured transaction is installed into each gameplay module.
local installed={}
local install=shop:sub(assert(shop:find("    local function installBuyer",1,true)),assert(shop:find('\nend\n\nreturn v13',1,true))-1)
local checkout=function()end
assert(load("local v3,buyTrip=...\n"..install))(function(name)return {SetBuyer=function(fn)installed[name]=fn end}end,checkout)
check(installed.AutoBuyRod==checkout and installed.AutoBuyBait==checkout,"single shared checkout installed")
-- Exercise the relic amount dropdown callback rather than repeating its arithmetic.
local first=assert(shop:find('\tp5:AddDropdown({\n\t\tTitle = "Relic Buy Amount"',1,true))
local last=assert(shop:find('\tp5:AddToggle({',first,true))
local selectAmount
local get=assert(load("local t7={'1','2','5','10','25','50'};local n10=1; local p5=...\n"..shop:sub(first,last-1).."return function()return n10 end"))({AddDropdown=function(_,cfg)selectAmount=cfg.Callback end})
selectAmount("10")
check(get()==10,"ten relics sends ten")
selectAmount("50")
check(get()==50,"fifty relics sends fifty")
print(count.." buyer routing assertions passed")
