-- User-supplied deobfuscated source

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = game:GetService("Players").LocalPlayer
local t1 = {
	["Flimsy Rod"] = {
		pos = Vector3.new(464.1, 150.5, 230.5),
		price = 0,
		island = "Moosewood",
		npc = "Marc"
	},
	["Training Rod"] = {
		pos = Vector3.new(465, 150, 235),
		price = 300,
		island = "Moosewood",
		npc = "Marc"
	},
	["Plastic Rod"] = {
		pos = Vector3.new(454.2, 150.5, 207.1),
		price = 900,
		island = "Moosewood",
		npc = "Marc"
	},
	["Carbon Rod"] = {
		pos = Vector3.new(450.5, 150.5, 214.6),
		price = 2000,
		island = "Moosewood",
		npc = "Marc"
	},
	["Fast Rod"] = {
		pos = Vector3.new(458, 150.5, 218),
		price = 4500,
		island = "Moosewood",
		npc = "Marc"
	},
	["Lucky Rod"] = {
		pos = Vector3.new(446.8, 150.5, 222),
		price = 5250,
		island = "Moosewood",
		npc = "Marc"
	},
	["Long Rod"] = {
		pos = Vector3.new(480, 150, 250),
		price = 4500,
		island = "Moosewood (Hill)",
		npc = "Pierre"
	},
	["Mythical Rod"] = {
		pos = Vector3.new(389.5, 134.2, 305.8),
		price = 55000,
		island = "Moosewood",
		npc = "Travelling Merchant"
	},
	["Midas Rod"] = {
		pos = Vector3.new(389.5, 134.2, 305.8),
		price = 190000,
		island = "Moosewood",
		npc = "Travelling Merchant"
	},
	["Steady Rod"] = {
		pos = Vector3.new(-1480, 132, 715),
		price = 7000,
		island = "Roslit Bay",
		npc = "Alfie"
	},
	["Fortune Rod"] = {
		pos = Vector3.new(-1508, 141, 750),
		price = 11000,
		island = "Roslit Bay",
		npc = "Alfie"
	},
	["Rapid Rod"] = {
		pos = Vector3.new(-1475, 132, 720),
		price = 12000,
		island = "Roslit Bay",
		npc = "Alfie"
	},
	["Magma Rod"] = {
		pos = Vector3.new(-1930, 165, 310),
		price = 0,
		island = "Roslit Volcano",
		npc = "Orc Quest"
	},
	["Phoenix Rod"] = {
		pos = Vector3.new(-1930, 165, 310),
		price = 45000,
		island = "Roslit Volcano",
		npc = "Volcano Altar"
	},
	["Shady Rod"] = {
		pos = Vector3.new(-1067.4, 130.8, -1163.3),
		price = 0,
		island = "Roslit Hamlet",
		npc = "Shady Guy"
	},
	["Magnet Rod"] = {
		pos = Vector3.new(-185, 134, 1940),
		price = 15000,
		island = "Terrapin Island",
		npc = "Shop Stand"
	},
	["Wildflower Rod"] = {
		pos = Vector3.new(-185, 134, 1940),
		price = 25000,
		island = "Terrapin Island",
		npc = "Flower Stand"
	},
	["The Lost Rod"] = {
		pos = Vector3.new(-935, 132, -1125),
		price = 50000,
		island = "Sunstone Island",
		npc = "Lost Explorer"
	},
	["Great Rod of Oscar"] = {
		pos = Vector3.new(2625, 135, 2370),
		price = 2500000,
		island = "Snowcap Island",
		npc = "Spike Vault"
	},
	["Scurvy Rod"] = {
		pos = Vector3.new(-2830, 214, 1510),
		price = 50000,
		island = "Forsaken Shores",
		npc = "Skull Cave"
	},
	["Reinforced Rod"] = {
		pos = Vector3.new(-1650, -215, -2850),
		price = 20000,
		island = "The Desolate Deep",
		npc = "Deep Merchant"
	},
	["Trident Rod"] = {
		pos = Vector3.new(-1485, -225, -2200),
		price = 150000,
		island = "The Desolate Deep",
		npc = "Trident Temple"
	},
	["Brick Rod"] = {
		pos = Vector3.new(-1650, -215, -2850),
		price = 13337,
		island = "The Desolate Deep",
		npc = "Secret Elevator"
	},
	["Nocturnal Rod"] = {
		pos = Vector3.new(-115, -515, 1070),
		price = 11000,
		island = "Vertigo",
		npc = "Synth"
	},
	["Aurora Rod"] = {
		pos = Vector3.new(-115, -515, 1070),
		price = 90000,
		island = "Vertigo",
		npc = "Synth (Aurora Event)"
	},
	["Haunted Rod"] = {
		pos = Vector3.new(-115, -515, 1070),
		price = 30000,
		island = "Vertigo",
		npc = "Ghost Stand"
	},
	["Destiny Rod"] = {
		pos = Vector3.new(985.2, 142.5, -1220),
		price = 190000,
		island = "The Arch",
		npc = "Cery (70% Bestiary)"
	},
	["Kings Rod"] = {
		pos = Vector3.new(1296.06, -802.01, -299.01),
		price = 120000,
		island = "Keepers Altar",
		npc = "Keeper Altar"
	},
	["Depthseeker Rod"] = {
		pos = Vector3.new(-4319.76, -603.71, 1716.2),
		price = 40000,
		island = "Atlantis",
		npc = "Atlantis Merchant"
	},
	["Champions Rod"] = {
		pos = Vector3.new(-4350, -603.71, 1730),
		price = 90000,
		island = "Atlantis",
		npc = "Inn Keeper"
	},
	["Stone Rod"] = {
		pos = Vector3.new(5965.37, 258.97, 223.25),
		price = 3000,
		island = "Ancient Isle",
		npc = "Pirate NPC"
	},
	["Relic Rod"] = {
		pos = Vector3.new(5740, 135, 420),
		price = 8000,
		island = "Archaeological Site",
		npc = "Relic Stand"
	},
	["Precision Rod"] = {
		pos = Vector3.new(-3163.59, -753.32, 1860.06),
		price = 0,
		island = "Ancient Archives",
		npc = "Crafting Altar"
	},
	["Wisdom Rod"] = {
		pos = Vector3.new(-3163.59, -753.32, 1860.06),
		price = 0,
		island = "Ancient Archives",
		npc = "Crafting Altar"
	},
	["Voyager Rod"] = {
		pos = Vector3.new(-3163.59, -753.32, 1860.06),
		price = 0,
		island = "Ancient Archives",
		npc = "Crafting Altar"
	},
	["Fungal Rod"] = {
		pos = Vector3.new(2791, 140, -623),
		price = 0,
		island = "Mushgrove Swamp",
		npc = "Agaric NPC"
	},
	["Frog Rod"] = {
		pos = Vector3.new(2791, 140, -623),
		price = 12000,
		island = "Mushgrove Swamp",
		npc = "Mushgrove Stand"
	},
	["Heaven's Rod"] = {
		pos = Vector3.new(19980, 916, 5384),
		price = 1750000,
		island = "Northern Summit",
		npc = "Glacial Vault"
	},
	["Avalanche Rod"] = {
		pos = Vector3.new(20147, 743, 5805),
		price = 35000,
		island = "Northern Expedition",
		npc = "Overgrowth Cave"
	},
	["Rod of the Zenith"] = {
		pos = Vector3.new(-13810, -11541, 106.92),
		price = 250000,
		island = "Abyssal Zenith",
		npc = "Zenith Altar"
	},
	["Ruinous Oath"] = {
		pos = Vector3.new(-998.65, -335.17, -4886.02),
		price = 5000000,
		island = "Crimson Cavern",
		npc = "Crimson Vault"
	},
	["Firefly Rod"] = {
		pos = Vector3.new(690, 135, -1693),
		price = 9500,
		island = "Castaway Cliffs",
		npc = "Castaway Stand"
	},
	["Daybreaker Rod"] = {
		pos = Vector3.new(-5160, 137.99, -1452.02),
		price = 750000,
		island = "Ashbrook Town",
		npc = "Ashbrook Merchant"
	},
	["Volcanic Rod"] = {
		pos = Vector3.new(-3136.28, -2010.89, 4056.85),
		price = 150000,
		island = "Volcanic Vents",
		npc = "Vents Center"
	},
	["Poseidon Rod"] = {
		pos = Vector3.new(-4319.76, -603.71, 1716.2),
		price = 450000,
		island = "Atlantis",
		npc = "Poseidon Temple"
	},
	["Zeus Rod"] = {
		pos = Vector3.new(-4319.76, -603.71, 1716.2),
		price = 500000,
		island = "Atlantis",
		npc = "Zeus Trial Room"
	},
	["Lucid Rod"] = {
		pos = Vector3.new(-3163.59, -753.32, 1860.06),
		price = 80000,
		island = "Ancient Archives",
		npc = "Crafting Altar"
	},
	["Sunken Rod"] = {
		pos = Vector3.new(-2500, -280, 1500),
		price = 0,
		island = "Sunken Ship",
		npc = "Treasure Chest"
	},
	["Rod of the Depths"] = {
		pos = Vector3.new(732.13, -3363.06, -1628.91),
		price = 750000,
		island = "Challenger's Deep",
		npc = "Depths Serpent"
	},
	["Challenger's Rod"] = {
		pos = Vector3.new(732.13, -3363.06, -1628.91),
		price = 2500000,
		island = "Challenger's Deep",
		npc = "Depths Merchant"
	}
}
local t2 = {}

for k, v in pairs(t1) do
	t2[k] = v.pos
end

local t3 = {}
local ok, result = pcall(function()
	return require(ReplicatedStorage:WaitForChild("shared"):WaitForChild("modules"):WaitForChild("library"):WaitForChild("rods"))
end)

if ok and result then
	local Rods = result.Rods or result

	if typeof(Rods) == "table" then
		for k in pairs(Rods) do
			table.insert(t3, k)
		end
	end
end

for k in pairs(t1) do
	if not table.find(t3, k) then
		table.insert(t3, k)
	end
end

table.sort(t3)

local function v13()
	local ok2, result2 = pcall(function()
		return require(ReplicatedStorage.client.legacyControllers.CurrencyController):Get()
	end)

	if ok2 and typeof(result2) == "number" then
		return result2
	end

	local leaderstats = LocalPlayer:FindFirstChild("leaderstats")

	if leaderstats then
		local exitTo
		local v18

		for _, child in ipairs(leaderstats:GetChildren()) do
			if child:IsA("ValueBase") then
				if child.Name == "C$" then
					v18 = child
					exitTo = 1

					break
				end

				if child.Name:lower():find("coin") then
					v18 = child
					exitTo = 1

					break
				elseif child.Name:lower():find("money") then
					v18 = child
					exitTo = 1

					break
				end
			end
		end

		if exitTo == 1 then
			local v21 = tonumber(v18.Value) or 0

			return v21
		end
	end

	return -1
end
local function v22(p1)
	if not p1 then
		return false
	end

	local v23 = p1:gsub("%s*Rod%s*$", ""):lower()
	local v24 = p1:lower()
	local Backpack = LocalPlayer:FindFirstChild("Backpack")
	local Character = LocalPlayer.Character

	if Backpack then
		for _, child in ipairs(Backpack:GetChildren()) do
			local v29 = child.Name:lower()

			if v29 == v24 or v29:find(v23, 1, true) then
				return true
			end
		end
	end

	if Character then
		for _, child in ipairs(Character:GetChildren()) do
			if child:IsA("Tool") then
				local v32 = child.Name:lower()

				if v32 == v24 then
					return true
				end

				if not v32:find(v23, 1, true) then
					continue
				end

				return true
			end
		end
	end

	local ok2, result2 = pcall(function()
		return require(ReplicatedStorage.client.legacyControllers.DataController)
	end)

	if ok2 and result2 and result2.InventoryReplicator then
		pcall(function()
			local v35 = result2.InventoryReplicator:TryIndex({ "Inventory" })

			if typeof(v35) == "table" then
				for _, v in pairs(v35) do
					if v and v.name then
						if v.name:lower() == v24 then
							return true
						end

						if v.name:lower():find(v23, 1, true) then
							return true
						end
					end
				end
			end
		end)
	end

	return false
end
local function v38(p2)
	if not p2 then
		return nil, nil
	end

	local v39 = p2:lower()
	local v40 = p2:gsub("%s*Rod%s*$", ""):lower()
	local t4 = {
		workspace:FindFirstChild("world") and workspace.world:FindFirstChild("interactables"),
		workspace:FindFirstChild("world"),
		workspace
	}

	for _, v in ipairs(t4) do
		if v then
			local v44 = v:FindFirstChild(p2) or v:FindFirstChild(v40)

			if v44 then
				local ProximityPrompt = v44:FindFirstChildWhichIsA("ProximityPrompt", true)
				local isBasePart = v44:IsA("BasePart") and v44 or v44:FindFirstChildWhichIsA("BasePart", true) or ProximityPrompt and ProximityPrompt.Parent

				if isBasePart then
					return isBasePart, ProximityPrompt
				end
			end

			for _, descendant in ipairs(v:GetDescendants()) do
				if descendant:IsA("ProximityPrompt") then
					local v49 = descendant.Parent and descendant.Parent.Name:lower() or ""
					local v50 = descendant.ObjectText and descendant.ObjectText:lower() or ""

					if v49:find(v39, 1, true) or v50:find(v39, 1, true) or v49:find(v40, 1, true) or v50:find(v40, 1, true) then
						return descendant.Parent:IsA("BasePart") and descendant.Parent or descendant.Parent:FindFirstChildWhichIsA("BasePart") or descendant.Parent, descendant
					end
				end
			end
		end
	end

	return nil, nil
end
local function v51()
        local gui = LocalPlayer:FindFirstChild("PlayerGui")
        local overlay = gui and gui:FindFirstChild("over")
        if overlay and (overlay:FindFirstChild("prompt") or overlay:FindFirstChild("rodprompt")) then return end
	pcall(function()
		local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")
		local over = PlayerGui and PlayerGui:FindFirstChild("over")

		if over then
			local prompt = over:FindFirstChild("prompt") or over:FindFirstChild("rodprompt")

			if prompt then
                    -- A pending game confirmation belongs to the game.
                    -- Do not cancel it or destroy it when a purchase is unconfirmed.
                    return
                end
		end

		local Lighting = game:GetService("Lighting")
		local uiblur = Lighting:FindFirstChild("uiblur")
		local uicc = Lighting:FindFirstChild("uicc")

		if uiblur then
			uiblur.Size = 0
		end

		if uicc then
			uicc.Brightness = 0
			uicc.Saturation = 0
			uicc.TintColor = Color3.fromRGB(255, 255, 255)
		end

		if workspace.CurrentCamera and workspace.CurrentCamera.FieldOfView < 70 then
			workspace.CurrentCamera.FieldOfView = 70
		end
	end)
end
local function v59(p3)
	if not p3 then
		return
	end

	local prompt = ReplicatedStorage:FindFirstChild("events") and ReplicatedStorage.events:FindFirstChild("prompt")
	local v61 = t1[p3]
	local price = v61 and v61.price or 1000
	local v63, v64 = v38(p3)

	if v64 then
		if fireproximityprompt then
			fireproximityprompt(v64)
		elseif v64.InputHoldBegin then
			v64:InputHoldBegin()
			task.wait(v64.HoldDuration or 0.1)
			v64:InputHoldEnd()
		end
	elseif firesignal and prompt then
		firesignal(prompt.OnClientEvent, p3, price, "Rod", nil, v63)
	end
end
local function v65(p4)
	local events = ReplicatedStorage:FindFirstChild("events")
	local purchase = events and events:FindFirstChild("purchase")

	if purchase then
		pcall(function()
			local v68 = v38(p4)

			purchase:FireServer(p4, "Rod", v68, 1)
		end)
	end
end
local function v70(p5)
	local Character = LocalPlayer.Character
	local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

	if not HumanoidRootPart then
		return false, "Character not found"
	end

	local CFrame_ = HumanoidRootPart.CFrame

	if v22(p5) then
		return false, "You already own " .. tostring(p5)
	end

	local v74 = t1[p5]
	local pos = v74 and v74.pos or t2[p5]

	if not pos then
		local v76 = v38(p5)

		if v76 then
			pos = v76:IsA("BasePart") and v76.Position or v76:GetPivot().Position
		end
	end

	if not pos then
		v65(p5)

		return false, "No location found for " .. tostring(p5)
	end

	pcall(function()
		LocalPlayer:RequestStreamAroundAsync(pos)
	end)
	HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
	HumanoidRootPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
	Character:PivotTo(CFrame.new(pos + Vector3.new(0, 3, 0)))
	task.wait(0.2)
	HumanoidRootPart.Anchored = true

	local n1 = 0
	local v79, v80

	while true do
		task.wait(0.15)
		n1 += 0.15
		v79, v80 = v38(p5)

		if v79 then
			break
		elseif v80 or not (n1 < 3.5) then
			break
		end
	end

	local v81, rodprompt, confirm, n2, exitTo4, PlayerGui, exitTo6, over, exitTo5

	if v79 then
		local Position = v79:IsA("BasePart") and v79.Position or v79:GetPivot().Position

		Character:PivotTo(CFrame.lookAt(Position + Vector3.new(0, 1.5, 3), Position))
		task.wait(0.2)
		v81 = v13()

		if v80 then
			if fireproximityprompt then
				fireproximityprompt(v80)
				task.wait(0.1)

				local n3 = 0.1
				local v92 = LocalPlayer
				local FindFirstChild = LocalPlayer.FindFirstChild
				local s1 = "PlayerGui"
				local exitTo

				while true do
					if FindFirstChild(v92, s1) then
						exitTo = 1

						break
					end

					if not (n3 < 2) then
						break
					end

					task.wait(0.1)
					n3 += 0.1
					v92 = LocalPlayer
					FindFirstChild = LocalPlayer.FindFirstChild
				end

				if exitTo == 1 then
					local exitTo3

					while true do
						local over2 = LocalPlayer.PlayerGui:FindFirstChild("over")
						local exitTo2

						while true do
							rodprompt = over2 and (over2:FindFirstChild("rodprompt") or over2:FindFirstChild("prompt"))

							if rodprompt then
								exitTo2 = 1

								break
							end

							if n3 < 2 then
								task.wait(0.1)
								n3 += 0.1
								over2 = LocalPlayer:FindFirstChild("PlayerGui")

								if over2 then
									exitTo2 = 2

									break
								end

								continue
							end

							break
						end

						if exitTo2 == 1 then
							exitTo3 = 1

							break
						elseif exitTo2 == 2 then
							continue
						end

						break
					end

					if exitTo3 == 1 then
						confirm = rodprompt:FindFirstChild("confirm")

						if firesignal and confirm and confirm:IsA("GuiButton") then
							pcall(function()
								firesignal(confirm.Activated)
							end)
						elseif firesignal and confirm and confirm:IsA("GuiButton") then
							pcall(function()
								firesignal(confirm.MouseButton1Click)
							end)
						end
					end
				end
			elseif v80.InputHoldBegin then
				v80:InputHoldBegin()

				local wait = task.wait
				local HoldDuration = v80.HoldDuration or 0.1

				wait(HoldDuration)
				v80:InputHoldEnd()
				n2 = 0
				exitTo4 = nil

				while n2 < 2 do
					task.wait(0.1)
					n2 += 0.1
					PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")

					if PlayerGui then
						exitTo4 = 1

						break
					end
				end

				if exitTo4 == 1 then
					exitTo6 = nil

					while true do
						over = LocalPlayer.PlayerGui:FindFirstChild("over")
						exitTo5 = nil

						while true do
							rodprompt = over and (over:FindFirstChild("rodprompt") or over:FindFirstChild("prompt"))

							if rodprompt then
								exitTo5 = 1

								break
							end

							if n2 < 2 then
								task.wait(0.1)
								n2 += 0.1
								over = LocalPlayer:FindFirstChild("PlayerGui")

								if over then
									exitTo5 = 2

									break
								end

								continue
							end

							break
						end

						if exitTo5 == 1 then
							exitTo6 = 1

							break
						elseif exitTo5 == 2 then
							continue
						end

						break
					end

					if exitTo6 == 1 then
						confirm = rodprompt:FindFirstChild("confirm")

						if firesignal and confirm and confirm:IsA("GuiButton") then
							pcall(function()
								firesignal(confirm.Activated)
							end)
						elseif firesignal and confirm and confirm:IsA("GuiButton") then
							pcall(function()
								firesignal(confirm.MouseButton1Click)
							end)
						end
					end
				end
			else
				n2 = 0
				exitTo4 = nil

				while n2 < 2 do
					task.wait(0.1)
					n2 += 0.1
					PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")

					if PlayerGui then
						exitTo4 = 1

						break
					end
				end

				if exitTo4 == 1 then
					exitTo6 = nil

					while true do
						over = LocalPlayer.PlayerGui:FindFirstChild("over")
						exitTo5 = nil

						while true do
							rodprompt = over and (over:FindFirstChild("rodprompt") or over:FindFirstChild("prompt"))

							if rodprompt then
								exitTo5 = 1

								break
							end

							if n2 < 2 then
								task.wait(0.1)
								n2 += 0.1
								over = LocalPlayer:FindFirstChild("PlayerGui")

								if over then
									exitTo5 = 2

									break
								end

								continue
							end

							break
						end

						if exitTo5 == 1 then
							exitTo6 = 1

							break
						elseif exitTo5 == 2 then
							continue
						end

						break
					end

					if exitTo6 == 1 then
						confirm = rodprompt:FindFirstChild("confirm")

						if firesignal and confirm and confirm:IsA("GuiButton") then
							pcall(function()
								firesignal(confirm.Activated)
							end)
						elseif firesignal and confirm and confirm:IsA("GuiButton") then
							pcall(function()
								firesignal(confirm.MouseButton1Click)
							end)
						end
					end
				end
			end
		end
	else
		v81 = v13()

		if v80 then
			if fireproximityprompt then
				fireproximityprompt(v80)
				n2 = 0
				exitTo4 = nil

				while n2 < 2 do
					task.wait(0.1)
					n2 += 0.1
					PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")

					if PlayerGui then
						exitTo4 = 1

						break
					end
				end

				if exitTo4 == 1 then
					exitTo6 = nil

					while true do
						over = LocalPlayer.PlayerGui:FindFirstChild("over")
						exitTo5 = nil

						while true do
							rodprompt = over and (over:FindFirstChild("rodprompt") or over:FindFirstChild("prompt"))

							if rodprompt then
								exitTo5 = 1

								break
							end

							if n2 < 2 then
								task.wait(0.1)
								n2 += 0.1
								over = LocalPlayer:FindFirstChild("PlayerGui")

								if over then
									exitTo5 = 2

									break
								end

								continue
							end

							break
						end

						if exitTo5 == 1 then
							exitTo6 = 1

							break
						elseif exitTo5 == 2 then
							continue
						end

						break
					end

					if exitTo6 == 1 then
						confirm = rodprompt:FindFirstChild("confirm")

						if firesignal and confirm and confirm:IsA("GuiButton") then
							pcall(function()
								firesignal(confirm.Activated)
							end)
						elseif firesignal and confirm and confirm:IsA("GuiButton") then
							pcall(function()
								firesignal(confirm.MouseButton1Click)
							end)
						end
					end
				end
			elseif v80.InputHoldBegin then
				v80:InputHoldBegin()
				task.wait(v80.HoldDuration or 0.1)
				v80:InputHoldEnd()
				n2 = 0
				exitTo4 = nil

				while n2 < 2 do
					task.wait(0.1)
					n2 += 0.1
					PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")

					if PlayerGui then
						exitTo4 = 1

						break
					end
				end

				if exitTo4 == 1 then
					exitTo6 = nil

					while true do
						over = LocalPlayer.PlayerGui:FindFirstChild("over")
						exitTo5 = nil

						while true do
							rodprompt = over and (over:FindFirstChild("rodprompt") or over:FindFirstChild("prompt"))

							if rodprompt then
								exitTo5 = 1

								break
							end

							if n2 < 2 then
								task.wait(0.1)
								n2 += 0.1
								over = LocalPlayer:FindFirstChild("PlayerGui")

								if over then
									exitTo5 = 2

									break
								end

								continue
							end

							break
						end

						if exitTo5 == 1 then
							exitTo6 = 1

							break
						elseif exitTo5 == 2 then
							continue
						end

						break
					end

					if exitTo6 == 1 then
						confirm = rodprompt:FindFirstChild("confirm")

						if firesignal and confirm and confirm:IsA("GuiButton") then
							pcall(function()
								firesignal(confirm.Activated)
							end)
						elseif firesignal and confirm and confirm:IsA("GuiButton") then
							pcall(function()
								firesignal(confirm.MouseButton1Click)
							end)
						end
					end
				end
			else
				n2 = 0
				exitTo4 = nil

				while n2 < 2 do
					task.wait(0.1)
					n2 += 0.1

					if LocalPlayer:FindFirstChild("PlayerGui") then
						exitTo4 = 1

						break
					end
				end

				if exitTo4 == 1 then
					exitTo6 = nil

					while true do
						over = LocalPlayer.PlayerGui:FindFirstChild("over")
						exitTo5 = nil

						while true do
							rodprompt = over and (over:FindFirstChild("rodprompt") or over:FindFirstChild("prompt"))

							if rodprompt then
								exitTo5 = 1

								break
							end

							if n2 < 2 then
								task.wait(0.1)
								n2 += 0.1
								over = LocalPlayer:FindFirstChild("PlayerGui")

								if over then
									exitTo5 = 2

									break
								end

								continue
							end

							break
						end

						if exitTo5 == 1 then
							exitTo6 = 1

							break
						elseif exitTo5 == 2 then
							continue
						end

						break
					end

					if exitTo6 == 1 then
						confirm = rodprompt:FindFirstChild("confirm")

						if firesignal and confirm and confirm:IsA("GuiButton") then
							pcall(function()
								firesignal(confirm.Activated)
							end)
						elseif firesignal and confirm and confirm:IsA("GuiButton") then
							pcall(function()
								firesignal(confirm.MouseButton1Click)
							end)
						end
					end
				end
			end
		end
	end

	pcall(function()
		local events = ReplicatedStorage:FindFirstChild("events")
		local purchase = events and events:FindFirstChild("purchase")

		if purchase then
			purchase:FireServer(p5, "Rod", v79, 1)
		end
	end)
    local deadline = os.clock() + 5
    repeat
        task.wait(0.1)
    until v22(p5) or (v81 ~= -1 and v13() ~= -1 and v13() < v81) or os.clock() >= deadline

	local v103 = v13()
	local v104 = false

	if v81 == -1 or v103 == -1 or not (v103 < v81) then
		if v22(p5) then
			v104 = true
		end
	else
		v104 = true
	end

	v51()
	HumanoidRootPart.Anchored = false
	task.wait(0.1)
	Character:PivotTo(CFrame_)

	local v105 = v104
	local v106 = v104 and "Successfully bought " .. p5 or "Purchase attempted for " .. p5

	return v105, v106
end

local rodWorkerRunning=false
return {
	BuyRod = v65,
	BuyRodTP = v70,
	OpenPrompt = v59,
    StartLoop = function()
        if rodWorkerRunning then return end
        if not _G.Config or not _G.Config.AutoBuyAllRods then return end
        rodWorkerRunning=true
        task.spawn(function()
            local ok,err=xpcall(function()
			while _G.Config do
				if not _G.Config.AutoBuyAllRods then
					break
				end

				pcall(function()
					for _, v in ipairs(t3) do
						if not _G.Config or not _G.Config.AutoBuyAllRods then
							break
						end

						if not v22(v) then
							v70(v)
							task.wait(1.5)
						end
					end
				end)
				task.wait(2)
			end
            end,function(err)return tostring(err)end)
            rodWorkerRunning=false
            if not ok then warn("[PLY Rods] "..err)end
        end)
    end,
	GetRodList = function()
		return t3
	end,
	GetRodData = function(p6)
		return t1[p6]
	end,
	PlayerOwnsRod = v22,
	ROD_DATA = t1,
	ROD_LOCATIONS = t2
}
