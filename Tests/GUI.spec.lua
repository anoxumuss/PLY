local Integration=dofile("Integration.lua")
local count=0
local function check(value,label) assert(value,label);count=count+1 end
local function signal()
    local s={handlers={}}
    function s:Connect(fn)
        local h={fn=fn,connected=true};self.handlers[#self.handlers+1]=h
        return {Disconnect=function()h.connected=false end}
    end
    function s:Fire(...)
        for _,h in ipairs(self.handlers) do if h.connected then h.fn(...) end end
    end
    function s:Count()
        local n=0;for _,h in ipairs(self.handlers) do if h.connected then n=n+1 end end;return n
    end
    return s
end
local function v2(x,y) return setmetatable({X=x or 0,Y=y or 0},{__sub=function(a,b)return v2(a.X-b.X,a.Y-b.Y)end})end
Vector2={new=v2}
local function udim2(xs,xo,ys,yo)return {X={Scale=xs or 0,Offset=xo or 0},Y={Scale=ys or 0,Offset=yo or 0}}end
UDim2={new=udim2,fromScale=function(x,y)return udim2(x,0,y,0)end,fromOffset=function(x,y)return udim2(0,x,0,y)end}
UDim={new=function(s,o)return {Scale=s,Offset=o}end}
local function identity(...)return {...}end
Color3={fromRGB=identity,new=identity}
ColorSequence={new=identity};ColorSequenceKeypoint={new=identity}
NumberSequence={new=identity};NumberSequenceKeypoint={new=identity}
Rect={new=identity};TweenInfo={new=identity}
Enum=setmetatable({}, {__index=function(_,k)return setmetatable({}, {__index=function(_,v)return k.."."..v end})end})
math.clamp=function(x,lo,hi)return math.max(lo,math.min(hi,x))end
table.find=function(t,v)for i,x in ipairs(t) do if x==v then return i end end end
typeof=type
local methods={}
local eventNames={"Activated","FocusLost","Focused","InputBegan","InputChanged","InputEnded","Destroying","ChildAdded","ChildRemoved","MouseButton1Click","MouseButton1Down","MouseButton1Up","MouseEnter","MouseLeave","Changed"}
local function new(kind,parent)
    local o={ClassName=kind,Name=kind,Visible=true,Text="",Size=udim2(0,100,0,40),Position=udim2(0,0,0,0),CanvasPosition=v2(0,0),
        AbsoluteSize=v2(586,364),AbsolutePosition=v2(0,0),AbsoluteContentSize=v2(0,40),TextBounds=v2(60,15),ZIndex=1,LayoutOrder=0,
        _children={},_signals={},_attributes={}}
    for _,name in ipairs(eventNames) do o[name]=signal() end
    o=setmetatable(o,{
        __index=function(t,k)
            if k=="Parent" then return rawget(t,"_parent") end
            if methods[k] then return methods[k] end
            for _,c in ipairs(t._children)do if c.Name==k then return c end end
        end,
        __newindex=function(t,k,v)
            if k~="Parent" then rawset(t,k,v);return end
            local prev=rawget(t,"_parent")
            if prev then
                for i,x in ipairs(prev._children)do if x==t then table.remove(prev._children,i);break end end
            end
            rawset(t,"_parent",v)
            if prev then prev.ChildRemoved:Fire(t)end
            if v then v._children[#v._children+1]=t;v.ChildAdded:Fire(t)end
        end,
    })
    if parent then o.Parent=parent end
    return o
end
function methods:IsA(k)
    if k=="GuiObject"then return self.ClassName=="Frame" or self.ClassName=="TextButton" or self.ClassName=="TextLabel"or self.ClassName=="TextBox"or self.ClassName=="ScrollingFrame"or self.ClassName=="ImageLabel"end
    return self.ClassName==k
end
function methods:GetChildren()local a={};for i,c in ipairs(self._children)do a[i]=c end;return a end
function methods:FindFirstChild(name,recursive)
    for _,c in ipairs(self._children)do if c.Name==name then return c end end
    if recursive then for _,c in ipairs(self._children)do local a=c:FindFirstChild(name,true);if a then return a end end end
end
function methods:FindFirstChildOfClass(k)for _,c in ipairs(self._children)do if c:IsA(k)then return c end end end
function methods:WaitForChild(n)return self:FindFirstChild(n)end
function methods:GetPropertyChangedSignal(n)if not self._signals[n]then self._signals[n]=signal()end;return self._signals[n]end
function methods:SetAttribute(k,v)self._attributes[k]=v end
function methods:GetAttribute(k)return self._attributes[k]end
function methods:JumpToIndex(n)for _,c in ipairs(self.Parent:GetChildren())do if c:IsA("GuiObject")and c.LayoutOrder==n then self.CurrentPage=c;return end end end
function methods:TweenSizeAndPosition(s,p)self.Size=s;self.Position=p end
function methods:Destroy()
    if self._destroyed then return end
    self._destroyed=true;self.Destroying:Fire()
    for _,c in ipairs(self:GetChildren())do c:Destroy()end
    self.Parent=nil
end
local player=new("Player");player.Name="TestPlayer";player.UserId=1
function methods:GetMouse()return {X=0,Y=0}end
local playerGui=new("PlayerGui",player)
local services={Players={LocalPlayer=player},UserInputService={InputBegan=signal(),InputChanged=signal(),InputEnded=signal()},
    TweenService={Create=function(_,obj,_,props)return {Completed=signal(),Play=function()for k,v in pairs(props)do obj[k]=v end end}end},
    TextService={GetTextSize=function(_,text,size,font,bounds)return v2(math.min(#tostring(text)*6,bounds.X),math.max(1,math.ceil(#tostring(text)*6/math.max(1,bounds.X)))*size)end}}
game=setmetatable({GetService=function(_,n)return assert(services[n],n)end},{__index=function(_,n)return services[n]end})
workspace={CurrentCamera={ViewportSize=v2(1200,800)}}
Instance={new=new}
local pending={}
task={spawn=function(f)pending[#pending+1]=f end,wait=function()end,delay=function(_,f)end}
spawn=task.spawn;wait=task.wait
local function flush()
    local list=pending;pending={}
    for _,f in ipairs(list)do f()end
end
warn=function(s)error(s)end
script={Parent={FindFirstChild=function(_,n)return n end}}
local Reference=dofile("ReferenceGUI.lua")
require=function(n)if n=="Integration"then return Integration elseif n=="ReferenceGUI"then return Reference end;error(n)end
local lib=dofile("UILibrary.lua")
local win=lib:CreateWindow({Visible=false})
check(lib.Name=="PLY"and win.Instance.Name=="PLYDashboard","rebrand")
check(win.Body:FindFirstChild("TitleSep",true).Visible==false,"subtitle separator hidden")
check(win.Body:FindFirstChild("TitleFooter",true).Visible==false and win.Body:FindFirstChild("TitleFooter",true).Text=="","subtitle removed")
check(win.Instance.Parent==playerGui and win.Body.Visible==false,"local hidden window")
check(not lib.Unloaded and lib.ActiveWindow==win,"active window")
check(win.Body:FindFirstChild("ThemeImage",true)==nil and win.Body:FindFirstChild("ImageWrapper",true)==nil,"decorative background art removed")
check(win.Body:FindFirstChild("Main",true).BackgroundTransparency==0.15,"reference visual")
check(playerGui:FindFirstChild("PLYToggleUIButton")~=nil,"reference reopen control")
local g=win:CreateGroup({"Test"})
local tab=g:CreateTab({"Controls"})
check(win:GetActiveTab()=="Controls","first active native tab")
local sec=tab:AddSection("Test",true,"Right")
check(sec.Instance and sec.Header and not sec.Collapsed,"section interface")
local calls={}
local function cb(v)calls[#calls+1]=v end
local toggle=sec:AddToggle({Title="Test toggle",Default=false,Callback=cb})
check(toggle.Value==false and toggle.Native.Instance:FindFirstChild("ToggleVisual",true)~=nil,"reference switch")
toggle:Set(true);flush();check(toggle.Value==true and #calls==0,"silent toggle")
toggle.Instance.Activated:Fire();flush();check(toggle.Value==false and calls[1]==false,"toggle callback")
toggle:Lock();toggle.Instance.Activated:Fire();flush();check(toggle.Value==false and toggle.Native.Value==false and #calls==1,"individual lock")
toggle:Unlock();sec:Lock();toggle.Instance.Activated:Fire();flush();check(#calls==1 and toggle.Native.Value==false,"section lock")
sec:Unlock();tab:Lock();toggle.Instance.Activated:Fire();flush();check(#calls==1 and toggle.Native.Value==false,"tab lock")
tab:Unlock()
local amount=sec:AddInput({Title="Amount",Value="1"})
check(amount.Value=="1" and amount.Instance.Text=="1","quantity default visible")
local input=sec:AddInput({Title="Input",Default=false,Callback=cb})
check(input.Value=="false"and #calls==1,"input initialization silent")
input:Set(nil);check(input.Value=="","nil input")
input.Instance.Text="changed";input.Instance.FocusLost:Fire();flush();check(input.Value=="changed"and calls[#calls]=="changed","input commit")
input:Lock();input.Instance.Text="bad";input.Instance.FocusLost:Fire();flush();check(input.Value=="changed"and input.Instance.Text=="changed","locked input")
input:Unlock()
local slider=sec:AddSlider({Title="Slider",Min=10,Max=1,Default=99,Callback=cb})
check(slider.Value==10 and #calls==2,"reversed range clamp")
slider:Set(0/0);check(slider.Value==10,"invalid input retains last value")
slider.Instance.Text="4";slider.Instance.FocusLost:Fire();flush();check(slider.Value==4 and calls[#calls]==4,"slider numeric commit")
slider:Lock();slider.Instance.Text="8";slider.Instance.FocusLost:Fire();flush();check(slider.Value==4 and slider.Instance.Text=="4","locked slider")
slider:Unlock()
local equal=sec:AddSlider({Title="Equal bounds",Min=5,Max=5,Default=7})
check(equal.Value==5,"equal slider bounds")
local rounded=sec:AddSlider({Title="Rounded",Min=0,Max=10,Default=3.6,Rounding=0})
check(rounded.Value==4,"explicit slider rounding")
local stepped=sec:AddSlider({Title="Steps",Min=0,Max=10,Increment=.25,Default=3.37})
check(stepped.Value==3.25,"explicit increment preserved")
stepped:Set(3.92)
check(stepped.Value==4,"programmatic set honors increment")
local dd=sec:AddDropdown({Title="Choice",Options={false,"B","B"},Default=false,Callback=cb})
check(dd.Value==false and #dd.Native.Options==2,"false initial selection and deduped options")
local function pick(control,value)
    local sc=control.Native.OptionsPanel:FindFirstChild("ScrollSelect")
    for _,opt in ipairs(sc:GetChildren())do
        if opt.Name=="Option"and opt:GetAttribute("RealValue")==value then opt.OptionButton.Activated:Fire();return true end
    end
end
check(pick(dd,"B"),"reference dropdown option exists")
flush();check(dd.Value=="B"and calls[#calls]=="B","choice commit")
dd:Refresh({false,"C"});check(dd.Value==nil,"stale selection dropped")
dd:Set(false);check(dd.Value==false,"false selection set")
dd:Refresh({false,"C"},false);check(dd.Value==false,"false selection refresh")
local initial={"A"}
local multi=sec:AddDropdown({Title="Multi",Options={"A","B"},Multi=true,Default=initial,Callback=cb})
initial[1]="B";check(multi.Value[1]=="A","initial selection copied")
check(pick(multi,"B"),"multi option")
flush();check(#multi.Value==2 and #calls[#calls]==2,"multi selection")
calls[#calls][1]="mutated";check(multi.Value[1]=="A","callback copy")
local para=sec:AddParagraph({Title="Title",Content=false,Description="fallback"})
check(para.Instance:FindFirstChild("ParagraphContent").Text=="false","false content preserved")
para:Set({Title="Updated",Content="Value"});check(para.Instance:FindFirstChild("ParagraphTitle").Text=="Updated"and para.Instance:FindFirstChild("ParagraphContent").Text=="Value","paragraph update")
local paragraphText=para.Instance:FindFirstChild("ParagraphContent")
local oldSectionHeight=sec.Instance.Size.Y.Offset
paragraphText.TextBounds=v2(60,75)
paragraphText:GetPropertyChangedSignal("TextBounds"):Fire()
check(paragraphText.Size.Y.Offset==75,"paragraph text area grows")
check(para.Instance.Size.Y.Offset==108 and sec.Instance.Size.Y.Offset>oldSectionHeight,"paragraph and section expand together")
paragraphText.TextBounds=v2(60,15)
paragraphText:GetPropertyChangedSignal("TextBounds"):Fire()
check(paragraphText.Size.Y.Offset==15 and para.Instance.Size.Y.Offset==48,"paragraph shrinks again")

local button=sec:AddButton({Title="Run",Callback=function()calls[#calls+1]="button"end})
button.Instance.MouseButton1Click:Fire();flush();check(calls[#calls]=="button","native action button")
button:Lock();local earlier=#calls;button.Instance.MouseButton1Click:Fire();flush();check(#calls==earlier,"button lock")
check(sec:AddSeparator({Title="Group"}).Name=="SubSection","separator alias")
local folded=tab:AddSection("Hidden",false);check(folded.Collapsed,"initial collapsed")
folded.Header.Activated:Fire();check(not folded.Collapsed,"expand native section")
folded:SetCollapsed(true);check(folded.Collapsed,"programmatic collapse")
folded:AddParagraph({Title="Unique hidden result",Content="Test"})
win.Search.Text="Unique hidden result"
win.Search:GetPropertyChangedSignal("Text"):Fire()
local hiddenResults=win.Body:FindFirstChild("SearchDropdown",true)
local hiddenResult
for _,v in ipairs(hiddenResults:GetChildren()) do if v:IsA("TextButton") then hiddenResult=v;break end end
check(hiddenResult~=nil,"collapsed section appears in search")
hiddenResult.MouseButton1Click:Fire()
check(not folded.Collapsed,"search expansion updates facade state")

local other=g:CreateTab({"Other"});local othersec=other:AddSection("Another",true)
local duplicate=othersec:AddToggle({Title="Test toggle",Default=true})
check(duplicate.Value==true and toggle.Value==false,"same-title controls independent")
win:SetVisible(true);check(win.Body.Visible,"show window")
win:Toggle();check(not win.Body.Visible,"toggle window")
win:SetFilter("test");check(win.Search.Text=="test","search text set")
local uis=services.UserInputService
check(uis.InputChanged:Count()>0 and uis.InputEnded:Count()>0,"reference listeners active")
win.Search.Text="Test toggle"
win.Search:GetPropertyChangedSignal("Text"):Fire()
local results=win.Body:FindFirstChild("SearchDropdown",true)
check(results and #results:GetChildren()>2,"native global control search")
local chosen
for _,v in ipairs(results:GetChildren()) do if v:IsA("TextButton") then chosen=v;break end end
check(chosen~=nil,"search result click target")
chosen.MouseButton1Click:Fire()
check(win.Search.Text==""and win:GetActiveTab()~=nil,"search result navigates and clears")
slider.Native.TrackVisual.AbsoluteSize=v2(100,3)
slider.Native.TrackVisual.AbsolutePosition=v2(10,0)
local n=#calls
local mouse={UserInputType=Enum.UserInputType.MouseButton1,Position=v2(10,0)}
slider.Track.InputBegan:Fire(mouse)
check(slider.Native.Value==1 and #calls==n,"slider drag begins silently")
uis.InputChanged:Fire({UserInputType=Enum.UserInputType.MouseMovement,Position=v2(60,0)})
check(slider.Native.Value==5.5 and #calls==n,"slider preview updates")
uis.InputEnded:Fire(mouse);flush()
check(slider.Value==5.5 and #calls==n+1 and calls[#calls]==5.5,"single callback on release")
slider:Lock();slider.Track.InputBegan:Fire(mouse);uis.InputEnded:Fire(mouse);flush()
check(slider.Value==5.5 and slider.Native.Value==5.5 and #calls==n+1,"locked track ignores drag")
slider:Unlock()
do
local footer=win.Body:FindFirstChild("PlayerFooter",true)
local user=footer:FindFirstChild("PlayerName")
check(footer.ClipsDescendants and user.TextTruncate==Enum.TextTruncate.AtEnd,"footer clips overflow")
check(user.Text=="Welcome,\nTes***" and user.TextWrapped,"masked name on separate line")
local room=120+footer.Size.X.Offset+user.Size.X.Offset
check(footer.Position.X.Offset+user.Position.X.Offset+room<120,"footer ends before sidebar edge")
local messages={}
local nativeNotify=lib.SetNotification
lib.SetNotification=function(_,notice)messages[#messages+1]=notice.Content end
local invoked={}
local function record(name)
    return function(v)invoked[name]=(invoked[name] or 0)+1 end
end
local function toggleTest(name,needs,cb,group)
    return sec:AddToggle({Title=name,Resources=needs,SwitchGroup=group,Default=false,Callback=cb or record(name)})
end
local function clickToggle(item)
    item.Instance.Activated:Fire()
    flush()
end
local freeze=toggleTest("Freeze Character",{movement=true})
local zone=toggleTest("Auto Zone Event",{movement=true})
clickToggle(freeze)
clickToggle(zone)
check(freeze.Value and not zone.Value and not invoked["Auto Zone Event"],"first active movement has priority")
check(messages[#messages]=="Auto Zone Event stayed off because Freeze Character is active.","conflict names both")
check(win.ShopConflict()=="Freeze Character","background shop sees conflicting movement")
local rod=toggleTest("Rod",{tool="rod"})
local crate=toggleTest("Crate",{tool="rod"})
clickToggle(rod);clickToggle(crate)
check(rod.Value and crate.Value and not win.BaitConflict(),"compatible equipment remains on")
local held=toggleTest("Held item",{tool=true})
clickToggle(held)
check(not held.Value and not invoked["Held item"],"incompatible held tool blocked")
clickToggle(rod);clickToggle(crate);clickToggle(held)
check(held.Value and win.BaitConflict()=="Held item","opener respects existing item owner")
win.ShopBusy=function()return true end
clickToggle(freeze)
check(not freeze.Value and invoked["Freeze Character"]==2,"stop works during transaction")
clickToggle(zone)
check(not zone.Value and messages[#messages]:find("shop transaction"),"active checkout protected")
win.ShopBusy=nil
clickToggle(zone)
check(zone.Value and invoked["Auto Zone Event"]==1,"released lock can be claimed")
clickToggle(zone)
local one,two
one=toggleTest("Regular",nil,function(v)if v then two:Set(false) end end,"zones")
two=toggleTest("All",nil,function(v)if v then one:Set(false) end end,"zones")
clickToggle(one);clickToggle(two)
check(not one.Value and two.Value and messages[#messages]=="Regular turned off because All is on.","automatic switch explained")
local start=sec:AddButton({Title="Start",Resources={profiles=true},Callback=record("Start")})
local conflict=sec:AddButton({Title="Delete",Resources={profiles=true},Callback=record("Delete")})
start.Instance.MouseButton1Click:Fire()
start.Instance.MouseButton1Click:Fire()
conflict.Instance.MouseButton1Click:Fire()
flush()
check(invoked.Start==1 and not invoked.Delete,"overlapping profile writes not queued")
conflict.Instance.MouseButton1Click:Fire();flush()
check(invoked.Delete==1,"completed action unlocked")
local quick=toggleTest("Rapid",{})
quick.Instance.Activated:Fire();quick.Instance.Activated:Fire();flush()
check(not quick.Value and invoked.Rapid==1,"obsolete start discarded")
local stopped=toggleTest("Locked",{})
stopped.Instance.Activated:Fire();stopped:Lock();flush()
check(not stopped.Value and not invoked.Locked,"late control lock rolls back")
local savedConfig=_G.Config
_G.Config={Buying=true}
local buyer=sec:AddToggle({Title="Buy selected",StateKey="Buying",Resources={checkout=true},Callback=record("Buying")})
clickToggle(buyer)
_G.Config.Buying=false
win.SyncActivity()
check(not buyer.Value and messages[#messages]:find("Buy selected turned off",1,true),"stopped task clears control and explains")
local length=#messages
win.SyncActivity()
check(#messages==length,"stopped task only reports once")
_G.Config=savedConfig
win.BackgroundOwner=function() return "Auto Fish Storage" end
clickToggle(zone)
check(not zone.Value and messages[#messages]:find("Auto Fish Storage",1,true),"active storage blocks movement")
win.BackgroundOwner=nil
local noticeText="Auto Appraise All Selected Fisch stayed off because Auto Sell On Held is active."
lib.SetNotification=nativeNotify
local previousWait=task.wait
task.wait=coroutine.yield
lib:SetNotification({Title="PLY",Description="Activity",Content=noticeText})
local noticeJob=coroutine.create(table.remove(pending))
check(coroutine.resume(noticeJob),"notice renders")
local layout=playerGui:FindFirstChild("NotifyLayout",true)
local frame=layout:FindFirstChild("NotifyFrame")
local body=frame:FindFirstChild("ContentFrame",true)
check(not frame:FindFirstChild("IconBox",true) and not frame:FindFirstChild("ImageLabel",true),"notification has no artwork")
check(body.Position.X.Offset==12 and frame.Size.Y.Offset>=70,"long conflict text fits")
check(layout:FindFirstChildOfClass("UIListLayout").VerticalAlignment==Enum.VerticalAlignment.Bottom,"mixed-height stack")
check(coroutine.resume(noticeJob) and coroutine.resume(noticeJob),"notice closes")
task.wait=previousWait
end
local before=#calls
toggle.Instance.Activated:Fire()
local another=lib:CreateWindow({})
flush();check(#calls==before and win.Instance.Parent==nil,"queued callbacks cancelled on replacement")
check(playerGui:FindFirstChild("PLYDashboard")==another.Instance,"new window installed")
another.Instance:Destroy();check(lib.Unloaded and lib.ActiveWindow==nil,"external destruction")
check(uis.InputChanged:Count()==0 and uis.InputEnded:Count()==0 and uis.InputBegan:Count()==0,"service handlers disconnected")
check(playerGui:FindFirstChild("PLYToggleUIButton")==nil,"auxiliary GUI cleaned")
check(lib:SetNotification(nil)==false,"invalid notice rejected")
check(lib:SetNotification({Title="PLY",Content="Test notice",Delay=2}),"native notice accepted")
flush()
check(playerGui:FindFirstChild("PLYNotifyGui")~=nil,"native notification GUI created")
local last=lib:CreateWindow({})
lib:Unload()
check(lib.Unloaded and last.Instance.Parent==nil and uis.InputChanged:Count()==0,"library unload cleans local UI")
print(count.." offline reference GUI assertions passed")
