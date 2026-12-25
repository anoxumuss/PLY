-- Exercises exact cleanup helper bodies without running gameplay modules.
local checks=0
local function check(ok,label)assert(ok,label);checks=checks+1 end
local function read(path)local f=assert(io.open(path));local s=f:read("*a");f:close();return s end
for _,case in ipairs({
    {"Modules/AutoBuyRod.lua","v51","v59"},
    {"Modules/AutoBuyBait.lua","v44","v56"},
    {"Modules/Shop.lua","v66","v78"},
}) do
    local src=read(case[1])
    local first=assert(src:find("local function "..case[2].."()",1,true))
    local last=assert(src:find("local function "..case[3].."(",first,true))
    local block=src:sub(first,last-1)
    local prompt={Destroy=function()error("prompt destroyed")end}
    local overlay={FindFirstChild=function(_,name)if name=="prompt" then return prompt end end}
    local gui={FindFirstChild=function(_,name)if name=="over" then return overlay end end}
    local player={FindFirstChild=function(_,name)if name=="PlayerGui" then return gui end end}
    local fn=assert(load("local LocalPlayer=...\n"..block.."\nreturn "..case[2],case[1]))(player)
    local ok,err=pcall(fn)
    check(ok,err or "confirmation preserved")
end
local charAdded={Connect=function(_,fn)return {Disconnect=function()end}end}
local descHandler,disconnected
local oxygen={Name="oxygen",Disabled=false,IsA=function(_,n)return n=="LocalScript"end}
local folder={GetChildren=function()return {oxygen}end}
local char={FindFirstChild=function(_,n)if n=="Resources" then return folder end end,
    DescendantAdded={Connect=function(_,fn)descHandler=fn;return {Disconnect=function()disconnected=true end}end}}
local player={Character=char,CharacterAdded=charAdded}
game={GetService=function()return {LocalPlayer=player}end}
_G.Config={}
local m=dofile("Modules/DisableOxygen.lua")
check(m(true)==true and oxygen.Disabled,"legacy resource enabled")
check(m(false)==true and not oxygen.Disabled and disconnected,"legacy resource restored")
oxygen.Disabled=true
check(m(true)==true,"pre-disabled legacy resource")
m(false);check(oxygen.Disabled,"prior disabled state preserved")
player.Character={FindFirstChild=function()end,DescendantAdded=char.DescendantAdded}
local ok,reason=m(true)
check(ok==false and type(reason)=="string","new controller limitation reported")
m(false)
local source=read("Modules/AutoQuestShady.lua")
local code=assert(source:match("(local function v14%(%).-)local function v17"))
local client={FindFirstChild=function(self,key)return self[key] end}
local storage={WaitForChild=function(_,key,t)assert(t and t<=3);return client end}
local get=assert(load("local ReplicatedStorage,require=...\n"..code.."return v14"))(storage,function(obj)
    if obj.fail then error("load failure") end
    return obj.id
end)
local function folder(id)
    return {FindFirstChild=client.FindFirstChild,DataController={id=id,IsA=function()return true end}}
end
check(get()==nil,"absent controller returns promptly")
client.legacyControllers=folder("primary")
client.controllers=folder("alternate")
check(get()=="primary","prefer primary")
client.legacyControllers.DataController.fail=true
check(get()=="alternate","fallback after load error")
client.controllers=nil
check(get()==nil,"failed primary with absent fallback")
print(checks.." reported-regression assertions passed")
