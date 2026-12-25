local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local previousLocation = nil
local teleportData = {}
local function SafeTP(char, targetCFrame)
    if not char or not targetCFrame then return end
    pcall(function()
        local hrp = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hrp then
            hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
            hrp.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
            if hum then hum:ChangeState(Enum.HumanoidStateType.Running) end
            char:PivotTo(targetCFrame)
            task.wait(0.02)
            hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
        end
    end)
end
local function getTpSpots()
    teleportData = {}
    local world = workspace:FindFirstChild("world")
    local spawns = world and world:FindFirstChild("spawns")
    local TpSpotsFolder = spawns and spawns:FindFirstChild("TpSpots")
    if not TpSpotsFolder then
        return {"None"}
    end
    local spots = {}
    for _, spot in pairs(TpSpotsFolder:GetChildren()) do
        if spot:IsA("Part") or spot:IsA("CFrameValue") then
            table.insert(spots, spot.Name)
            if spot:IsA("Part") then
                teleportData[spot.Name] = spot.CFrame
            elseif spot:IsA("CFrameValue") then
                teleportData[spot.Name] = spot.Value
            end
        end
    end
    table.sort(spots)
    table.insert(spots, 1, "None")
    return spots
end
local function teleportTo(areaName)
    local Character = LocalPlayer.Character
    if not Character then return end
    local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
    if not HumanoidRootPart then return end
    if areaName == "None" and previousLocation then
        SafeTP(Character, previousLocation)
        return
    end
    local targetCFrame = teleportData[areaName]
    if targetCFrame then
        previousLocation = HumanoidRootPart.CFrame
        SafeTP(Character, targetCFrame)
    end
end
local function teleportToCoords(x, y, z)
    local char = LocalPlayer.Character
    if char then
        SafeTP(char, CFrame.new(x, y, z))
    end
end
local function GetTpSpotList()
    return getTpSpots()
end
return {
    TeleportTo = teleportTo,
    TeleportToCoords = teleportToCoords,
    GetTpSpotList = GetTpSpotList,
    SafeTP = SafeTP,
}