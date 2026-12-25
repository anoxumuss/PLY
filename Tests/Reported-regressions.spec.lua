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
print(checks.." reported-regression assertions passed")
