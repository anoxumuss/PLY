-- Local-only source assembly. No external HTTP fetching or arbitrary code execution.
-- Reviewed source modules must be local ModuleScripts under the sibling Modules folder.
local Players = game:GetService("Players")
local env = _G
if type(getgenv) == "function" then
    local ok, candidate = pcall(getgenv)
    if ok and type(candidate) == "table" then env = candidate end
end
local function getgenv() return env end
local root = script and script.Parent
local modules = root and root:FindFirstChild("Modules")
if not modules or not modules:IsA("Folder") then
    warn("[Local Features] Local Modules folder is required")
    return
end
local ModulePaths = {
    Config = "Modules/Config.lua",
    Utils = "Modules/Utils.lua",
    InstantBobber = "Modules/InstantBobber.lua",
    AutoCast = "Modules/AutoCast.lua",
    AutoReel = "Modules/AutoReel.lua",
    PerfectCatch = "Modules/PerfectCatch.lua",
    AutoShake = "Modules/AutoShake.lua",
    AutoBuyBait = "Modules/AutoBuyBait.lua",
    AutoBuyRod = "Modules/AutoBuyRod.lua",
    AutoSell = "Modules/AutoSell.lua",
    TeleportArea = "Modules/TeleportArea.lua",
    TeleportNPC = "Modules/TeleportNPC.lua",
    TeleportZone = "Modules/TeleportZone.lua",
    ESP = "Modules/ESP.lua",
    AutoQuest = "Modules/AutoQuest.lua",
    WalkSpeed = "Modules/WalkSpeed.lua",
    MiscFishing = "Modules/MiscFishing.lua",
    DisableOxygen = "Modules/DisableOxygen.lua",
    AutoCosmic = "Modules/AutoCosmic.lua",
    AutoHop = "Modules/AutoHop.lua",
    AutoPotion = "Modules/AutoPotion.lua",
    AutoConfig = "Modules/AutoConfig.lua",
    AutoStorage = "Modules/AutoStorage.lua",
    MiscFeatures = "Modules/MiscFeatures.lua",
    Exclusive = "Modules/Exclusive.lua",
    Autos = "Modules/Autos.lua",
    AntiAFK = "Modules/AntiAFK.lua",
    Shop = "Modules/Shop.lua",
    AutoQuestShady = "Modules/AutoQuestShady.lua",
    AreaTP = "Modules/AreaTP.lua"
}
local integrationSource = root:FindFirstChild("Integration")
if not integrationSource or not integrationSource:IsA("ModuleScript") then
    warn("[Local Features] Integration ModuleScript is required")
    return
end
local integrationOk, Integration = pcall(require, integrationSource)
if not integrationOk or type(Integration) ~= "table" then
    warn("[Local Features] Local integration utilities failed to load")
    return
end
local session = Integration.claimSession(env)
if not session then
    warn("[Local Features] Already started or partially initialized. Restart the development session before relaunching.")
    return
end
local getMod, ModuleCache, ModuleStatus = Integration.newLoader(
    ModulePaths,
    function(name)
        local node = modules:FindFirstChild(name)
        if node and node:IsA("ModuleScript") then return node end
    end,
    require,
    function(message) warn("[Local Features] " .. message) end
)
local GroupStatus = {}
local function initializeGroup(name, fn, ...)
    if type(fn) ~= "function" then
        GroupStatus[name] = "Unavailable"
        warn("[Local Features] " .. name .. " has no initializer")
        return false
    end
    local ok, err = pcall(fn, ...)
    GroupStatus[name] = ok and "Initialized" or "Failed"
    if not ok then warn("[Local Features] " .. name .. ": " .. tostring(err)) end
    return ok
end
_G.getMod = getMod
_G.__Modules = ModuleCache
_G.NewFishModuleStatus = ModuleStatus
_G.NewFishGroupStatus = GroupStatus
local guiSource = root:FindFirstChild("UILibrary")
if not guiSource or not guiSource:IsA("ModuleScript") then
    session.state = "failed"
    warn("[Local Features] UILibrary ModuleScript is required")
    return
end
local guiOk, Speed_Library = pcall(require, guiSource)
if not guiOk or type(Speed_Library) ~= "table" or type(Speed_Library.CreateWindow) ~= "function" then
    session.state = "failed"
    warn("[Local Features] Local GUI library could not be initialized")
    return
end
_G.Config = {}
_G.__var = {}
local Config = getMod("Config")
if type(Config) ~= "table" or type(_G.Config) ~= "table" or type(_G.__var) ~= "table"
    or type(_G.Config["Farm Fish"]) ~= "boolean" then
    session.state = "failed"
    warn("[Local Features] Config failed to initialize")
    return
end
env.Config = _G.Config
env.__var = _G.__var
local Utils = getMod("Utils")
local InstantBobber = getMod("InstantBobber")
local AutoCast = getMod("AutoCast")
local AutoReel = getMod("AutoReel")
local PerfectCatch = getMod("PerfectCatch")
local AutoShake = getMod("AutoShake")
local Autos = getMod("Autos")
local AutoBuyBait = getMod("AutoBuyBait")
local AutoBuyRod = getMod("AutoBuyRod")
local AutoSell = getMod("AutoSell")
local TeleportArea = getMod("TeleportArea")
local TeleportNPC = getMod("TeleportNPC")
local TeleportZone = getMod("TeleportZone")
local ESP = getMod("ESP")
local AutoQuest = getMod("AutoQuest")
local WalkSpeed = getMod("WalkSpeed")
local MiscFishing = getMod("MiscFishing")
local DisableOxygen = getMod("DisableOxygen")
local AntiAFK = getMod("AntiAFK")
local AutoQuestShady = getMod("AutoQuestShady")

local SpearFishingMinigame
local SpearStabFinish
local spearProcessing = {}
local function getFishUID(fish)
    if not fish then return nil end
    local nameUID = fish.Name:match("_([^_]+)$")
    if nameUID and nameUID ~= "" then return nameUID end
    local uid = fish:GetAttribute("UID") or fish:GetAttribute("uid")
    if not uid and fish:FindFirstChild("Hitbox") then
        uid = fish.Hitbox:GetAttribute("UID") or fish.Hitbox:GetAttribute("uid")
    end
    return uid
end
local function initSpearServices()
    if SpearFishingMinigame then return end
    pcall(function()
        local ReplicatedStorage = game:GetService("ReplicatedStorage")
        local packages = ReplicatedStorage:WaitForChild("packages")
        local Net = require(packages:WaitForChild("Net"))
        SpearFishingMinigame = Net:RemoteFunction("SpearFishing/Minigame")
        SpearStabFinish = Net:RemoteEvent("Stab/Finish")
    end)
end
local function startSpearFarmLoop()
    initSpearServices()
    task.spawn(function()
        local Players = game:GetService("Players")
        local LocalPlayer = Players.LocalPlayer
        while _G.Config.EnableSpearCatch do
            local ok, err = pcall(function()
                local char = LocalPlayer.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                if not hrp then task.wait(0.5); return end
                local bestFish, bestPart, bestDist = nil, nil, math.huge
                local targetRarities = _G.Config.SelectedSpearRarities or {}
                local active = workspace:FindFirstChild("active")
                local rFish = active and active:FindFirstChild("roamingFish")
                if rFish then
                    for _, child in ipairs(rFish:GetChildren()) do
                        if child:IsA("Model") or child:IsA("Folder") then
                            local rarity = child.Name
                            if #targetRarities == 0 or table.find(targetRarities, rarity) then
                                for _, fish in ipairs(child:GetChildren()) do
                                    if fish:IsA("Model") then
                                        local part = fish:FindFirstChild("Hitbox") or fish:FindFirstChild("Center") or fish.PrimaryPart
                                        local fUid = getFishUID(fish)
                                        if part and fUid and fUid ~= "nil" and not fish:GetAttribute("locked")
                                            and not spearProcessing[fUid]
                                        then
                                            local dist = (part.Position - hrp.Position).Magnitude
                                            if dist < bestDist then
                                                bestDist = dist
                                                bestFish = fish
                                                bestPart = part
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
                if bestFish and bestPart then
                    local char = LocalPlayer.Character
                    local hrp = char and char:FindFirstChild("HumanoidRootPart")
                    local hum = char and char:FindFirstChildOfClass("Humanoid")
                    if not hrp then task.wait(0.5); return end
                    if hum then
                        pcall(function()
                            hum:SetStateEnabled(Enum.HumanoidStateType.Swimming, false)
                        end)
                    end
                    local uid = getFishUID(bestFish)
                    if uid and uid ~= "nil" then
                        spearProcessing[uid] = true
                        local targetPos = bestPart.Position + Vector3.new(0, 5, 0)
                        hrp.CFrame = CFrame.new(targetPos)
                        task.wait(0.1)
                        if SpearFishingMinigame then
                            task.spawn(function()
                                pcall(function()
                                    SpearFishingMinigame:InvokeServer(uid, nil, true)
                                end)
                            end)
                            task.wait(0.05)
                            if SpearStabFinish then
                                pcall(function()
                                    SpearStabFinish:FireServer({
                                        e = 100,
                                        p = true,
                                        l = {},
                                        d = {}
                                    })
                                end)
                            end
                        end
                        task.wait(0.5)
                        spearProcessing[uid] = nil
                    end
                else
                    task.wait(1)
                end
            end)
            if not ok then
                warn("[PLY] Error in Spear Farm: " .. tostring(err))
                task.wait(1)
            end
        end
    end)
end
local function setupGUI()
    local Window = Speed_Library:CreateWindow({
        Title = "PLY",
        Description = "Local source build",
        ["Tab Width"] = 110,
        SizeUi = UDim2.fromOffset(680, 420),
        Visible = false
    })

    -- Show dashboard directly
    if Window and Window.SetVisible then
        Window:SetVisible(true)
    end
    local GrpMain = Window:CreateGroup({"Main", ""})
    local GrpMore = Window:CreateGroup({"More", ""})
    local GrpSettings = Window:CreateGroup({"Settings", ""})
    local Info        = GrpMain:CreateTab({ "Home" })
    local FishingTab  = GrpMain:CreateTab({ "Fishing" })
    local ShopTab     = GrpMain:CreateTab({ "Shop" })
    local Exclusive   = GrpMore:CreateTab({ "Tools" })
    local AutosTab    = GrpMore:CreateTab({ "Automation" })
    local AreaTab     = GrpMore:CreateTab({ "Travel" })
    local Misc        = GrpSettings:CreateTab({ "Player" })
    local EspTab      = Misc
    local SettingsTab = Info

    local Infr = Info:AddSection('Server', true, "Left")
    Infr:AddParagraph({
        Title = "PLY",
        Content = "Fisch"
    })
    Infr:AddParagraph({
        Title = "Server Information",
        Content = "Place Version: " .. tostring(game.PlaceVersion) .. "\nPlayers: " .. tostring(#game:GetService("Players"):GetPlayers())
    })

    local MainSection      = FishingTab:AddSection("Fishing", true, "Left")
    local SettingFish      = FishingTab:AddSection("Fishing settings", false, "Right")
    local FishingZone      = FishingTab:AddSection("Fishing zones", false, "Right")
    local FishingEventZone = FishingTab:AddSection("Event zones", false, "Left")
    local ShopBait = ShopTab:AddSection("Bait", true, "Left")
    local ShopItem = ShopTab:AddSection("Items", false, "Right")
    local ShopRod  = ShopTab:AddSection("Rods", false, "Left")
    local Merlin   = ShopTab:AddSection("Merlin", false, "Right")
    local ExclusiveSection = Exclusive:AddSection("Extras", true, "Left")
    local AutoSaveSection  = SettingsTab:AddSection("Saved profiles", false, "Right")
    local AutosQuest        = AutosTab:AddSection("Quests", true, "Left")
    local AutosJack         = AutosTab:AddSection("Treasure", false, "Right")
    local AutosFavorit      = AutosTab:AddSection("Favorites", false, "Left")
    local AutosAppraise     = AutosTab:AddSection("Treasure appraisal", false, "Right")
    local AutoAppraise      = AutosTab:AddSection("Fish appraisal", false, "Left")
    local AutoEnchant       = AutosTab:AddSection("Enchantments", false, "Right")
    local AutosSection      = AutosTab:AddSection("Selling", false, "Right")
    local AuraSection       = AutosTab:AddSection("Totems", false, "Left")
    local Main          = AreaTab:AddSection('Locations', true, "Left")
    local SAVEPOSTION   = AreaTab:AddSection('Saved locations', false, "Right")
    local NPCSection    = AreaTab:AddSection('NPC locations', false, "Left")
    local BallonSection = AreaTab:AddSection('Balloons', false, "Right")
    local EspCharacterSection = EspTab:AddSection("Player visuals", false, "Left")
    local EspEventSection     = EspTab:AddSection("Event visuals", false, "Right")
    local MiscSection       = Misc:AddSection("General", true, "Left")
    local MiscPlayerSection = Misc:AddSection("Movement", false, "Right")
    local _uiRefs = {}
    local function _regToggle(ref, configKey, cb)
        if ref then _uiRefs[#_uiRefs + 1] = { ref = ref, key = configKey, cb = cb } end
    end
    getgenv().__uiRefs = _uiRefs
    getgenv().regUIElement = _regToggle
    local streakStatsParagraph = SettingFish:AddParagraph({
        Title = "Player Tracker Stats",
        Content = "- Caught: 0 (0.00% perf)\n- Reels: 0 broken\n- Streak: 0"
    })
    SettingFish:AddSlider({
        Title = "Break Streak Target",
        Description = "Fail a catch after the chosen streak length.",
        Min = 1,
        Max = 500,
        Default = _G.Config.BreakStreakCount or 100,
        Callback = function(value)
            _G.Config.BreakStreakCount = value
        end
    })
    local _tBreakStreak = SettingFish:AddToggle({
        Title = "Auto Break Streak",
        Description = "Automatically fail a catch at the target streak.",
        Default = _G.Config.BreakStreakEnabled or false,
        Callback = function(value)
            _G.Config.BreakStreakEnabled = value
            if not value then
                _G.Config.BreakStreakCurrent = 0
            end
        end
    })
    _regToggle(_tBreakStreak, "BreakStreakEnabled", function(v) _G.Config.BreakStreakEnabled = v end)
    local cachedStatsFolder = nil
    local function getStatsFolder()
        if cachedStatsFolder and cachedStatsFolder.Parent then return cachedStatsFolder end
        pcall(function()
            local player = Players.LocalPlayer
            if not player then return end
            local ps = workspace:FindFirstChild("PlayerStats") or game:GetService("ReplicatedStorage"):FindFirstChild("PlayerStats")
            if ps then
                local pf = ps:FindFirstChild(player.Name)
                if pf then
                    for _, desc in ipairs(pf:GetDescendants()) do
                        if desc.Name == "tracker_fishcaught" or desc.Name == "tracker_streak" or desc.Name == "tracker_reelsbroken" then
                            cachedStatsFolder = desc.Parent
                            return
                        end
                    end
                end
                for _, desc in ipairs(ps:GetDescendants()) do
                    if desc.Name == "tracker_fishcaught" or desc.Name == "tracker_streak" then
                        cachedStatsFolder = desc.Parent
                        return
                    end
                end
            end
        end)
        return cachedStatsFolder
    end
    local lastFormattedContent = ""
    task.spawn(function()
        while task.wait(3) do
            pcall(function()
                local stats = getStatsFolder()
                local function readVal(itemNames, localFallback)
                    if stats then
                        for _, n in ipairs(itemNames) do
                            local v = stats:FindFirstChild(n)
                            if v and (v:IsA("ValueObject") or v.ClassName:find("Value")) then
                                return v.Value
                            end
                        end
                    end
                    return localFallback or 0
                end
                local caught = readVal({"tracker_fishcaught", "fishcaught", "FishCaught"}, _G.LocalFishCaught)
                local perf = readVal({"tracker_perfectcatches", "perfectcatches", "PerfectCatches"}, _G.LocalPerfectCatches)
                local reelsBroken = readVal({"tracker_reelsbroken", "reelsbroken", "ReelsBroken"}, _G.LocalReelsBroken)
                local streak = readVal({"tracker_streak", "streak", "Streak", "FishStreak"}, _G.LocalCurrentStreak)
                local perfPct = (caught > 0) and ((perf / caught) * 100) or 0
                local formattedContent = string.format(
                    "- Caught: %s (%.2f%% perf)\n- Reels: %s broken\n- Streak: %s",
                    tostring(caught), perfPct, tostring(reelsBroken), tostring(streak)
                )
                if formattedContent ~= lastFormattedContent then
                    lastFormattedContent = formattedContent
                    if streakStatsParagraph then
                        local ok = pcall(function()
                            streakStatsParagraph:Set({ Title = "Player Tracker Stats", Content = formattedContent })
                        end)
                        if not ok then
                            pcall(function() streakStatsParagraph:Set(formattedContent) end)
                            pcall(function() streakStatsParagraph:SetText(formattedContent) end)
                            pcall(function() streakStatsParagraph:SetContent(formattedContent) end)
                        end
                    end
                end
            end)
        end
    end)
    local _tReel = MainSection:AddDropdown({
        Title = "Reel...",
        Options = {"Super Instant", "Legit", "Manual"},
        Default = _G.Config.ReelMode or "Super Instant",
        Callback = function(v)
            _G.Config.ReelMode = v
            _G.Config.InstantReel = false
            if v == "Super Instant" then
                _G.Config.InstantReel = true
                if AutoReel then AutoReel(true) end
            elseif v == "Legit" then
                if AutoReel then AutoReel(true) end
            else
                if AutoReel then AutoReel(false) end
            end
        end
    })
    _regToggle(_tReel, "ReelMode", function(v)
        _G.Config.ReelMode = v
        _G.Config.InstantReel = (v == "Super Instant")
        if AutoReel then AutoReel(v ~= "Manual") end
    end)
    local _tBobber = MainSection:AddToggle({
        Title = "Instant Bobber",
        Default = _G.Config.AutoCast or false,
        Callback = function(value)
            _G.Config.AutoCast = value
            _G.Config.InstantCast = value
            if AutoCast then AutoCast(value) end
            if InstantBobber then InstantBobber(value) end
        end
    })
    _regToggle(_tBobber, "AutoCast", function(v)
        _G.Config.AutoCast = v
        _G.Config.InstantCast = v
        if AutoCast then AutoCast(v) end
        if InstantBobber then InstantBobber(v) end
    end)
    local _tAutoEquip = MainSection:AddToggle({
        Title = "Auto Equip Rod",
        Default = _G.Config.isEquipRpd or false,
        Callback = function(value)
            _G.Config.isEquipRpd = value
            if MiscFishing then MiscFishing.AutoEquipRod(value) end
        end
    })
    _regToggle(_tAutoEquip, "isEquipRpd", function(v)
        _G.Config.isEquipRpd = v
        if MiscFishing then MiscFishing.AutoEquipRod(v) end
    end)
    local _tAutoShake = MainSection:AddToggle({
        Title = "Auto Shake",
        Default = _G.Config.AutoShake or false,
        Callback = function(value)
            _G.Config.AutoShake = value
            if AutoShake then AutoShake(value) end
        end
    })
    _regToggle(_tAutoShake, "AutoShake", function(v)
        _G.Config.AutoShake = v
        if AutoShake then AutoShake(v) end
    end)
    local _tNoActionSafe = MainSection:AddToggle({
        Title = "Rod stall recovery",
        Description = "Reset the rod if casting or reeling stalls for over 10 seconds.",
        Default = _G.Config.NoActionSafe or false,
        Callback = function(enabled)
            _G.Config.NoActionSafe = enabled
            if enabled then
                if _G.__noActionSafeRunning then return end
                _G.__noActionSafeRunning = true
                task.spawn(function()
                    local lastFishTick = tick()
                    while _G.Config.NoActionSafe do
                        task.wait(1)
                        local char = Players.LocalPlayer.Character
                        if char then
                            local hum = char:FindFirstChildOfClass("Humanoid")
                            local tool = char:FindFirstChildOfClass("Tool")
                            local isRod = false
                            if tool then
                                if tool:FindFirstChild("events") or tool:FindFirstChild("rod/client") or (tool:FindFirstChild("rod") and tool.rod:FindFirstChild("client")) then
                                    isRod = true
                                end
                            end
                            if isRod then
                                local recentCatch = false
                                if type(_G.LastCatchTick) == "number" and (tick() - _G.LastCatchTick < 5) then
                                    recentCatch = true
                                end
                                if type(_G.LastCaughtEventTick) == "number" and (tick() - _G.LastCaughtEventTick < 10) then
                                    recentCatch = true
                                end
                                if recentCatch then
                                    lastFishTick = tick()
                                end
                                if tick() - lastFishTick >= 10 then

                                    pcall(function()
                                        char:SetAttribute("Reeling", nil)
                                        if hum then
                                            hum:UnequipTools()
                                        end
                                    end)
                                    lastFishTick = tick()
                                end
                            else
                                lastFishTick = tick()
                            end
                        end
                    end
                    _G.__noActionSafeRunning = false
                end)
            end
        end
    })
    _regToggle(_tNoActionSafe, "NoActionSafe", function(v) _G.Config.NoActionSafe = v end)
    local _tBalanceNuke = MainSection:AddToggle({
        Title = "Balance Nuke",
        Description = "Auto completes Love Nuke and Atomic Nuke minigames",
        Default = _G.Config.AutoNukeEnabled or false,
        Callback = function(Value)
            _G.Config.AutoNukeEnabled = Value
            if Value then
                if _G.__autoNukeRunning then return end
                _G.__autoNukeRunning = true
                task.spawn(function()
                    if getgc and debug and debug.info and debug.setupvalue then
                        task.spawn(function()
                            for _, v in pairs(getgc(true)) do
                                if type(v) == "function" then
                                    local name = debug.info(v, "n")
                                    if name == "LoopMinigame" then
                                        task.spawn(function()
                                            while _G.Config.AutoNukeEnabled do
                                                local ok = pcall(function()
                                                    debug.setupvalue(v, 13, workspace:GetServerTimeNow() - 10)
                                                end)
                                                if not ok then break end
                                                task.wait(0.05)
                                            end
                                        end)
                                    end
                                end
                            end
                        end)
                    end
                    local function pressButton(button)
                        if not button then return end
                        pcall(function()
                            local mockInput = { UserInputType = Enum.UserInputType.MouseButton1 }
                            if firesignal then
                                pcall(function() firesignal(button.Activated, mockInput) end)
                                pcall(function() firesignal(button.Activated) end)
                                pcall(function() firesignal(button.MouseButton1Click) end)
                            end
                            if getconnections then
                                for _, c in pairs(getconnections(button.Activated)) do
                                    pcall(function() c:Fire(mockInput) end)
                                end
                                for _, c in pairs(getconnections(button.MouseButton1Click)) do
                                    pcall(function() c:Fire() end)
                                end
                            end
                        end)
                    end
                    while _G.Config.AutoNukeEnabled do
                        task.wait()
                        pcall(function()
                            local playerGui = Players.LocalPlayer:FindFirstChild("PlayerGui")
                            local nukeGui = playerGui and playerGui:FindFirstChild("NukeMinigame")
                            if nukeGui and nukeGui.Enabled then
                                local center = nukeGui:FindFirstChild("Center")
                                local marker = center and center:FindFirstChild("Marker")
                                local pointer = marker and marker:FindFirstChild("Pointer")
                                local frame = pointer and (pointer:FindFirstChild("Frame") or pointer)
                                local leftBtn = center and center:FindFirstChild("Left")
                                local rightBtn = center and center:FindFirstChild("Right")
                                if pointer then
                                    local rot = pointer.Rotation
                                    if rot == 0 and frame then
                                        rot = frame.AbsoluteRotation
                                    end
                                    if rot < -5 then
                                        pressButton(rightBtn)
                                    elseif rot > 5 then
                                        pressButton(leftBtn)
                                    end
                                end
                            end
                        end)
                    end
                    _G.__autoNukeRunning = false
                end)
            end
        end
    })
    _regToggle(_tBalanceNuke, "AutoNukeEnabled", function(v) _G.Config.AutoNukeEnabled = v end)
    MainSection:AddSeperator({
        Title = 'Snap Fish',
    })
    MainSection:AddDropdown({
        Title = "Snap Rarity",
        Multi = true,
        Options = {"Trash", "Common", "Uncommon", "Unusual", "Rare", "Legendary", "Mythical", "Exotic", "Secret", "Divine Secret", "Limited", "Special","Gemstone", "Event", "Extinct", "Apex"},
        Default = _G.__var.SnapRarity or {},
        Callback = function(val)
            _G.__var.SnapRarity = val
            if _G.ClearSnapCache then _G.ClearSnapCache() end
        end
    })
    MainSection:AddDropdown({
        Title = "Snap Relic",
        Multi = true,
        Options = {
            "Exalted Relic",
            "Cosmic Relic",
            "Enchant Relic",
            "Sovereign Relic",
            "Twisted Relic",
        },
        Default = _G.__var.SnapRelics or {},
        Callback = function(val)
            _G.__var.SnapRelics = val
            if _G.ClearSnapCache then _G.ClearSnapCache() end
        end
    })
    MainSection:AddInput({
        Title = "Snap Fish Name",
        Default = _G.__var.SnapTargetManual or "",
        Placeholder = "Example: Salmon, Shark, Tuna",
        Callback = function(v)
            _G.__var.SnapTargetManual = v
            if _G.ClearSnapCache then _G.ClearSnapCache() end
        end
    })
    local finalOptions = {"Shiny", "Sparkling", "Husk", "RainbowCluster", "None"}
    local succeeded, err = pcall(function()
        local shared = game:GetService("ReplicatedStorage"):WaitForChild("shared")
        local modules = shared:WaitForChild("modules")
        local fishing = modules:WaitForChild("fishing")
        local mutationsModule = fishing:WaitForChild("mutations")
        local module = require(mutationsModule)
        local mutations = module.Mutations or module
        local sortedMutations = {}
        for name, data in pairs(mutations) do
            if type(data) == "table" then
                local displayName = data.Display or name
                table.insert(sortedMutations, displayName)
            end
        end
        table.sort(sortedMutations)
        for _, mut in ipairs(sortedMutations) do
            if not table.find(finalOptions, mut) then
                table.insert(finalOptions, mut)
            end
        end
    end)
    if not succeeded then warn("Failed to fetch mutations: " .. tostring(err)) end
    MainSection:AddDropdown({
        Title = "Snap Mutation/Trait",
        Multi = true,
        Options = finalOptions,
        Default = _G.__var.SnapMutations or {},
        Callback = function(v)
            if _G.ClearSnapCache then _G.ClearSnapCache() end
            _G.__var.SnapMutations = v
        end
    })
    MainSection:AddToggle({
        Title = "Enable Auto Snap",
        Description = "Automatically reset rod if fish doesn't match filters",
        Default = _G.__var.AutoSnapEnabled or false,
        Callback = function(v)
            _G.__var.AutoSnapEnabled = v
        end
    })
    local _tDelFish = SettingFish:AddToggle({
        Title = "Delete Fish Model",
        Default = _G.Config.DeleteFishModel or false,
        Callback = function(value)
            if MiscFishing then MiscFishing.DeleteFishModel(value) end
        end
    })
    _regToggle(_tDelFish, "DeleteFishModel", function(v)
        if MiscFishing then MiscFishing.DeleteFishModel(v) end
    end)
    SettingFish:AddToggle({
        Title = "Delete All Map",
        Default = false,
        Callback = function(value)
            if MiscFishing then MiscFishing.DeleteAllMap(value) end
        end
    })
    local _tDelPlayer = SettingFish:AddToggle({
        Title = "Delete All Characters",
        Default = _G.Config.DeletePlayer or false,
        Callback = function(value)
            if MiscFishing then MiscFishing.DeleteAllCharacters(value) end
        end
    })
    _regToggle(_tDelPlayer, "DeletePlayer", function(v)
        if MiscFishing then MiscFishing.DeleteAllCharacters(v) end
    end)

    SettingFish:AddSlider({
        Title = "Bar Size",
        Min = 1,
        Max = 20,
        Default = 1,
        Callback = function(value)
            if _G.__var then _G.__var.barSize = value end
        end
    })
    SettingFish:AddSlider({
        Title = "Perfect Catch %",
        Min = 0,
        Max = 100,
        Default = _G.Config.perfectCatchEnabled or 0,
        Callback = function(value)
            _G.Config.perfectCatchEnabled = value
            _G.Config.PerfectCatchChance = value
        end
    })
    SettingFish:AddSlider({
        Title = "Perfect Cast %",
        Min = 0,
        Max = 100,
        Default = _G.Config.perfectCastEnabled or 0,
        Callback = function(value)
            _G.Config.perfectCastEnabled = value
        end
    })
    local fishingSpots = {
        "None", "Moosewood Village", "Roslit Hamlet", "Sunstone Island",
        "Terrapin Island", "The Depths", "Ancient Isles", "Forsaken Shores",
        "Crimson Cavern", "Luminescent Cavern", "Lost Jungle", "Crystal Cove"
    }
    FishingZone:AddDropdown({
        Title = "Fishing Zone",
        Options = fishingSpots,
        Default = _G.Config.selectedZone or "None",
        Callback = function(selected)
            if type(selected) == "table" then
                _G.Config.selectedZone = selected[1] or "None"
            else
                _G.Config.selectedZone = selected
            end
        end
    })
    local _tZoneTp = FishingZone:AddToggle({
        Title = "Auto Fishing Teleport",
        Content = "Enable/Disable Teleport to Fishing Zone",
        Default = _G.Config.selectedZoneADS or false,
        Callback = function(Value)
            task.spawn(function()
                _G.Config.selectedZoneADS = Value
                local TeleportArea = getMod("TeleportArea")
                if TeleportArea and TeleportArea.TeleportToZone then
                    if _G.Config.selectedZoneADS then
                        TeleportArea.TeleportToZone(_G.Config.selectedZone or "None")
                    else
                        TeleportArea.TeleportToZone("None")
                    end
                end
            end)
        end
    })
    _regToggle(_tZoneTp, "selectedZoneADS", function(v)
        _G.Config.selectedZoneADS = v
        local TeleportArea = getMod("TeleportArea")
        if TeleportArea and TeleportArea.TeleportToZone then
            if v then
                TeleportArea.TeleportToZone(_G.Config.selectedZone or "None")
            else
                TeleportArea.TeleportToZone("None")
            end
        end
    end)
    FishingZone:AddSeperator({
        Title = "Spear Fishing",
    })
    local detectedRarities = {}
    local function getRoamingFolders()
        local active = workspace:FindFirstChild("active")
        local rFish = active and active:FindFirstChild("roamingFish")
        if rFish then
            for _, child in ipairs(rFish:GetChildren()) do
                if (child:IsA("Model") or child:IsA("Folder")) and not table.find(detectedRarities, child.Name) then
                    table.insert(detectedRarities, child.Name)
                end
            end
        end
        table.sort(detectedRarities)
        return detectedRarities
    end
    local _tSpearRarities = FishingZone:AddDropdown({
        Title = "Spear Target Rarities",
        Multi = true,
        Options = getRoamingFolders(),
        Default = _G.Config.SelectedSpearRarities or {},
        Callback = function(val)
            _G.Config.SelectedSpearRarities = val
        end
    })
    task.spawn(function()
        local active = workspace:WaitForChild("active", 10)
        local rFish = active and active:WaitForChild("roamingFish", 10)
        if rFish then
            local current = getRoamingFolders()
            if #current > 0 then
                pcall(function()
                    _tSpearRarities:Refresh(current, _G.Config.SelectedSpearRarities or {})
                end)
            end
            rFish.ChildAdded:Connect(function(child)
                if child:IsA("Model") or child:IsA("Folder") then
                    task.wait(0.5)
                    local name = child.Name
                    if not table.find(detectedRarities, name) then
                        table.insert(detectedRarities, name)
                        table.sort(detectedRarities)
                        pcall(function()
                            _tSpearRarities:Refresh(detectedRarities, _G.Config.SelectedSpearRarities or {})
                        end)
                    end
                end
            end)
        end
    end)
    local _tSpearCatch = FishingZone:AddToggle({
        Title = "Spear Auto Catch",
        Content = "Auto catch roaming fish with spear",
        Default = _G.Config.EnableSpearCatch or false,
        Callback = function(val)
            _G.Config.EnableSpearCatch = val
            if val then
                startSpearFarmLoop()
            end
        end
    })
    _regToggle(_tSpearCatch, "EnableSpearCatch", function(v)
        _G.Config.EnableSpearCatch = v
        if v then
            startSpearFarmLoop()
        end
    end)
    FishingEventZone:AddDropdown({
        Title = "Select Zone Event",
        Multi = true,
        Options = {
            "Orca", "Lovestorm", "Baby Bloop Fish", "Plesiosaur Hunt", "Pliosaur Hunt",
            "Goldwraith Hunt", "Reef Titan Hunt", "Sunken Reliquary", "Omnithal Hunt",
            "Bloop Fish", "Moby", "Megalodon", "Mossjaw", "Megalodon Ancient",
            "Megalodon Phantom", "Great White Shark", "Hammerhead Shark", "Whale Shark",
            "The Depths - Serpent", "Sovereign Beam", "Isonade (Strange Whirlpool)",
            "Scylla (Forsaken Veil)", "Blarney McBreeze", "Sea Leviathan Pool",
            "Animal Pool", "Octophant Pool Without Elephant", "Kraken Pool",
            "Blue Moon - Sea 2", "Blue Moon - Sea 1", "Lego Pool", "Studolodon Pool",
            "Mosslurker", "Narwhal", "MossjawHunt", "BrineStorm", "KrakenHunt",
            "MegHunt", "MoonlitMirage", "ScyllaHunt", "ReefTitan", "FrostwyrmHunt",
            "The Sanctum Hunt", "The Sanctum Profane Hunt", "DepthsAbsoluteDarkness",
            "Colossal Blue Dragon", "Colossal Ancient Dragon", "Colossal Ethereal Dragon",
            "SkeletalLeviathanHunt", "WyvernHunt", "NectarBloom", "RotbloomHunt",
            "FlowerGuardianHunt"
        },
        Default = _G.__var and _G.__var.Hunting_Target or {},
        Callback = function(Value)
            if _G.__var then
                _G.__var.Hunting_Target = Value
            end
        end
    })
    FishingEventZone:AddToggle({
        Title = "Auto Zone Event",
        Default = _G.__var and _G.__var.Hunting_Enabled or false,
        Callback = function(Value)
            if not _G.__var then return end
            if Value then
                _G.__var.Hunting_Enabled = true
                local lp = Players.LocalPlayer
                if not _G.__var.savedPosition then
                    local root = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
                    if root then
                        _G.__var.savedPosition = root.CFrame
                    end
                end
                task.spawn(function()
                    while _G.__var and _G.__var.Hunting_Enabled do
                        task.wait(1)
                        pcall(function()
                            local fishingZone = workspace:FindFirstChild("zones") and workspace.zones:FindFirstChild("fishing")
                            if not fishingZone then return end
                            local targetArray = type(_G.__var.Hunting_Target) == "table" and _G.__var.Hunting_Target or {_G.__var.Hunting_Target}
                            local target_pool = nil
                            local target_spawn = nil
                            local target_name = nil
                            for _, t in ipairs(targetArray) do
                                local temp_pool = nil
                                local temp_spawn = nil
                                if t == "Orca" then
                                    temp_pool = fishingZone:FindFirstChild("Orcas Pool")
                                elseif t == "Moby" then
                                    local whale_pool = fishingZone:FindFirstChild("Whales Pool")
                                    if whale_pool then
                                        temp_pool = whale_pool
                                        temp_spawn = whale_pool:FindFirstChild("MobySpawn")
                                    end
                                elseif t == "Sovereign Beam" then
                                    local tagged = game:GetService("CollectionService"):GetTagged("SovereignBeam")
                                    if #tagged > 0 then temp_pool = tagged[1] end
                                else
                                    temp_pool = fishingZone:FindFirstChild(t)
                                end
                                if temp_pool then
                                    target_pool = temp_pool
                                    target_spawn = temp_spawn
                                    target_name = t
                                    break
                                end
                            end
                            if target_pool then
                                local teleport_pos = nil
                                if target_name == "Orca" or target_name == "Scylla (Forsaken Veil)" or target_name == "Blarney McBreeze" or target_name == "Sea Leviathan Pool" then
                                    teleport_pos = CFrame.new(target_pool.Position + Vector3.new(0, 74, 0))
                                elseif target_name == "Moby" and target_spawn then
                                    teleport_pos = CFrame.new(target_spawn.Position + Vector3.new(0, 50, 0))
                                elseif target_name == "Kraken Pool" then
                                    teleport_pos = CFrame.new(target_pool.Position + Vector3.new(0, 73, 0))
                                elseif target_name == "Isonade (Strange Whirlpool)" then
                                    teleport_pos = CFrame.new(target_pool.Position + Vector3.new(20, 115, 20))
                                else
                                    teleport_pos = CFrame.new(target_pool.Position + Vector3.new(0, 15, 0))
                                end
                                local root = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
                                if root and teleport_pos then
                                    root.CFrame = teleport_pos
                                end
                            end
                        end)
                    end
                    if _G.__var and _G.__var.savedPosition then
                        local root = Players.LocalPlayer.Character and Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                        if root then
                            root.CFrame = _G.__var.savedPosition
                        end
                        _G.__var.savedPosition = nil
                    end
                end)
            else
                _G.__var.Hunting_Enabled = false
                if _G.__var.savedPosition then
                    local root = Players.LocalPlayer.Character and Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                    if root then
                        root.CFrame = _G.__var.savedPosition
                    end
                    _G.__var.savedPosition = nil
                end
            end
        end
    })
    local _t = AutosSection:AddToggle({
        Title = "Auto Sell",
        Default = _G.Config.AutoSell or false,
        Callback = function(value)
            if AutoSell then AutoSell(value) end
        end
    })
    _regToggle(_t, "AutoSell", function(v) if AutoSell then AutoSell(v) end end)
    local _sInterval = AutosSection:AddSlider({
        Title = "Auto Sell Interval (Minutes)",
        Min = 2,
        Max = 10,
        Default = _G.Config.AutoSellInterval or 3,
        Callback = function(value)
            _G.Config.AutoSellInterval = value
        end
    })
    _regToggle(_sInterval, "AutoSellInterval", function(v) _G.Config.AutoSellInterval = v end)

    local profileFolder = "NewFishLocalConfigs/"
    local profileRevision = 0
    getgenv().configFolder = profileFolder
    getgenv().currentConfigFile = "Default"
    getgenv().savedConfigsList = {}
    getgenv().lastSaveTime = os.time()
    getgenv().totalSaves = 0
    getgenv().ConfigStatusParagraph = nil
    getgenv().teleportToSavedPosition = function(position)
        if not position or not position.X or not position.Y or not position.Z then
            return false
        end
        task.spawn(function()
            local player = game.Players.LocalPlayer
            local char = player.Character or player.CharacterAdded:Wait()
            local root = char and char:FindFirstChild("HumanoidRootPart")
            if root then
                root.CFrame = CFrame.new(position.X, position.Y, position.Z)
                task.wait(0.5)
            end
        end)
        return true
    end
    getgenv().deepCopy = Integration.copyJSON
    getgenv().loadConfig = function(configName, autoTeleport)
        configName = Integration.profileName(configName or getgenv().currentConfigFile)
        if not configName then warn("[Config] Invalid profile name"); return false end
        -- Never infer a movement action from imported settings.
        autoTeleport = autoTeleport == true
        local filePath = profileFolder .. configName .. ".json"
        if type(readfile) == "function" and type(isfile) == "function" then
            local HttpService = game:GetService("HttpService")
            local success, result = pcall(function()
                if not isfile(filePath) then return nil end
                local raw = readfile(filePath)
                if type(raw) ~= "string" or #raw > 1048576 then return nil end
                return HttpService:JSONDecode(raw)
            end)
            local loadedConfig
            if success then loadedConfig = Integration.validateProfile(result, _G.Config) end
            if loadedConfig then
                -- Prepare the optional saved-position value before committing
                -- any settings. Missing positions must not inherit old ones.
                local newPosition
                if loadedConfig.SavedPosition ~= nil then
                    local p = loadedConfig.SavedPosition
                    local ok, converted = pcall(CFrame.new, p.x, p.y, p.z)
                    if not ok then warn("[Config] Invalid saved position"); return false end
                    newPosition = converted
                end
                for key, value in pairs(loadedConfig) do
                    if key ~= "SavedPosition" then _G.Config[key] = value end
                end
                _G.Config.SavedPosition = newPosition
                profileRevision = profileRevision + 1
                local revision = profileRevision
                -- Runtime-only state (connections, counters, running flags) is never restored.
                getgenv().currentConfigFile = configName
                getgenv().lastSaveTime = os.time()
                task.defer(function()
                    if revision ~= profileRevision then return end
                    local refs = getgenv().__uiRefs
                    if refs then
                        for _, entry in ipairs(refs) do
                            local val = loadedConfig[entry.key]
                            if val ~= nil then
                                pcall(function()
                                    if entry.ref.Set then
                                        entry.ref:Set(val)
                                    elseif entry.ref.SetValue then
                                        entry.ref:SetValue(val)
                                    end
                                end)
                                -- Profile synchronization is display-only; do not fire callbacks.
                            end
                        end
                    end
                end)
                if autoTeleport and _G.Config.SavedPosition then
                    getgenv().teleportToSavedPosition(_G.Config.SavedPosition)
                end
                return true
            end
        end
        warn("[Config] Load failed: " .. configName)
        return false
    end
    getgenv().saveConfig = function(configName)
        configName = Integration.profileName(configName or getgenv().currentConfigFile)
        if not configName then warn("[Config] Invalid profile name"); return false end
        if type(isfolder) ~= "function" or type(makefolder) ~= "function" or type(writefile) ~= "function" then
            warn("[Config] Local profile storage is unavailable")
            return false
        end
        local folderOK, folderExists = pcall(isfolder, profileFolder)
        if not folderOK then warn("[Config] " .. tostring(folderExists)); return false end
        if not folderExists then
            local made, err = Integration.tryStorage(makefolder, profileFolder)
            if not made then warn("[Config] " .. tostring(err)); return false end
        end
        local configCopy = getgenv().deepCopy(_G.Config)
        local savedPosCF = _G.Config.SavedPosition
        if savedPosCF then
            if typeof(savedPosCF) == "CFrame" then
                configCopy.SavedPosition = { x = savedPosCF.X, y = savedPosCF.Y, z = savedPosCF.Z }
            elseif type(savedPosCF) == "table" and (savedPosCF.x or savedPosCF.X) then
                configCopy.SavedPosition = {
                    x = savedPosCF.x or savedPosCF.X,
                    y = savedPosCF.y or savedPosCF.Y,
                    z = savedPosCF.z or savedPosCF.Z
                }
            else
                configCopy.SavedPosition = nil
            end
        else
            configCopy.SavedPosition = nil
        end
        local data = {
            Config = configCopy,
            Var = {}
        }
        -- Do not persist live process state. Var remains empty for format compatibility.
        if not Integration.validateProfile(data) then
            warn("[Config] Settings contain invalid or oversized data")
            return false
        end
        local HttpService = game:GetService("HttpService")
        local success, result = pcall(function()
            return HttpService:JSONEncode(data)
        end)
        if success and type(result) == "string" and #result <= 1048576 then
            local written, err = Integration.tryStorage(writefile, profileFolder .. configName .. ".json", result)
            if written then
                getgenv().currentConfigFile = configName
                getgenv().lastSaveTime = os.time()
                getgenv().totalSaves = (getgenv().totalSaves or 0) + 1
                print("[Config] Saved config successfully to " .. configName)
                return true
            end
            warn("[Config] Save failed: " .. tostring(err))
        else
            warn("[Config] Encoding failed or profile exceeded size limit")
        end
        return false
    end
    local listOK, files = pcall(function()
        if type(isfolder) == "function" and type(listfiles) == "function" and isfolder(profileFolder) then
            return listfiles(profileFolder)
        end
    end)
    if listOK and type(files) == "table" then
        getgenv().savedConfigsList = Integration.listProfiles(files, false)
        -- Never load old profiles or teleport automatically at startup.
    end

    local InitExclusive = getMod("Exclusive")

    local InitShop = getMod("Shop")

    local InitAutos = getMod("Autos")

    local InitAreaTP = getMod("AreaTP")

    do
        local patchedUI = {}
        local function patchUI(obj)
            if type(obj) ~= "table" or patchedUI[obj] then return obj end
            patchedUI[obj] = true
            if not obj.AddSeperator then
                obj.AddSeperator = function() end
            end
            if not obj.AddSeparator then
                obj.AddSeparator = function() end
            end
            if obj.AddSection then
                local oldAddSection = obj.AddSection
                obj.AddSection = function(self, ...)
                    local newSec = oldAddSection(self, ...)
                    if newSec then patchUI(newSec) end
                    return newSec
                end
            end
            if obj.AddParagraph then
                local oldAddPara = obj.AddParagraph
                obj.AddParagraph = function(self, ...)
                    local para = oldAddPara(self, ...)
                    if para and not para.SetDesc then
                        para.SetDesc = function(s, text)
                            if s.Set then pcall(function() s:Set({Content = text}) end) end
                        end
                    end
                    return para
                end
            end
            return obj
        end
        getgenv().Info = patchUI(Info)
        getgenv().FishingTab = patchUI(FishingTab)
        getgenv().ShopTab = patchUI(ShopTab)
        getgenv().Exclusive = patchUI(Exclusive)
        getgenv().AutosTab = patchUI(AutosTab)
        getgenv().AreaTab = patchUI(AreaTab)
        getgenv().EspTab = patchUI(EspTab)
        getgenv().Misc = patchUI(Misc)
        getgenv().SettingsTab = patchUI(SettingsTab)
        patchUI(ExclusiveSection)
        patchUI(AutoSaveSection)
        patchUI(NPCSection)
        patchUI(BallonSection)
        patchUI(EspCharacterSection)
        patchUI(EspEventSection)
        getgenv().startAutoClaimMulti = function()
            local targetItems = {"Lunar Thread", "Starfall Totem", "Cosmic Relic", "Meteoric"}
            local function searchForItems(parent, depth)
                if depth > 10 then return false end
                local itemsClaimed = false
                for _, child in ipairs(parent:GetChildren()) do
                    if not _G.Config.AutoClaimMulti then return false end
                    for _, itemName in ipairs(targetItems) do
                        if child.Name == itemName then
                            local prompt = nil
                            local targetPosition = nil
                            local center = child:FindFirstChild("Center")
                            if center then
                                for _, centerChild in ipairs(center:GetChildren()) do
                                    if centerChild:IsA("ProximityPrompt") and centerChild.Enabled then
                                        prompt = centerChild
                                        break
                                    end
                                end
                            end
                            if not prompt then
                                for _, itemChild in ipairs(child:GetChildren()) do
                                    if itemChild:IsA("ProximityPrompt") and itemChild.Enabled then
                                        prompt = itemChild
                                        break
                                    end
                                end
                            end
                            if child:IsA("BasePart") then
                                targetPosition = child.CFrame
                            elseif child:IsA("Model") and child.PrimaryPart then
                                targetPosition = child.PrimaryPart.CFrame
                            elseif child:IsA("Model") then
                                for _, modelChild in ipairs(child:GetChildren()) do
                                    if modelChild:IsA("BasePart") then
                                        targetPosition = modelChild.CFrame
                                        break
                                    end
                                end
                            end
                            if prompt and targetPosition then
                                local player = game.Players.LocalPlayer
                                local char = player.Character
                                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                                if hrp then
                                    print("Teleporting to claim " .. itemName .. "...")
                                    hrp.CFrame = targetPosition + Vector3.new(0, 3, 0)
                                    task.wait(0.5)
                                    local claimAttempts = 0
                                    while _G.Config.AutoClaimMulti and prompt and prompt.Parent and prompt.Enabled and claimAttempts < 10 do
                                        pcall(function()
                                            fireproximityprompt(prompt)
                                        end)
                                        task.wait(0.2)
                                        claimAttempts = claimAttempts + 1
                                    end
                                    if not prompt.Enabled then
                                        print("Successfully claimed " .. itemName .. "!")
                                        itemsClaimed = true
                                    end
                                    task.wait(0.5)
                                end
                            end
                        end
                    end
                    if child:IsA("Folder") or child:IsA("Model") or child.Name == "StarCrater" or child.Name == "Root" then
                        if searchForItems(child, depth + 1) then
                            itemsClaimed = true
                        end
                    end
                end
                return itemsClaimed
            end
            task.spawn(function()
                while _G.Config.AutoClaimMulti do
                    local player = game.Players.LocalPlayer
                    local char = player.Character
                    local hrp = char and char:FindFirstChild("HumanoidRootPart")
                    if hrp then
                        local oldCFrame = hrp.CFrame
                        local claimed = searchForItems(workspace, 0)
                        if _G.Config.AutoClaimMulti and claimed and hrp then
                            hrp.CFrame = oldCFrame
                            print("Returned to original position")
                        end
                        task.wait(2)
                    else
                        task.wait(2)
                    end
                end
            end)
        end
        initializeGroup("Exclusive", InitExclusive, ExclusiveSection, nil, AutoSaveSection, EspCharacterSection, EspEventSection, nil)
        initializeGroup("Shop", InitShop, ShopBait, ShopItem, ShopRod, Merlin)
        initializeGroup("Autos", InitAutos, nil, AutosQuest, AutosJack, AutosFavorit, AutosAppraise, AutoAppraise, AutoEnchant, nil, AutosSection, AuraSection, nil, nil)
        pcall(function()
            local shadyStatus = AutosQuest:AddParagraph({
                Title = "Shady Rod Requirements Status",
                Content = "Inactive"
            })
            local function updateParagraph(para, text)
                if not para then return end
                local ok = pcall(function()
                    para:Set({ Title = "Shady Rod Requirements Status", Content = text })
                end)
                if not ok then
                    pcall(function() para:Set(text) end)
                    pcall(function() para:SetText(text) end)
                    pcall(function() para:SetContent(text) end)
                    pcall(function()
                        if typeof(para) == "table" and para.Instance then
                            para = para.Instance
                        end
                        if typeof(para) == "Instance" then
                            local desc = para:FindFirstChild("ParagraphContent") or para:FindFirstChildWhichIsA("TextLabel")
                            if desc then desc.Text = text end
                        end
                    end)
                end
            end
            if AutoQuestShady then
                AutoQuestShady.StatusCallback = function(statusString)
                    updateParagraph(shadyStatus, statusString)
                end
                task.spawn(function()
                    task.wait(1)
                    pcall(function()
                        if AutoQuestShady.RefreshStatus then
                            AutoQuestShady.RefreshStatus("Ready (enable the toggle to begin)")
                        end
                    end)
                end)
            end
            AutosQuest:AddToggle({
                Title = "Auto Quest Shady Rod",
                Default = _G.Config.AutoQuestShady or false,
                Callback = function(value)
                    if AutoQuestShady then
                        AutoQuestShady(value)
                    end
                end
            })
            local bazaarStatus = AutosQuest:AddParagraph({
                Title = "Bazaar Quest Status",
                Content = "Checking..."
            })
            local function updateBazaarParagraph(text)
                if not bazaarStatus then return end
                local ok = pcall(function()
                    bazaarStatus:Set({ Title = "Bazaar Quest Status", Content = text })
                end)
                if not ok then
                    pcall(function() bazaarStatus:Set(text) end)
                    pcall(function() bazaarStatus:SetText(text) end)
                    pcall(function() bazaarStatus:SetContent(text) end)
                    pcall(function()
                        local para = bazaarStatus
                        if typeof(para) == "table" and para.Instance then para = para.Instance end
                        if typeof(para) == "Instance" then
                            local desc = para:FindFirstChild("ParagraphContent") or para:FindFirstChildWhichIsA("TextLabel")
                            if desc then desc.Text = text end
                        end
                    end)
                end
            end
            if AutoQuestShady then
                AutoQuestShady.BazaarCallback = function(statusStr)
                    updateBazaarParagraph(statusStr)
                end
                pcall(function()
                    if AutoQuestShady.GetBazaarStatus then
                        local bs = AutoQuestShady.GetBazaarStatus()
                        if bs then
                            local str = ""
                            if bs.BazaarUnlocked then
                                str = "✓ Bazaar Open\n✓ Quest 1 (3 Figures) COMPLETE\n✓ Quest 2 (Lighthouse) COMPLETE"
                            elseif bs.FindFiguresDone then
                                str = "✓ Quest 1 (3 Figures) COMPLETE\n✗ Quest 2 (Lighthouse) INCOMPLETE"
                            else
                                str = "✗ Quest 1 (3 Figures) INCOMPLETE\n✗ Quest 2 (Lighthouse) INCOMPLETE"
                            end
                            updateBazaarParagraph(str)
                        end
                    end
                end)
            end
            AutosQuest:AddButton({
                Title = "Force Open Bazaar Hatch",
                Callback = function()
                    pcall(function()
                        if AutoQuestShady and AutoQuestShady.ForceOpenHatch then
                            local opened = AutoQuestShady.ForceOpenHatch()
                            updateBazaarParagraph(opened
                                and "✓ Hatch opened (client-side)!"
                                or  "✗ Hatch not found (LighthouseHatch tag)")
                        end
                    end)
                end
            })
            AutosQuest:AddButton({
                Title = "Shady fishing spot",
                Callback = function()
                    pcall(function()
                        local char = game.Players.LocalPlayer.Character
                        local hrp = char and char:FindFirstChild("HumanoidRootPart")
                        if hrp then
                            hrp.CFrame = CFrame.new(-1067.4, 130.8, -1163.3)
                        end
                    end)
                end
            })
        end)
        initializeGroup("AreaTP", InitAreaTP, Main, SAVEPOSTION, NPCSection, BallonSection)
    end
    ExclusiveSection:AddButton({
        Title = "Save Config",
        Callback = function()
            if not (writefile and isfolder and makefolder) then
                warn("[Local Features] Local config storage unavailable")
                return
            end
            pcall(getgenv().saveConfig, getgenv().currentConfigFile)
        end
    })
    ExclusiveSection:AddToggle({
        Title = "Anti AFK",
        Default = (_G.Config and _G.Config.AntiAFK) ~= false,
        Callback = function(value)
            _G.Config.AntiAFK = value
            local LocalPlayer = game:GetService("Players").LocalPlayer
            getgenv().disabledAfkConnections = getgenv().disabledAfkConnections or {}
            if value then
                task.spawn(function()
                    for i = 1, 30 do
                        local found = false
                        pcall(function()
                            local conns = getconnections(LocalPlayer.Idled)
                            if #conns > 0 then
                                for _, conn in pairs(conns) do
                                    if conn.Disable then
                                        conn:Disable()
                                        table.insert(getgenv().disabledAfkConnections, conn)
                                    elseif conn.Disconnect then
                                        conn:Disconnect()
                                        table.insert(getgenv().disabledAfkConnections, conn)
                                    end
                                end
                                found = true
                            end
                        end)
                        if found then break end
                        task.wait(1)
                    end
                end)
            else
                for _, conn in ipairs(getgenv().disabledAfkConnections) do
                    pcall(function()
                        if conn.Enable then conn:Enable() end
                    end)
                end
                getgenv().disabledAfkConnections = {}
            end
        end
    })
    MiscPlayerSection:AddSlider({
        Title = "WalkSpeed",
        Min = 16,
        Max = 200,
        Default = 16,
        Callback = function(value)
            if WalkSpeed then WalkSpeed(value) end
        end
    })
    local freezeConn = nil
    local function SetFreezeCharacter(enabled)
        _G.Config.FreezeCharacter = enabled
        if enabled then
            if not freezeConn then
                freezeConn = game:GetService("RunService").Heartbeat:Connect(function()
                    if _G.Config and _G.Config.FreezeCharacter then
                        local char = game.Players.LocalPlayer.Character
                        local hrp = char and char:FindFirstChild("HumanoidRootPart")
                        if hrp then
                            hrp.Anchored = true
                            hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                            hrp.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
                        end
                    end
                end)
            end
        else
            if freezeConn then
                freezeConn:Disconnect()
                freezeConn = nil
            end
            local char = game.Players.LocalPlayer.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            if hrp then
                hrp.Anchored = false
            end
        end
    end
    if not getgenv()._freezeCharAddedConn then
        getgenv()._freezeCharAddedConn = game.Players.LocalPlayer.CharacterAdded:Connect(function(char)
            if _G.Config and _G.Config.FreezeCharacter then
                local hrp = char:WaitForChild("HumanoidRootPart", 5)
                if hrp then
                    hrp.Anchored = true
                end
            end
        end)
    end
    local _tInfJump = MiscPlayerSection:AddToggle({
        Title = "Infinity Jump",
        Default = _G.Config.InfinityJump or false,
        Callback = function(value)
            _G.Config.InfinityJump = value
            if WalkSpeed and WalkSpeed.SetInfJump then
                WalkSpeed.SetInfJump(value)
            end
        end
    })
    _regToggle(_tInfJump, "InfinityJump", function(v)
        _G.Config.InfinityJump = v
        if WalkSpeed and WalkSpeed.SetInfJump then
            WalkSpeed.SetInfJump(v)
        end
    end)
    local _tFreeze = MiscPlayerSection:AddToggle({
        Title = "Freeze Character",
        Default = _G.Config.FreezeCharacter or false,
        Callback = function(value)
            SetFreezeCharacter(value)
        end
    })
    _regToggle(_tFreeze, "FreezeCharacter", function(v)
        SetFreezeCharacter(v)
    end)
    MiscSection:AddSlider({
        Title = "WalkSpeed",
        Min = 16,
        Max = 200,
        Default = 16,
        Callback = function(value)
            local ws = getMod("WalkSpeed") or WalkSpeed
            if ws and ws.SetSpeed then
                ws.SetSpeed(value > 16, value)
            elseif ws then
                ws(value)
            end
        end
    })
    MiscSection:AddToggle({
        Title = "Infinite Jump",
        Default = false,
        Callback = function(value)
            local ws = getMod("WalkSpeed") or WalkSpeed
            if ws and ws.SetInfJump then
                ws.SetInfJump(value)
            end
        end
    })
    MiscSection:AddToggle({
        Title = "No Clip",
        Default = false,
        Callback = function(value)
            local ws = getMod("WalkSpeed") or WalkSpeed
            if ws and ws.SetNoClip then
                ws.SetNoClip(value)
            end
        end
    })
    MiscSection:AddToggle({
        Title = "Disable Oxygen",
        Default = false,
        Callback = function(value)
            if DisableOxygen then DisableOxygen(value) end
        end
    })
    MiscSection:AddToggle({
        Title = "Remove Fog",
        Default = _G.Config.RemoveFog or false,
        Callback = function(value)
            _G.Config.RemoveFog = value
            local MiscFeatures = getMod("MiscFeatures")
            if MiscFeatures and MiscFeatures.SetRemoveFog then
                MiscFeatures.SetRemoveFog(value)
            end
        end
    })
    MiscSection:AddToggle({
        Title = "Boost FPS / Optimize",
        Default = _G.Config.BoostFPS or false,
        Callback = function(value)
            _G.Config.BoostFPS = value
            local MiscFeatures = getMod("MiscFeatures")
            if MiscFeatures and MiscFeatures.SetBoostFPS then
                MiscFeatures.SetBoostFPS(value)
            end
        end
    })
    MiscSection:AddToggle({
        Title = "Black Screen (AFK Saver)",
        Default = _G.Config.BlackScreen or false,
        Callback = function(value)
            _G.Config.BlackScreen = value
            local MiscFeatures = getMod("MiscFeatures")
            if MiscFeatures and MiscFeatures.SetScreenSaver then
                MiscFeatures.SetScreenSaver(value, "Black")
            end
        end
    })
    MiscSection:AddToggle({
        Title = "White Screen (AFK Saver)",
        Default = _G.Config.WhiteScreen or false,
        Callback = function(value)
            _G.Config.WhiteScreen = value
            local MiscFeatures = getMod("MiscFeatures")
            if MiscFeatures and MiscFeatures.SetScreenSaver then
                MiscFeatures.SetScreenSaver(value, "White")
            end
        end
    })
    MiscSection:AddToggle({
        Title = "Low Graphics (Level 1)",
        Default = _G.Config.LowGraphics or false,
        Callback = function(value)
            _G.Config.LowGraphics = value
            pcall(function()
                local userSettings = UserSettings():GetService("UserGameSettings")
                if value then
                    userSettings.SavedQualityLevel = Enum.SavedQualityLevel.Level01
                else
                    userSettings.SavedQualityLevel = Enum.SavedQualityLevel.Automatic
                end
            end)
            pcall(function()
                if value then
                    settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
                else
                    settings().Rendering.QualityLevel = Enum.QualityLevel.Automatic
                end
            end)
        end
    })
    EspCharacterSection:AddToggle({
        Title = "ESP Player",
        Default = false,
        Callback = function(value)
            local espMod = getMod("ESP") or ESP
            if espMod then espMod("Players", value) end
        end
    })
    EspCharacterSection:AddToggle({
        Title = "ESP NPC",
        Default = false,
        Callback = function(value)
            local espMod = getMod("ESP") or ESP
            if espMod then espMod("NPCs", value) end
        end
    })
    EspCharacterSection:AddToggle({
        Title = "ESP Roaming Fish",
        Default = false,
        Callback = function(value)
            local espMod = getMod("ESP") or ESP
            if espMod then espMod("Roaming", value) end
        end
    })

    EspEventSection:AddToggle({
        Title = "ESP Hunt / Events (Megalodon, Kraken, etc.)",
        Default = false,
        Callback = function(value)
            local espMod = getMod("ESP") or ESP
            if espMod then espMod("Hunts", value) end
        end
    })
    EspEventSection:AddToggle({
        Title = "ESP Fishing Zones",
        Default = false,
        Callback = function(value)
            local espMod = getMod("ESP") or ESP
            if espMod then espMod("Zones", value) end
        end
    })
    EspEventSection:AddToggle({
        Title = "ESP All Fishing Zones",
        Default = false,
        Callback = function(value)
            local espMod = getMod("ESP") or ESP
            if espMod then espMod("ZonesAll", value) end
        end
    })
    EspEventSection:AddButton({
        Title = "Clear visual labels",
        Description = "Clear all ESP labels from the screen.",
        Callback = function()
            local espMod = getMod("ESP") or ESP
            if espMod and espMod.PurgeAll then
                espMod.PurgeAll()
            elseif espMod then
                espMod("Clear", true)
            end
        end
    })

    local serverSection = Info:AddSection("Servers", false)
    local clientFolder = root:FindFirstChild("Client")
    local serverPanelSource = clientFolder and clientFolder:FindFirstChild("ServerDirectoryPanel")
    if serverPanelSource then
        local loaded, panel = pcall(require, serverPanelSource)
        if loaded and type(panel)=="table" and type(panel.Attach)=="function" then
            local attached, controller = pcall(panel.Attach, serverSection)
            if attached then
                Window.Instance.Destroying:Connect(function() controller:Destroy() end)
            else
                serverSection:AddParagraph({Title="Server finder", Content=tostring(controller)})
            end
        else
            serverSection:AddParagraph({Title="Server finder", Content="Panel could not load."})
        end
    else
        serverSection:AddParagraph({Title="Server finder", Content="Client panel source is missing."})
    end

    local diagnosticSection = SettingsTab:AddSection("Diagnostics", false)
    local diagnosticParagraph = diagnosticSection:AddParagraph({Title = "Module status", Content = "Checking..."})
    local function refreshDiagnostics()
        local lines, ready, problems, total, unavailable = {}, 0, 0, 0, 0
        for name, entry in pairs(ModuleStatus) do
            total = total + 1
            if entry.state == "ready" then ready = ready + 1 end
            if entry.state == "unavailable" then
                unavailable = unavailable + 1
                lines[#lines + 1] = name .. ": unavailable"
            end
            if entry.state == "missing" or entry.state == "error" then
                problems = problems + 1
                lines[#lines + 1] = name .. ": " .. entry.state
            end
        end
        for name, state in pairs(GroupStatus) do lines[#lines + 1] = name .. ": " .. state end
        table.sort(lines)
        table.insert(lines, 1, tostring(ready) .. " of " .. tostring(total) .. " loaded; " .. tostring(unavailable) .. " unavailable; " .. tostring(problems) .. " reported problems.")
        diagnosticParagraph:SetContent(table.concat(lines, "\n"))
    end
    diagnosticSection:AddButton({Title = "Refresh status", Callback = refreshDiagnostics})
    refreshDiagnostics()
    getgenv().NewFishWindow = Window
    _G.NewFishWindow = Window
end
local guiOk, guiErr = pcall(setupGUI)
if not guiOk then
    session.state = "failed"
    warn("[PLY] Error setupGUI: " .. tostring(guiErr))
else
    session.state = "ready"
    print("[Local Features] Local GUI initialized")
end
