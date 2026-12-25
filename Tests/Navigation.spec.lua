local count=0
local function check(value,label)assert(value,label);count=count+1 end
local function read(path)local f=assert(io.open(path));local s=f:read("*a");f:close();return s end
local main=read("Main.client.lua")
local config=read("Modules/Config.lua")
local fishing=read("Modules/MiscFishing.lua")
for _,name in ipairs({"DeleteFishModel","DeleteAllMap","DeleteAllCharacters","DeletePlayer","DeleteMap"}) do
    check(not (main..fishing..config):find(name,1,true),"removed control "..name)
end
local env=setmetatable({},{__index=_G})
env.getgenv=function()return env end
env.game={PlaceVersion=123,GetService=function()return {GetPlayers=function()return {}end}end}
local tabs={}
env.Window={CreateGroup=function()
    return {CreateTab=function(_,args)
        local entries={}
        tabs[args[1]]=entries
        return {AddSection=function(_,name,open)
            entries[#entries+1]={name,open}
            return {AddParagraph=function()end}
        end}
    end}
end}
local first=assert(main:find("    local GrpMain",1,true))
local last=assert(main:find("    local streakStatsParagraph",first,true))
assert(load(main:sub(first,last-1),"nav","t",env))()
env.regUIElement({},"sample",function()end)
check(#env.__uiRefs==1,"profile registry initialized")
check(tabs.Shop[1][1]=="Items and special cages" and tabs.Shop[1][2],"item picker first")
check(tabs.Shop[2][1]=="Regular crab cages" and tabs.Shop[5][1]=="Black market","separate shop categories")
check(tabs.Player[1][1]=="Movement" and tabs.Player[3][1]=="Graphics and performance","player order")
check(tabs.Home[2][1]=="Public servers","server browser next to overview")
local shop=read("Modules/Shop.lua")
local start=assert(shop:find("local function v25(",1,true))
local finish=assert(shop:find("if interactables then",start,true))
local list={}
local folder={GetDescendants=function()return list end}
local world={FindFirstChild=function()return folder end}
local pos=setmetatable({}, {__sub=function(_,p)return {Magnitude=p}end})
local player={Character={FindFirstChild=function()return {Position=pos}end}}
local find=assert(load("local workspace,LocalPlayer=...\n"..shop:sub(start,finish-1).." end return v25"))({FindFirstChild=function()return world end},player)
local name="Reinforced Crab Cage"
local function add(label,distance,enabled)
    local part={Name=label,Position=distance,Parent=folder,IsDescendantOf=function(_,other)return other==folder end}
    local prompt={Parent=part,Enabled=enabled,ObjectText=label,IsA=function()return true end,FindFirstAncestorWhichIsA=function()return part end}
    list[#list+1]=prompt
    return part
end
add("Crab Cage",1,true)
add(name,2,false)
add("Old "..name,3,true)
check(find(name)==nil,"ignore ordinary, disabled and partial matches")
add(name,20,true)
local close=add(name,8,true)
check(find(name)==close,"nearest exact display")
player.Character=nil
check(find(name)==nil,"respawn safe")
check(not shop:find('["Reinforced Crab Cage"] = Vector3.new',1,true),"stale reinforced coordinates removed")
local lookup=assert(shop:match("(local function v18%(p6%).-)local function v22"))
local fallback=assert(load("local t1=...\n"..lookup.."return v18"))({["Crab Cage"]="ordinary"})
check(fallback(name)==nil and fallback("Crab Cage")=="ordinary","reinforced cannot fall back to regular cage")
print(count.." navigation assertions passed")
