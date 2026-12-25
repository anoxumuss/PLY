-- Offline cleanup tests. No remote or live player is used.
local count=0
local function check(value,msg)assert(value,msg);count=count+1 end
local function fragment(path,a,b)
    local f=assert(io.open(path));local s=f:read("*a");f:close()
    local i=assert(s:find(a,1,true))
    return s:sub(i,assert(s:find(b,i,true))-1)
end
local bait=fragment("Modules/AutoBuyBait.lua","local function v56(","local function v75(")
bait=bait:gsub("n2 %+= ","n2 = n2 + "):gsub("v72 %-= ","v72 = v72 - ")
local rod=fragment("Modules/AutoBuyRod.lua","local tripActive","local rodWorkerRunning")
for _,initial in ipairs({false,true}) do
    local point=setmetatable({Magnitude=25},{__sub=function(a)return a end,__add=function(a)return a end})
    local root={Position=point,Anchored=initial,CFrame="original"}
    local moved
    local char={FindFirstChild=function()return root end,PivotTo=function(_,cf)moved=cf end}
    local player={Character=char}
    local env=setmetatable({LocalPlayer=player,Vector3={new=function()return point end},CFrame={new=function()return "away" end},
        v18=function()return {Position=point,IsA=function()return true end},true end,
        v41=function(_,cf)moved=cf end,v44=function()error("interrupted")end,warn=function()end,
        rodTrip=function(_,trip)
            trip.character,trip.root,trip.origin,trip.anchored=char,root,"original",root.Anchored
            root.Anchored=true;moved="away";error("interrupted")
        end},{__index=_G})
    local run=assert(load(bait.."return v56","bait","t",env))()
    check(not run("Bait Crate",1) and moved=="original" and root.Anchored==initial,"bait exception restores state")
    moved=nil;env.v44=function()end
    env.ReplicatedStorage={FindFirstChild=function()return nil end}
    check(not run("Bait Crate",1) and moved=="original" and root.Anchored==initial,"missing service restores state")
    moved=nil
    local trip=assert(load(rod.."return v70","rod","t",env))()
    check(not trip("Test") and moved=="original" and root.Anchored==initial,"rod interruption restores state")
    moved=nil
    check(not trip("Test") and moved=="original","rod lock released")
end
print(count.." shop cleanup assertions passed")
