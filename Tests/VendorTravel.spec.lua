local n=0
local function check(ok,label)assert(ok,label);n=n+1 end
local function read(path)local f=assert(io.open(path));local s=f:read("*a");f:close();return s end
local U=dofile("Modules/Utils.lua")
local finite=dofile("Integration.lua").finite
local mt={__add=function(a,b)return Vector3.new(a.X+b.X,a.Y+b.Y,a.Z+b.Z)end}
Vector3={new=function(x,y,z)return setmetatable({X=x,Y=y,Z=z},mt)end}
Vector3.zero=Vector3.new(0,0,0)
local counts={Vendor=0,Area=0,Quest=0,other=0}
local seen={}
for name in read("Tests/Shop-locations.md"):gmatch("| ([^|\n]+) | Unverified |") do
    local p,k,label=U.ShopGuide(name)
    check(not seen[name] and label and not U.ShopAnchor(name) and
        (not p or (counts[k] and finite(p.X) and finite(p.Y) and finite(p.Z))), name)
    seen[name]=true
    counts[k or "other"]=counts[k or "other"]+1
end
check(counts.Vendor==38 and counts.Area==12 and counts.Quest==2 and counts.other==28,"all 80 entries classified")
check(U.ShopGuide("Reinforced Crab Cage")==nil,"rod never substitutes for a cage")
local p=U.ShopGuide("Rapid Rod")
check(p.X==-1515 and p.Z==765,"Roslit blacksmith")
Enum={RaycastFilterType={Exclude=1},Material={Water=2}}
RaycastParams={new=function()return {}end}
local ground={Position=Vector3.new(1,10,3),Normal={Y=1},Material=1}
local scene={StreamingEnabled=true,Raycast=function(_,a,b)if b.Y<0 then return ground end end}
check(U.ShopLanding(scene,{},p).Y==13.5,"standing height")
ground.Material=2
check(not U.ShopLanding(scene,{},p),"water refused")
ground.Material=1
ground.Normal.Y=.2
check(not U.ShopLanding(scene,{},p),"steep slope refused")
ground.Normal.Y=1
local cast=scene.Raycast
scene.Raycast=function()return ground end
check(not U.ShopLanding(scene,{},p),"low ceiling refused")
scene.Raycast=cast
local shop=read("Modules/Shop.lua")
local snippet=shop:sub(assert(shop:find("    local function destination",1,true)),assert(shop:find("    local function purchaseCategory",1,true))-1)
local logs,moves={},0
local root={CFrame={Rotation=1}}
local char={FindFirstChild=function()return root end,PivotTo=function()moves=moves+1 end}
local player={Character=char,RequestStreamAroundAsync=function()end}
local env=setmetatable({LocalPlayer=player,workspace=scene,locations=U,v25=function()end,v18=U.ShopAnchor,
    Speed_Library={SetNotification=function(_,cfg)table.insert(logs,cfg.Content)end},
    CFrame={new=function()return 1 end}},{__index=_G})
local bind=assert(load(snippet.."return travelButton","travel","t",env))()
local selected,click="Rapid Rod"
bind({AddButton=function(_,c)click=c.Callback end},"Visit",function()return selected end)
click()
check(moves==1 and logs[#logs]:find("Roslit"),"travel only")
selected="Midas Rod"
click()
check(moves==1 and logs[#logs]:find("Travelling"),"no guessed location")
selected="Rapid Rod"
player.RequestStreamAroundAsync=function()selected="Stone Rod"end
click()
check(moves==1,"cancel changed selection")
player.RequestStreamAroundAsync=function()player.Character=nil end
click()
check(moves==1,"cancel respawn")
player.Character=char
player.RequestStreamAroundAsync=function()error("failed")end
click()
check(moves==1,"stream failure")
player.RequestStreamAroundAsync=function()end
click()
check(moves==2,"travel lock released")
local market=shop:sub(assert(shop:find("    local function marketChild",1,true)),assert(shop:find("marketSection:AddToggle",1,true))-1)
local options,update
local ui={AddDropdown=function()
    return {SetValues=function(_,values)options=values end}
end,AddButton=function(_,cfg)update=cfg.Callback end}
local parent={FindFirstChild=function()return nil end}
local m=assert(load("local marketSection,LocalPlayer,ReplicatedStorage=...\n"..market.."return t3","market","t"))(ui,parent,parent)
check(options[1]:match("Open the market") and update,"market absence does not block navigation")
local list={GetChildren=function()return {}end}
parent.FindFirstChild=function(self,key)if key=="List" then return list end;return self end
m.TargetItem="Old"
update()
check(m.TargetItem==nil and options[1]=="No items found","late market refresh clears stale selection")
print(n.." vendor travel assertions passed")
