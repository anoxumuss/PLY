-- PLY compatibility facade for the user-supplied ReferenceGUI module.
-- Only local GUI instances are involved. Programmatic updates are silent.
local Integration=require(script.Parent:FindFirstChild("Integration"))
local Original=require(script.Parent:FindFirstChild("ReferenceGUI"))
local Library={Name="PLY",Unloaded=true}
local function opts(x)
    if type(x)~="table" then return {Title=Integration.displayText(x)} end
    local out={}
    for k,v in pairs(x) do out[k]=v end
    out.Title=Integration.displayText(x.Title)
    local content=x.Content
    if content==nil then content=x.Description end
    out.Content=Integration.displayText(content)
    return out
end
local function clone(v)
    return type(v)=="table" and Integration.copyJSON(v) or v
end
local function alive(w)
    return w.Instance and w.Instance.Parent~=nil
end
local function emit(w,callback,value,check)
    if type(callback)~="function" or not alive(w) then return end
    local safe=clone(value)
    task.spawn(function()
        if not alive(w) or (check and not check()) then return end
        local ok,err=pcall(callback,safe)
        if not ok then warn("[PLY GUI] callback failed: "..tostring(err)) end
    end)
end
local function numeric(v,fallback)
    local n=tonumber(v)
    return Integration.finite(n) and n or fallback
end
function Library:CreateWindow(cfg)
    cfg=type(cfg)=="table" and cfg or {}
    if self.ActiveWindow then self.ActiveWindow:Destroy() end
    local original=Original:Window({
        Title=cfg.Title or "PLY", Footer="",
        Color=Color3.fromRGB(189,162,241), ["Tab Width"]=120,
        Image="6340513838",Icon="rbxassetid://6340513838",Version=3,
    })
    local w={Instance=original.Instance,Body=original.Body,Header=original.Header,Search=original.Search}
    local function clear()
        if Library.ActiveWindow==w then Library.ActiveWindow=nil;Library.Unloaded=true end
    end
    if w.Instance.Destroying then w.Instance.Destroying:Connect(clear) end
    function w:Destroy() clear();original:Destroy() end
    w.Unload=w.Destroy
    function w:SetVisible(v) original:SetVisible(v) end
    function w:Toggle() original:Toggle() end
    function w:SetFilter(v) original:SetFilter(v) end
    function w:GetActiveTab() return original:GetActiveTab() end
    function w:CreateGroup(_)
        local g={}
        function g:CreateTab(tabCfg)
            local name=type(tabCfg)=="table" and tabCfg[1] or tabCfg
            local nativeTab=original:AddTab({Name=Integration.displayText(name)})
            local tab={Instance=nativeTab.Instance,ScrolLayers=nativeTab.Instance,Locked=false}
            function tab:Lock() self.Locked=true end
            function tab:Unlock() self.Locked=false end
            function tab:AddSection(title,open,side,locked)
                -- Reference UI uses a single scrolling column; side is accepted for
                -- existing callers, intentionally not used to redraw its original layout.
                title=type(title)=="table" and title.Title or title
                local native=nativeTab:AddSection(Integration.displayText(title),open~=false)
                local section=setmetatable({Instance=native.Instance,Header=native.Header,Locked=locked==true},{
                    __index=function(_,key)
                        if key=="Collapsed" then return native:IsCollapsed() end
                    end,
                })
                function section:Lock() self.Locked=true end
                function section:Unlock() self.Locked=false end
                function section:SetCollapsed(v) native:SetCollapsed(v==true) end
                function section:Toggle() self:SetCollapsed(not native:IsCollapsed()) end
                local function permitted(control)
                    return alive(w) and not (tab.Locked or section.Locked or control.Locked)
                end
                local function make(kind,config,normalize)
                    local callback=config.Callback
                    local control={Locked=false,Value=nil}
                    local raw
                    config.CanInteract=function()return permitted(control)end
                    local function display(value)
                        if kind=="Toggle" then raw:Set(value,true,true)
                        elseif kind~="Button" then raw:Set(value,true)
                        elseif raw.Set then raw:Set(value) end
                    end
                    config.Callback=function(value)
                        if not raw then return end
                        if not permitted(control) then
                            if kind~="Button" then display(control.Value) end
                            return
                        end
                        if kind~="Button" then
                            control.Value=clone(normalize(value))
                        end
                        local out=kind=="Button" and nil or control.Value
                        emit(w,callback,out,function()return permitted(control)end)
                    end
                    raw=native["Add"..kind](native,config)
                    assert(type(raw)=="table","Original GUI did not return "..kind)
                    control.Native=raw
                    control.Instance=raw.Button or raw.Input or raw.Instance
                    control.Track=raw.Track
                    function control:Set(value)
                        if kind=="Button" then display(value);return end
                        local result=normalize(value,self.Value)
                        self.Value=clone(result)
                        display(result)
                        self.Value=clone(raw.Value)
                    end
                    control.SetValue=control.Set
                    function control:GetValue()return clone(self.Value)end
                    function control:Lock()
                        self.Locked=true
                        if raw.Input then raw.Input.TextEditable=false end
                        if raw.Button then raw.Button.AutoButtonColor=false end
                    end
                    function control:Unlock()
                        self.Locked=false
                        if raw.Input then raw.Input.TextEditable=true end
                        if raw.Button then raw.Button.AutoButtonColor=true end
                    end
                    if kind~="Button" then control:Set(config.Default) end
                    return control
                end
                function section:AddToggle(config)
                    config=opts(config);config.Default=config.Default==true
                    -- Existing project uses toggle callbacks only, not the reference's
                    -- separate keybind/color persistence. Avoid importing parallel config.
                    config.Keybind=false;config.Colorpicker=false
                    return make("Toggle",config,function(v)return v==true end)
                end
                function section:AddSlider(config)
                    config=opts(config)
                    local lo,hi=numeric(config.Min,0),numeric(config.Max,100)
                    if hi<lo then lo,hi=hi,lo end
                    config.Min,config.Max=lo,hi
                    local r=numeric(config.Rounding,-1)
                    if r>=0 and r<=6 then config.Increment=10^-math.floor(r)
                    else config.Increment=math.max(0,numeric(config.Increment,0)) end
                    local function normalize(v,old)
                        local n=math.clamp(numeric(v,old or lo),lo,hi)
                        if config.Increment>0 then n=math.clamp(math.floor(n/config.Increment+.5)*config.Increment,lo,hi) end
                        return n
                    end
                    config.Default=normalize(config.Default)
                    return make("Slider",config,normalize)
                end
                function section:AddInput(config)
                    config=opts(config)
                    if config.Default==nil then config.Default=config.Value end
                    config.Default=Integration.displayText(config.Default)
                    return make("Input",config,Integration.displayText)
                end
                function section:AddButton(config)
                    return make("Button",opts(config),function(v)return v end)
                end
                function section:AddDropdown(config)
                    config=opts(config)
                    local options=Integration.normalizeOptions(config.Options)
                    local multi=config.Multi==true
                    local function normalize(v)return Integration.normalizeSelection(options,v,multi)end
                    config.Options=options;config.Default=normalize(config.Default)
                    local control=make("Dropdown",config,normalize)
                    function control:Refresh(values,selection)
                        options=Integration.normalizeOptions(values)
                        local chosen=selection
                        if chosen==nil then chosen=self.Value end
                        self.Value=clone(normalize(chosen))
                        self.Native:SetValues(options,self.Value,true)
                        self.Value=clone(self.Native.Value)
                    end
                    control.SetValues=control.Refresh;control.SetOptions=control.Refresh
                    return control
                end
                function section:AddParagraph(config)
                    config=opts(config)
                    local raw=native:AddParagraph(config)
                    local paragraph={Instance=raw.Instance}
                    local lastTitle,lastContent=config.Title,config.Content
                    function paragraph:SetTitle(v)
                        local text=Integration.displayText(v)
                        if text~=lastTitle then raw:SetTitle(text);lastTitle=text end
                    end
                    function paragraph:SetContent(v)
                        local text=Integration.displayText(v)
                        if text~=lastContent then raw:SetContent(text);lastContent=text end
                    end
                    paragraph.SetDesc=paragraph.SetContent;paragraph.SetText=paragraph.SetContent
                    function paragraph:Set(v)
                        if type(v)=="table" then
                            if v.Title~=nil then self:SetTitle(v.Title) end
                            if v.Content~=nil then self:SetContent(v.Content) end
                        else self:SetContent(v) end
                    end
                    return paragraph
                end
                function section:AddSeperator(config)
                    return native:AddSubSection(Integration.displayText(type(config)=="table" and config.Title or config))
                end
                section.AddSeparator=section.AddSeperator
                return section
            end
            return tab
        end
        return g
    end
    self.ActiveWindow=w;self.Unloaded=false
    w:SetVisible(cfg.Visible~=false)
    return w
end
function Library:Unload()
    if self.ActiveWindow then self.ActiveWindow:Destroy() end
    self.Unloaded=true
end
function Library:SetNotification(cfg)
    if type(cfg)~="table" then return false end
    local duration=math.clamp(numeric(cfg.Delay or cfg[6],4),1,30)
    local content=cfg.Content
    if content==nil then content=cfg[3] end
    if content==nil or content=="" then content=cfg.Description or cfg[2] end
    return pcall(function()
        Original:MakeNotify({Title=Integration.displayText(cfg.Title or cfg[1] or self.Name),
            Description=Integration.displayText(cfg.Description or cfg[2] or "Notification"),
            Content=Integration.displayText(content),Delay=duration})
    end)
end
return Library
