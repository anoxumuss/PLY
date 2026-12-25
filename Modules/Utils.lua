local Utils = {}

-- The character has one equipped-tool slot. A queued opening may delay the
-- next cast, but must never interrupt an existing cast or block its updates.
local toolOwner, waiting, nextTurn = nil, nil, 0
function Utils.BaitToolBusy()
    return toolOwner ~= nil
end
function Utils.BaitTurnPending()
    return waiting ~= nil or toolOwner ~= nil
end
local function catchActive(player, character)
    if _G.IsReeling or character:GetAttribute("Reeling") then return true end
    local gui=player:FindFirstChild("PlayerGui")
    local reel=gui and gui:FindFirstChild("reel")
    local shake=gui and gui:FindFirstChild("shakeui")
    if (reel and reel.Enabled) or (shake and shake.Enabled) then return true end
    local tool=character:FindFirstChildOfClass("Tool")
    return tool and (tool:FindFirstChild("bobber") or tool:FindFirstChild("Bobber"))
end
function Utils.WithBaitTurn(player, character, valid, run)
    if waiting or toolOwner or os.clock()<nextTurn then return false,"busy" end
    local ticket={}
    waiting=ticket
    local function allowed()
        return player.Character==character and valid()
    end
    local function safe()
        return allowed() and not catchActive(player,character)
    end
    local ok,result=pcall(function()
        while allowed() do
            if (not Utils.CastActive or not Utils.CastActive()) and safe() then
                toolOwner=ticket
                waiting=nil
                return run(safe)
            end
            task.wait(.05)
        end
        return false
    end)
    if waiting==ticket then waiting=nil end
    if toolOwner==ticket then
        toolOwner=nil
        -- Let the rod regain the slot before accepting another request.
        nextTurn=os.clock()+.5
    end
    if not ok then warn("[PLY] Bait tool cleanup: "..tostring(result));return false,"error" end
    return result==true
end

-- Catalogs may contain named entries, array entries, or both.
function Utils.CatalogNames(entries)
    local names, seen = {}, {}
    if type(entries) ~= "table" then return names end
    for key,entry in pairs(entries) do
        local name = key
        if type(key) ~= "string" or key:find("Template",1,true) or key:find("__",1,true) then
            name = type(entry)=="table" and entry.Name or entry
        end
        if type(name)=="string" and name:find("%S") and not seen[name] then
            seen[name]=true
            names[#names+1]=name
        end
    end
    return names
end
function Utils.DetectExecutor()
    return "Local"
end
-- Copy data graphs, including cycles and shared references. A plain copy is
-- intentional: protected or executable metatables are not transported.
function Utils.DeepCopy(original)
    if type(original) ~= "table" then return original end
    local seen, pending = {}, {original}
    seen[original] = {}
    local function copyValue(value)
        if type(value) ~= "table" then return value end
        if not seen[value] then
            seen[value] = {}
            pending[#pending + 1] = value
        end
        return seen[value]
    end
    local i = 1
    while i <= #pending do
        local source = pending[i]
        local target = seen[source]
        for key, value in next, source do
            target[copyValue(key)] = copyValue(value)
        end
        i = i + 1
    end
    return seen[original]
end
function Utils.FormatSeconds(secs)
    local ok, num = pcall(function() return tonumber(secs) end)
    if not ok or type(num) ~= "number" or num ~= num or num == math.huge or num == -math.huge or num <= 0 then return "Expired" end
    num = math.floor(num)
    local years = 0
    if num >= 31536000 then
        years = math.floor(num / 31536000)
        num = num - (years * 31536000)
    end
    local months = 0
    if num >= 2592000 then
        months = math.floor(num / 2592000)
        num = num - (months * 2592000)
    end
    local days = 0
    if num >= 86400 then
        days = math.floor(num / 86400)
        num = num - (days * 86400)
    end
    local hours = 0
    if num >= 3600 then
        hours = math.floor(num / 3600)
        num = num - (hours * 3600)
    end
    local mins = 0
    if num >= 60 then
        mins = math.floor(num / 60)
        num = num - (mins * 60)
    end
    local function unit(value, singular)
        return tostring(value) .. " " .. singular .. (value == 1 and "" or "s")
    end
    if years > 0 then
        if months > 0 then return unit(years, "year") .. " " .. unit(months, "month") end
        return unit(years, "year")
    elseif months > 0 then
        return unit(months, "month") .. " " .. unit(days, "day")
    elseif days > 0 then
        return unit(days, "day") .. " " .. unit(hours, "hour") .. " " .. unit(mins, "minute")
    elseif hours > 0 then
        return unit(hours, "hour") .. " " .. unit(mins, "minute")
    elseif mins > 0 then
        return unit(mins, "minute")
    else
        return unit(num, "second")
    end
end
-- Prompt-host positions in the supplied place snapshot. These are display
-- anchors, not safe landing points or guarantees that a vendor is available.
local shopAnchors = {
    ["Basic Diving Gear"] = {369.17,132.51,249.74},
    ["Fast Rod"] = {447.18,148.23,220.19},
    ["Lucky Rod"] = {446.09,148.25,222.16},
    ["Flimsy Rod"] = {471.11,148.36,229.64},
    ["Carbon Rod"] = {454.08,150.59,225.33},
    ["Training Rod"] = {457.69,148.36,230.41},
    ["Plastic Rod"] = {454.43,148.17,229.17},
    GPS = {517.90,149.22,284.86},
    ["Clearcast Totem"] = {701.54,250.64,304.08},
    ["Crab Cage"] = {475.41,150.63,230.39},
    ["Bait Crate"] = {372.80,135.96,281.57},
    ["Long Rod"] = {485.70,171.66,145.75},
    ["Fish Radar"] = {365.75,134.50,274.11},
}
function Utils.ShopAnchor(name)
    local p = shopAnchors[name]
    if p then return Vector3.new(p[1],p[2],p[3]) end
end

-- Match whole labels. A model-hosted prompt belongs to that model, not
-- the first arbitrary part of a larger shop or a similarly named tool.
function Utils.ShopDisplay(world, player, name)
    if type(name) ~= "string" or name == "" then return nil, nil end
    local folder = world and world:FindFirstChild("interactables")
    local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
    if not folder or not root then return nil, nil end
    local best, prompt, nearest
    local key = name:lower()
    for _, obj in ipairs(folder:GetDescendants()) do
        if obj:IsA("ProximityPrompt") and obj.Enabled and obj.Parent then
            local node = obj.Parent
            local label = (obj.ObjectText or ""):lower()
            local match = label == key and label ~= "???"
            if label == "" then
                while node and node ~= folder do
                    if node.Name:lower() == key then match = true; break end
                    node = node.Parent
                end
            end
            if match and (obj.Name == "PromptTemplate" or (obj.Parent.Name or ""):lower() == key and obj.Parent.Parent == folder) then
                local host = obj.Parent
                if host:IsA("Attachment") then host = host.Parent end
                if host and host:IsA("Model") then
                    host = host.PrimaryPart or host:FindFirstChild("handle") or host:FindFirstChildWhichIsA("BasePart",true)
                end
                if host and host:IsA("BasePart") and host:IsDescendantOf(folder) then
                    local d = (root.Position - host.Position).Magnitude
                    if not nearest or d < nearest then best, prompt, nearest = host, obj, d end
                end
            end
        end
    end
    return best, prompt
end
-- Published locations are navigation hints only. Do not feed them into
-- ShopAnchor: an island entrance is not proof that an item is on sale.
local guideLocations = {
    ["Advanced Diving Gear"] = {-787,133,-3104, "Vendor", "Desolate Deep buoy"},
    ["Advanced Glider"] = {19939,1142,5544, "Vendor", "Northern Summit tent"},
    ["Aurora Rod"] = {-110,-515,1040, "Area", "Vertigo • Synth during aurora"},
    ["Aurora Totem"] = {-1808,-135,-3285, "Vendor", "Brine Pool cave"},
    ["Avalanche Rod"] = {19771,415,5415, "Vendor", "Overgrowth camp"},
    ["Avalanche Totem"] = {19708,467,6058, "Vendor", "Northern Summit ledge"},
    ["Blizzard Totem"] = {20147,743,5805, "Vendor", "Northern Summit ledge"},
    ["Challenger's Rod"] = {740,-3350,-1530, "Area", "Challenger's Deep • follow tunnel to Ice Fishing Cave"},
    ["Champions Rod"] = {-4277,-606,1838, "Vendor", "Atlantis lobby"},
    ["Conception Conch"] = {-110,-515,1040, "Area", "Vertigo • Synth"},
    ["Coral Geode"] = {-1645,-210,-2855, "Vendor", "Desolate Deep"},
    ["Daybreaker Rod"] = {-4781,138,-1378, "Area", "Scoria Reach • continue to Ashbrook Town"},
    ["Depthseeker Rod"] = {-4224,-606,1821, "Vendor", "Atlantis innkeeper"},
    ["Destiny Rod"] = {980,130,-1230, "Vendor", "The Arch • Caleia"},
    ["Eclipse Totem"] = {5967,274,839, "Vendor", "Ancient Isle cave"},
    ["Enchant Relic"] = {-931,223,-987, "Vendor", "Sunstone Island • Merlin"},
    ["Firefly Rod"] = {657,133.6,-1623, "Area", "Castaway Cliffs dock"},
    ["Flippers"] = {-990,-245,-2695, "Vendor", "Desolate Deep merchant"},
    ["Fortune Rod"] = {-1515,140,765, "Vendor", "Roslit blacksmith"},
    ["Frog Rod"] = {2540,129,-763, "Vendor", "Mushgrove lily pad"},
    ["Fungal Rod"] = {2601,132,-730, "Quest", "Mushgrove • Agaric"},
    ["Glider"] = {-1710,150,728, "Vendor", "Roslit campfire near Ashe"},
    ["Great Rod of Oscar"] = {499,-70,4107, "Area", "Oscar's Locker chamber • quest required"},
    ["Heaven's Rod"] = {19984,914,5403, "Area", "Summit cave entrance • puzzle required"},
    ["Kings Rod"] = {1375,-805,-300, "Vendor", "Keepers Altar ledge"},
    ["Magma Rod"] = {-1850,165,160, "Quest", "Roslit volcano • Orc"},
    ["Magnet Rod"] = {-195,130,1930, "Vendor", "Terrapin shipwright"},
    ["Meteor Totem"] = {-1945,275,230, "Vendor", "Roslit volcano summit"},
    ["Nocturnal Rod"] = {-110,-515,1040, "Area", "Vertigo • Synth"},
    ["Phoenix Rod"] = {5970.6,272.8,852.3, "Vendor", "Ancient Isle cave"},
    ["Poseidon Rod"] = {-4086,-559,895, "Vendor", "Poseidon temple • trial required"},
    ["Quality Bait Crate"] = {-177,144,1933, "Vendor", "Terrapin Island"},
    ["Rapid Rod"] = {-1515,140,765, "Vendor", "Roslit blacksmith"},
    ["Reinforced Rod"] = {-990,-245,-2695, "Vendor", "Desolate Deep merchant"},
    ["Rod of the Depths"] = {1689.9,-902.4,1437.7, "Vendor", "Depths maze platform • puzzle required"},
    ["Rod of the Zenith"] = {-13625,-11035,355, "Vendor", "Abyssal Zenith"},
    ["Ruinous Oath"] = {-1040,-330,-4895, "Vendor", "Crimson Cavern"},
    ["Scurvy Rod"] = {-2825,215,1517, "Vendor", "Forsaken Shores • Jack Marrow"},
    ["Shady Rod"] = {693,134,320, "Area", "Shady Bazaar entrance • unlock required"},
    ["Smokescreen Totem"] = {2790,140,-626, "Vendor", "Mushgrove"},
    ["Steady Rod"] = {-1515,140,765, "Vendor", "Roslit blacksmith"},
    ["Stone Rod"] = {5500,143,-316, "Vendor", "Ancient Isle crates"},
    ["Sundial Totem"] = {-1215,195,-1041, "Vendor", "Sunstone cave"},
    ["Super Flippers"] = {-990,-245,-2695, "Vendor", "Desolate Deep merchant"},
    ["Tempest Totem"] = {36,135,1946, "Vendor", "Terrapin cave"},
    ["Tidebreaker"] = {-1301,-232,-3007, "Vendor", "Desolate Pocket merchant"},
    ["Trident Rod"] = {-1475,-225,-2389, "Vendor", "Trident Temple • puzzle required"},
    ["Tropical Bait Crate"] = {-932,131,-1109, "Area", "Sunstone Island dock"},
    ["Volcanic Rod"] = {-3343,-2028,4076, "Area", "Volcanic Vents • main cavern"},
    ["Wildflower Rod"] = {-200,130,1925, "Area", "Terrapin Island dock"},
    ["Windset Totem"] = {2845,180,2700, "Vendor", "Snowcap cave"},
    ["Zeus Rod"] = {-4272,-629,2665, "Vendor", "Zeus trial room • trial required"},
}
local otherLocations = {
    ["Bloop Cosmetic Crate"] = "Fishing or loot",
    ["Brick Rod"] = "Puzzle reward",
    ["Carbon Crate"] = "Fishing or loot",
    ["Carrot"] = "No fixed vendor verified",
    ["Common Crate"] = "Fishing or loot",
    ["Cosmic Relic"] = "Fishing or loot",
    ["Exalted Relic"] = "Fishing or loot",
    ["Festive Bait Crate"] = "Event availability",
    ["Firework"] = "Travelling merchant",
    ["Fish Barrel"] = "Fishing or loot",
    ["Haunted Rod"] = "Event availability",
    ["Kraken Hunt Totem"] = "Rotating stock",
    ["Lucid Rod"] = "Crafting",
    ["Megalodon Hunt Totem"] = "Rotating stock",
    ["Midas Rod"] = "Travelling merchant",
    ["Mythical Rod"] = "Travelling merchant",
    ["Precision Rod"] = "Crafting",
    ["Relic Rod"] = "Event availability",
    ["Scylla Hunt Totem"] = "Rotating stock",
    ["Shiny Totem"] = "No fixed vendor verified",
    ["Sparkling Totem"] = "No fixed vendor verified",
    ["Starfall Totem"] = "No fixed vendor verified",
    ["Sunken Rod"] = "Treasure chests",
    ["The Depths Key"] = "Fishing or loot",
    ["The Lost Rod"] = "Crafting",
    ["Volcanic Geode"] = "Travelling merchant",
    ["Voyager Rod"] = "Crafting",
    ["Wisdom Rod"] = "Crafting",
}
function Utils.ShopGuide(name)
    local p = guideLocations[name]
    if not p then return nil, nil, otherLocations[name] or "No fixed vendor verified" end
    return Vector3.new(p[1],p[2],p[3]), p[4], p[5]
end

function Utils.ShopLanding(scene, character, point)
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = {character}
    params.RespectCanCollide = true
    for _, offset in ipairs({{3,0},{-3,0},{0,3},{0,-3},{0,0}}) do
        local origin = point + Vector3.new(offset[1], 5, offset[2])
        local ground = scene:Raycast(origin, Vector3.new(0,-16,0), params)
        if ground and ground.Normal.Y >= .72 and ground.Material ~= Enum.Material.Water then
            local start = ground.Position + Vector3.new(0,.25,0)
            if not scene:Raycast(start, Vector3.new(0,6,0), params) then
                return ground.Position + Vector3.new(0,3.5,0)
            end
        end
    end
end
return Utils
