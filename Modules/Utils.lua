local Utils = {}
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
return Utils
