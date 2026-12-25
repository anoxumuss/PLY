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
    if years > 0 then
        if months > 0 then return years .. " Tahun " .. months .. " Bulan" end
        return years .. " Tahun"
    elseif months > 0 then
        return months .. " Bulan " .. days .. " Hari"
    elseif days > 0 then
        return days .. " Hari " .. hours .. " Jam " .. mins .. " Mnt"
    elseif hours > 0 then
        return hours .. " Jam " .. mins .. " Mnt"
    else
        return mins .. " Mnt"
    end
end
return Utils