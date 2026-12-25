-- User-supplied deobfuscated source

local function geniter(f, s, c)
	if type(f) ~= "function" then
		local mt = getmetatable(f)

		if type(mt) == "table" and mt.__iter then
			f, s, c = mt.__iter(f)
		elseif type(f) == "table" then
			f, s, c = next, f, nil
		end
	end

	return function()
		local r = table.pack(f(s, c))

		if r[1] == nil then
			return false
		end

		c = r[1]

		return true, table.unpack(r, 1, r.n)
	end
end

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local connection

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
local function v14(p3)
	local v15 = p3:lower()

	return v15:find("crate") or v15:find("chest") or v15:find("totem")
end
local function v16(child)
	if not child then
		return
	end

	task.delay(0.01, function()
		if child then
			if child.Parent then
				pcall(function()
					if not v14(child.Name) then
						child:Destroy()
					end
				end)

				return
			end
		end
	end)
end
local function v17(p4)
	_G.Config.DeleteFishModel = p4

	local active = workspace:FindFirstChild("active")

	if p4 then
		if not active then
			return
		end

		for _, child in ipairs(active:GetChildren()) do
			v16(child)
		end

		if connection then
			connection:Disconnect()
		end

		connection = active.ChildAdded:Connect(v16)
	elseif connection then
		connection:Disconnect()
		connection = nil
	end
end
local function v21(p5)
	task.spawn(function()
		_G.Config.DeleteMap = p5

		if p5 then
			local HumanoidRootPart = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			local Position = HumanoidRootPart and HumanoidRootPart.Position or Vector3.new(0, 130, 0)

			if not workspace:FindFirstChild("AntiFallBaseplate") then
				local Part = Instance.new("Part")

				Part.Name = "AntiFallBaseplate"
				Part.Size = Vector3.new(100000, 4, 100000)
				Part.Position = Vector3.new(Position.X, Position.Y - 3.2, Position.Z)
				Part.Anchored = true
				Part.CanCollide = true
				Part.Transparency = 0.5
				Part.Material = Enum.Material.SmoothPlastic
				Part.BrickColor = BrickColor.new("Shamrock")
				Part.Parent = workspace
			end

			local world = workspace:FindFirstChild("world")

			if world then
				local map = world:FindFirstChild("map")

				if map then
					for _, child in ipairs(map:GetChildren()) do
						pcall(function()
							child:Destroy()
						end)
					end
				end

				for _, v in ipairs({
					"nature",
					"props",
					"decorations",
					"structures",
					"islands"
				}) do
					local v31 = world:FindFirstChild(v)

					if v31 then
						pcall(function()
							v31:Destroy()
						end)
					end
				end
			end

			if not _G.__antiVoidRunning then
				_G.__antiVoidRunning = true
				task.spawn(function()
					while _G.Config.DeleteMap do
						task.wait(1)
						pcall(function()
							local Character = LocalPlayer.Character
							local HumanoidRootPart2 = Character

							HumanoidRootPart2 = HumanoidRootPart2 and Character:FindFirstChild("HumanoidRootPart")

							local AntiFallBaseplate = workspace:FindFirstChild("AntiFallBaseplate")

							if not HumanoidRootPart2 or not AntiFallBaseplate or not (HumanoidRootPart2.Position.Y < AntiFallBaseplate.Position.Y - 20) then
								return
							end

							HumanoidRootPart2.AssemblyLinearVelocity = Vector3.zero
							HumanoidRootPart2.CFrame = CFrame.new(HumanoidRootPart2.Position.X, AntiFallBaseplate.Position.Y + 4, HumanoidRootPart2.Position.Z)
						end)
					end

					_G.__antiVoidRunning = false
				end)
			end
		elseif workspace:FindFirstChild("AntiFallBaseplate") then
			pcall(function()
				workspace.AntiFallBaseplate:Destroy()
			end)
		end
	end)
end
local function v35(p6)
	task.spawn(function()
		_G.Config.DeletePlayer = p6

		if p6 then
			local v36, v37, v38 = pairs(workspace:GetChildren())

			for _, v in v36, v37, v38 do
				if v:IsA("Model") and v:FindFirstChild("Humanoid") and v ~= LocalPlayer.Character then
					pcall(function()
						v:Destroy()
					end)
				end
			end

			local v41, v42, v43 = pairs(Players:GetPlayers())
			local v44 = geniter(v41, v42, v43)
			local exitTo
			local v46

			while true do
				local v47 = table.pack(v44())

				if not v47[1] then
					break
				end

				v46 = v47[3]

				if v46 ~= LocalPlayer and v46.Character then
					exitTo = 1

					break
				end
			end

			if exitTo == 1 then
				local exitTo2

				repeat
					pcall(function()
						v46.Character:Destroy()
					end)
					exitTo2 = nil

					while true do
						local v49 = table.pack(v44())

						if not v49[1] then
							break
						end

						v46 = v49[3]

						if v46 ~= LocalPlayer and v46.Character then
							exitTo2 = 1

							break
						end
					end
				until exitTo2 ~= 1
			end
		end
	end)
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
	DeleteFishModel = v17,
	DeleteAllMap = v21,
	DeleteAllCharacters = v35
}
