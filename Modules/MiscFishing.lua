-- User-supplied deobfuscated source

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local tools = _G.getMod("Utils")
local rodGeneration=0
local function v7()
    if tools.BaitToolBusy() then return end
    local stats=workspace:FindFirstChild("PlayerStats")
    local data=stats and stats:FindFirstChild(LocalPlayer.Name)
    local folder=data and data:FindFirstChild("T")
    local entry=folder and folder:FindFirstChild(LocalPlayer.Name)
    local values=entry and entry:FindFirstChild("Stats")
    local rod=values and values:FindFirstChild("rod")
    local name=rod and rod.Value
    local pack=LocalPlayer:FindFirstChild("Backpack")
    local char=LocalPlayer.Character
    if not pack or not char or type(name)~="string" or name=="" then return end
    local tool=pack:FindFirstChild(name)
    local hum=char:FindFirstChildOfClass("Humanoid")
    if tool and tool:IsA("Tool") and hum then hum:EquipTool(tool) end
end
local function v12(enabled)
    _G.Config.isEquipRpd = enabled
    rodGeneration=rodGeneration+1
    local token=rodGeneration
    if enabled then
        task.spawn(function()
            while token==rodGeneration and _G.Config and _G.Config.isEquipRpd do
                pcall(v7)
                task.wait(.1)
            end
        end)
    end
end
local function v13(p2)
	if not _G.Config then
		_G.Config = {}
	end

	_G.Config.AutoMetronome = p2
	_G.Config.AutoLullaby = p2
end
task.spawn(function()
	local LocalPlayer2 = game.Players.LocalPlayer

	local function v51()
		local PlayerGui = LocalPlayer2:WaitForChild("PlayerGui", 10)

		if not PlayerGui then
			return
		end

		local hud = PlayerGui:WaitForChild("hud", 10)

		if not hud then
			return
		end

		local safezone = hud:WaitForChild("safezone", 5)

		if not safezone then
			return
		end

		local coins = safezone:WaitForChild("coins", 5)

		if not coins then
			return
		end

		if safezone:FindFirstChild("ShadyCoinGui") then
			return
		end

		local clone = coins:Clone()

		clone.Name = "ShadyCoinGui"

		for _, descendant in ipairs(clone:GetDescendants()) do
			if descendant:IsA("LocalScript") or descendant:IsA("Script") then
				descendant:Destroy()
			end
		end

		if not safezone:FindFirstChildOfClass("UIListLayout") then
			clone.Position = UDim2.new(coins.Position.X.Scale, coins.Position.X.Offset, coins.Position.Y.Scale, coins.Position.Y.Offset - 85)
		end

		clone.Parent = safezone

		local icon = clone:FindFirstChild("icon")

		if icon then
			icon:Destroy()
		end

		local fishBG = clone:FindFirstChild("fishBG")

		if fishBG then
			fishBG:Destroy()
		end

		local isTextLabel = clone:IsA("TextLabel") and clone or clone:FindFirstChild("TextLabel") or clone:FindFirstChildOfClass("TextLabel")

		if not isTextLabel then
			return
		end

		if isTextLabel ~= clone then
			isTextLabel.Position = UDim2.new(0, 0, 0, 0)
			isTextLabel.Size = UDim2.new(1, 0, 1, 0)
		end

		isTextLabel.TextXAlignment = Enum.TextXAlignment.Right
		isTextLabel.TextColor3 = Color3.fromRGB(185, 125, 130)

		local function v62()
			pcall(function()
				local PlayerStats = workspace:FindFirstChild("PlayerStats")

				if not PlayerStats then
					return
				end

				local LocalPlayer2Name = PlayerStats:FindFirstChild(LocalPlayer2.Name)

				if not LocalPlayer2Name then
					return
				end

				local T = LocalPlayer2Name:FindFirstChild("T")

				if not T then
					return
				end

				local LocalPlayer2Name2 = T:FindFirstChild(LocalPlayer2.Name)

				if not LocalPlayer2Name2 then
					return
				end

				local LocalCurrencies = LocalPlayer2Name2:FindFirstChild("LocalCurrencies")

				if not LocalCurrencies then
					return
				end

				local ShadyScrip = LocalCurrencies:FindFirstChild("Shady Scrip")

				if ShadyScrip then
					isTextLabel.Text = tostring(ShadyScrip.Value):reverse():gsub("%d%d%d", "%1,"):reverse():gsub("^,", "") .. " S$"
				else
					isTextLabel.Text = "0 S$"
				end
			end)
		end

		task.spawn(function()
			while isTextLabel and isTextLabel.Parent do
				v62()
				task.wait(1)
			end
		end)
	end

	v51()
	LocalPlayer2.CharacterAdded:Connect(function()
		task.wait(2)
		v51()
	end)
end)

return {
	AutoEquipRod = v12,
	AutoPasifLullaby = v13,
}
