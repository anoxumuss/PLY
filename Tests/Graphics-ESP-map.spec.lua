local count=0
local function check(ok,label)assert(ok,label);count=count+1 end
local function read(path)local f=assert(io.open(path));local s=f:read("*a");f:close();return s end
local esp=read("Modules/ESP.lua")
local n=0
for call in esp:gmatch("=[ \t]*(forIter%d*%([^\n]+%))")do
    local name=assert(call:match("^(forIter%d*)"))
    local src="local "..name.."=function()return 1,'object' end; local key,value="..call.."; return key,value"
    local key,value=assert(load(src))()
    check(key==1 and value=="object","ESP iterator retains object")
    n=n+1
end
check(n==13,"all ESP iterators checked")
local function signal()
 return {Connect=function()return {Disconnect=function()end}end}
end
local function object(class,props)
 props.IsA=function(_,kind)return class==kind or (class=="BloomEffect" and kind=="PostEffect")end
 return props
end
local part=object("BasePart",{Material="Glass",Reflectance=.4,CastShadow=false})
local decal=object("Decal",{Transparency=.3})
local emitter=object("ParticleEmitter",{Enabled=true})
local disabled=object("BloomEffect",{Enabled=false})
local terrain={WaterWaveSize=.2,WaterWaveSpeed=4,WaterReflectance=.8,WaterTransparency=.6}
workspace={DescendantAdded=signal(),FindFirstChildOfClass=function()return terrain end,GetDescendants=function()return {part,decal,emitter}end}
local light={GlobalShadows=false,DescendantAdded=signal(),GetDescendants=function()return {disabled}end}
Enum={Material={Plastic="Plastic"},SavedQualityLevel={Level01=1},QualityLevel={Level01=1}}
local user={SavedQualityLevel=7};local render={QualityLevel=8}
UserSettings=function()return {GetService=function()return user end}end
settings=function()return {Rendering=render}end
local text=read("Modules/MiscFeatures.lua")
local a=assert(text:find("local connection4",1,true))
local b=assert(text:find("local ScreenGui",a,true))
local funcs=assert(load("local Lighting=...\n"..text:sub(a,b-1).."\nreturn {boost=v41,low=setLowGraphics}"))(light)
funcs.boost(true)
check(part.Material=="Plastic" and decal.Transparency==1 and not emitter.Enabled,"boost applied")
check(user.SavedQualityLevel==1 and render.QualityLevel==1,"quality lowered")
funcs.boost(true);funcs.boost(false)
check(part.Material=="Glass" and part.Reflectance==.4 and part.CastShadow==false,"part properties restored exactly")
check(decal.Transparency==.3 and emitter.Enabled==true and disabled.Enabled==false,"effects restored exactly")
check(terrain.WaterTransparency==.6 and terrain.WaterWaveSize==.2 and not light.GlobalShadows,"terrain and shadows restored")
check(user.SavedQualityLevel==7 and render.QualityLevel==8,"prior quality restored")
funcs.low(true);funcs.boost(true);funcs.low(false)
check(user.SavedQualityLevel==1,"overlapping boost keeps low quality")
funcs.boost(false)
check(user.SavedQualityLevel==7 and render.QualityLevel==8,"last override restores quality")
local autos=read("Modules/Autos.lua")
a=assert(autos:find("    local repairBusy=false",1,true));b=assert(autos:find('p4:AddButton({\n\t\tTitle = "Collect Treasure"',a,true))
local callbacks={}
local tool={Name="Treasure Map",IsA=function(_,name)return name=="Tool"end}
local character={FindFirstChild=function(_,name)if name=="Treasure Map"then return tool end end}
local humanoid={}
character.FindFirstChildOfClass=function()return humanoid end
tool.Parent=character
local invokes=0
local remote={IsA=function(_,name)return name=="RemoteFunction"end,InvokeServer=function()invokes=invokes+1;return true end}
local treasure={FindFirstChild=function()return remote end}
local jack={FindFirstChild=function()return treasure end}
local npcs={FindFirstChild=function()return jack end}
local world={FindFirstChild=function()return npcs end}
workspace.FindFirstChild=function()return world end
local player={Character=character,FindFirstChild=function()end}
local delayed={};task={delay=function(_,fn)delayed[#delayed+1]=fn end,wait=function()end}
warn=function()end
local p4={AddButton=function(_,cfg)callbacks.repair=cfg.Callback end}
assert(load("local LocalPlayer,p4=...\n"..autos:sub(a,b-1)))(player,p4)
callbacks.repair()
check(invokes==1,"equipped map repaired")
world.FindFirstChild=function()end
callbacks.repair()
check(invokes==1,"missing NPC safely handled")
print(count.." graphics, ESP and map assertions passed")
