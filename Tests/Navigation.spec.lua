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
check(#tabs.Travel==3 and tabs.Travel[3][1]=="NPC locations","only permanent travel groups")
local npc=read("Modules/TeleportNPC.lua")
check(npc:find("TeleportToCoords",1,true) and npc:find("GetTpSpotList",1,true),"permanent travel exports kept")
local shop=read("Modules/Shop.lua")
local utils=dofile("Modules/Utils.lua")
Vector3={new=function(x,y,z)return {X=x,Y=y,Z=z} end}
local list={}
local folder={GetDescendants=function()return list end}
local world={FindFirstChild=function()return folder end}
local pos=setmetatable({}, {__sub=function(_,p)return {Magnitude=p}end})
local player={Character={FindFirstChild=function()return {Position=pos}end}}
local function find(name)return utils.ShopDisplay(world,player,name)end
local name="Reinforced Crab Cage"
local function add(label,distance,enabled)
    local part={IsA=function(_,kind)return kind=="BasePart" end,Name=label,Position=distance,Parent=folder,IsDescendantOf=function(_,other)return other==folder end}
    local prompt={Name="PromptTemplate",Parent=part,Enabled=enabled,ObjectText=label,IsA=function()return true end,FindFirstAncestorWhichIsA=function()return part end}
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
local fallback=utils.ShopAnchor
check(fallback(name)==nil and fallback("Crab Cage").X==475.41,"reinforced cannot fall back to regular cage")
check(fallback("Quality Bait Crate")==nil and fallback("Bait Crate").Z==281.57,"no approximate crate")
player.Character={FindFirstChild=function()return {Position=pos} end}
local host=add("Bait Crate",2,true)
list[#list].Parent={IsA=function(_,kind)return kind=="Model" end,PrimaryPart=host}
check(find("Bait Crate")==host and find("Crate")==nil,"model-hosted prompt and whole names")
local berry=add("Fruit (Blue) +",5,true)
check(find("fruit (blue) +")==berry,"literal punctuation")
check(find("")==nil and find(nil)==nil,"missing selection safe")
local handle=add("Fishing Rod",3,true)
list[#list].Parent={IsA=function(_,kind)return kind=="Attachment" end,Parent=handle}
check(find("Fishing Rod")==handle,"attachment prompt")
add("Lighthouse Sky Crystal",2,true)
list[#list].Name="ProximityPrompt"
list[#list].Parent.Parent={Parent=folder}
check(find("Lighthouse Sky Crystal")==nil,"unrelated collectible ignored")
check(find("???")==nil,"placeholder ignored")
print(count.." navigation assertions passed")
