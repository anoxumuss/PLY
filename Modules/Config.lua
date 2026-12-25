local ConfigModule = {}

ConfigModule.ConfigFolder = "NewFishLocalConfigs/"
ConfigModule.CurrentConfigFile = "Default"

_G.Config = {
    ['Farm Fish'] = false,
    AutoCast = false,
    InstantCast = false,
    AntiAFK = false,
    LowGraphics = false,
    SelectedNightTotems = {},
    SelectedDayTotems = {},
    AutoReel = false,
    InstantReel = true,
    BobberDepth = 10,
    AutoPerfectCatch = false,
    perfectCatchEnabled = 0,
    PerfectCatchChance = 0,
    perfectCastEnabled = 0,
    selectedZone = "None",
    BreakStreakEnabled = true,
    BreakStreakCount = 100,
    BreakStreakCurrent = 0,
    ShakeDelay = 0.26,
    AutoHopCosmic = false,
    selectedZoneADS = false,
    AutoSellOnHeld = false,
    isFishing = false,
    equipRod = false,
    playerDetectionEnabled = false,
    isEquipRpd = false,
    AutoSell = false,
    AutoSellInterval = 3,
    AutoClaimMulti = false,
    InfinityJump = false,
    FreezeCharacter = false,
    AutoShake = false,
    AutoFavorite = false,
    RemoveUIFisch = false,
    ReelMode = "Super Instant",
    InfSundial = false,
    SavedPosition = nil,
    AutoTeleportOnLoad = false,
    SelectedDayTotem = "",
    SelectedNightTotem = "",
    AutoTotemToggle = false,
    AutoTotemRunning = false,
    TotemSummoned = false,
    TotemLock = false,
    LastCycle = "",
    AutoPurchaseIfNone = false,
    AutoStorageRarities = {},
    AutoStorageInterval = 60,
    AutoStorageEnabled = false,
    AutoSellEvents = {},
    DeleteAnimation = false,
    FishNotificationEnabled = false,
    AutoPotionEnabled = false,
    SelectedPotions = {},
    AutoPurchasePotion = true,
    PotionCooldowns = {},
    AutoPotionRunning = false,
    AutoSellStorage = false,
    AutoBuyAllRods = false,
    AutoGetClover = false,
    AutoConsumeClover = false,
    CloverHopServer = false,
    SelectedFishFood = "Kelp",
    AutoBuyFood = false,
    AutoActivateFood = false,
    AutoBuySlot = false,
    SelectedFishesForAquarium = {},
    AutoAddFish = false,
    AutoHopUptime = false,
    SelectedEgg = "All",
    AutoCollectEgg = false,
    AutoSellShady = false,
    AutoClaimAquarium = false,
    AutoQuestShady = false,
    AutoOpenBait = false,
    NoActionSafe = false,
    AutoNukeEnabled = false,
    DeleteFishModel = false,
    DeletePlayer = false,
    AutoEquipBait = false,
    AutoMetronome = false,
    AutoLullaby = false,
    LullabyMode = "Rage (100 Hits)",
    LullabyHitCount = 100,
    LullabyMissCount = 0,
    AutoCraftBattery = false,
}

_G.__var = {
    reelConnection = nil,
    autoReelEnabled = true,
    perfectCatchEnabled = 0,
    perfectCastEnabled = 0,
    DelayTimeFaster = 0.1,
    isReeling = false,
    AutoSnapEnabled = false,
    SnapRelics = {},
    SnapRarity = {},
    SnapTarget = "",
    SnapMutations = {},
    Hunting_Enabled = false,
    Hunting_Target = nil,
    SnapTargetManual = "",
    savedPosition = nil,
    barSize = 1,
    Notif5Counter = 0,
    lastSkipTime = os.time()
}

-- One profile service, installed by Main after the local UI is initialized.
-- Keep legacy module method names so callers use the same validated format.
local Integration = require(script.Parent.Parent:FindFirstChild("Integration"))
local function environment()
    if type(getgenv) == "function" then
        local ok, value = pcall(getgenv)
        if ok and type(value) == "table" then return value end
    end
    return _G
end
ConfigModule.DeepCopy = Integration.copyJSON
function ConfigModule.SaveConfig(configName)
    local env = environment()
    local candidate = configName
    if candidate == nil then
        candidate = env.currentConfigFile
        if candidate == nil then candidate = ConfigModule.CurrentConfigFile end
    end
    local name = Integration.profileName(candidate)
    if not name or type(env.saveConfig) ~= "function" then return false end
    local ok, saved = pcall(env.saveConfig, name)
    if ok and saved == true then ConfigModule.CurrentConfigFile = name; return true end
    return false
end
function ConfigModule.LoadConfig(configName)
    local env = environment()
    local candidate = configName
    if candidate == nil then
        candidate = env.currentConfigFile
        if candidate == nil then candidate = ConfigModule.CurrentConfigFile end
    end
    local name = Integration.profileName(candidate)
    if not name or type(env.loadConfig) ~= "function" then return false end
    local ok, loaded = pcall(env.loadConfig, name, false)
    if ok and loaded == true then ConfigModule.CurrentConfigFile = name; return true end
    return false
end
return ConfigModule
