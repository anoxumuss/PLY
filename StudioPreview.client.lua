-- GUI-only PLY preview for a Roblox Studio place.
-- This LocalScript intentionally does not require Main.client.lua or Modules.
local parent=script.Parent
local uiModule=parent:FindFirstChild("UILibrary")
if not uiModule then
    warn("[PLY Preview] UILibrary, ReferenceGUI and Integration must be sibling ModuleScripts.")
    return
end
local UI=require(uiModule)
local window=UI:CreateWindow({Title="PLY",Visible=true})
local group=window:CreateGroup({"Preview"})
local info=group:CreateTab({"Info"})
local intro=info:AddSection("GUI preview",true)
intro:AddParagraph({Title="PLY",Content="This preview runs only the interface. No gameplay modules are loaded."})
intro:AddParagraph({Title="Testing",Content="Open Controls to try switches, sliders, dropdowns, text input and notifications."})
intro:AddButton({Title="Show notification",Callback=function()
    UI:SetNotification({Title="PLY",Content="The GUI notification works.",Delay=3})
end})
local controls=group:CreateTab({"Controls"})
local panel=controls:AddSection("Interactive controls",true)
local state=panel:AddParagraph({Title="Current selection",Content="Interact with a control to see its value here."})
local function report(label,value)
    if type(value)=="table" then value=table.concat(value,", ") end
    state:SetContent(label..": "..tostring(value))
end
local switch=panel:AddToggle({Title="Example switch",Default=false,Callback=function(v)report("Switch",v)end})
local slider=panel:AddSlider({Title="Example slider",Min=0,Max=100,Default=25,Rounding=0,Callback=function(v)report("Slider",v)end})
local dropdown=panel:AddDropdown({Title="Example dropdown",Options={"First","Second","Third"},Default="First",Callback=function(v)report("Dropdown",v)end})
local multi=panel:AddDropdown({Title="Multiple selections",Options={"Alpha","Beta","Gamma"},Multi=true,Default={"Alpha"},Callback=function(v)report("Multiple",v)end})
local input=panel:AddInput({Title="Example text input",Default="",Placeholder="Type something",Callback=function(v)report("Text",v)end})
panel:AddButton({Title="Reset preview controls",Callback=function()
    switch:Set(false); slider:Set(25); dropdown:Set("First"); multi:Set({"Alpha"}); input:Set("")
    state:SetContent("Preview controls reset.")
end})
local more=controls:AddSection("Collapsible section",false)
more:AddParagraph({Title="Section test",Content="Expand and collapse this section to test layout."})
