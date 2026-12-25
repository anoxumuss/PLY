-- User-supplied deobfuscated source

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local function v7()
	local Value = workspace.PlayerStats[LocalPlayer.Name].T[LocalPlayer.Name].Stats.rod.Value

	if Value and Value ~= "" then
		local v9 = LocalPlayer:WaitForChild("Backpack"):FindFirstChild(Value)

		if v9 then
			local Character = LocalPlayer.Character
			local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

			if Humanoid then
				Humanoid:EquipTool(v9)
			end
		end
	end
end
local function v12(p1)
	_G.Config.isEquipRpd = p1

	if p1 then
		task.spawn(function()
			while _G.Config.isEquipRpd do
				v7()
				task.wait(0.1)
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
