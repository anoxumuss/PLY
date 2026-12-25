-- Pure Lua regression tests. No gameplay or exported scripts are executed.
local U=dofile("Modules/Utils.lua")
local count=0
local function check(ok,name) assert(ok,name);count=count+1 end
local child={n=2}
local src={one=child,two=child};src.self=src;child.parent=src;src[child]="key"
local copy=U.DeepCopy(src)
check(copy~=src and copy.one~=child and copy.one.n==2,"nested copy")
check(copy.one==copy.two and copy.self==copy and copy.one.parent==copy,"cycles and aliasing")
check(copy[copy.one]=="key","copied table key")
local protected=setmetatable({x=1},{__metatable="protected"})
local plain=U.DeepCopy(protected)
check(plain.x==1 and getmetatable(plain)==nil,"protected metatable safe")
local source=setmetatable({x=1},{__index=function()error("unexpected metatable execution")end})
check(U.DeepCopy(source).x==1,"data copy does not call metamethod")
check(U.DeepCopy(false)==false and U.DeepCopy(nil)==nil and U.DeepCopy(7)==7,"scalars")
local deep={};local p=deep
for i=1,5000 do p.next={};p=p.next end
check(type(U.DeepCopy(deep).next)=="table","deep table does not overflow recursion")
for _,v in ipairs({math.huge,-math.huge,0/0,-1,0,"invalid",false,{}}) do
 check(U.FormatSeconds(v)=="Expired","invalid duration")
end
check(U.FormatSeconds(nil)=="Expired","nil duration")
check(U.FormatSeconds(3600)=="1 hour 0 minutes","hour")
check(U.FormatSeconds("90")=="1 minute","numeric string")
check(U.FormatSeconds(86400)=="1 day 0 hours 0 minutes","day")
check(U.FormatSeconds(31536000)=="1 year","year")
check(U.FormatSeconds(1)=="1 second","one second")
check(U.FormatSeconds(59)=="59 seconds","sub-minute duration")
check(U.FormatSeconds(120)=="2 minutes","plural minutes")
check(U.FormatSeconds(2592000)=="1 month 0 days","month")
print(tostring(count).." pure utility assertions passed")
