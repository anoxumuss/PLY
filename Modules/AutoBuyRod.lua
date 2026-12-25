-- User-supplied deobfuscated source

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = game:GetService("Players").LocalPlayer
local t1 = {
	["Flimsy Rod"] = {
		price = 0,
		island = "Moosewood",
		npc = "Marc"
	},
	["Training Rod"] = {
		price = 300,
		island = "Moosewood",
		npc = "Marc"
	},
	["Plastic Rod"] = {
		price = 900,
		island = "Moosewood",
		npc = "Marc"
	},
	["Carbon Rod"] = {
		price = 2000,
		island = "Moosewood",
		npc = "Marc"
	},
	["Fast Rod"] = {
		price = 4500,
		island = "Moosewood",
		npc = "Marc"
	},
	["Lucky Rod"] = {
		price = 5250,
		island = "Moosewood",
		npc = "Marc"
	},
	["Long Rod"] = {
		price = 4500,
		island = "Moosewood (Hill)",
		npc = "Pierre"
	},
	["Mythical Rod"] = {
		price = 55000,
		island = "Moosewood",
		npc = "Travelling Merchant"
	},
	["Midas Rod"] = {
		price = 190000,
		island = "Moosewood",
		npc = "Travelling Merchant"
	},
	["Steady Rod"] = {
		price = 7000,
		island = "Roslit Bay",
		npc = "Alfie"
	},
	["Fortune Rod"] = {
		price = 11000,
		island = "Roslit Bay",
		npc = "Alfie"
	},
	["Rapid Rod"] = {
		price = 12000,
		island = "Roslit Bay",
		npc = "Alfie"
	},
	["Magma Rod"] = {
		price = 0,
		island = "Roslit Volcano",
		npc = "Orc Quest"
	},
	["Phoenix Rod"] = {
		price = 45000,
		island = "Roslit Volcano",
		npc = "Volcano Altar"
	},
	["Shady Rod"] = {
		price = 0,
		island = "Roslit Hamlet",
		npc = "Shady Guy"
	},
	["Magnet Rod"] = {
		price = 15000,
		island = "Terrapin Island",
		npc = "Shop Stand"
	},
	["Wildflower Rod"] = {
		price = 25000,
		island = "Terrapin Island",
		npc = "Flower Stand"
	},
	["The Lost Rod"] = {
		price = 50000,
		island = "Sunstone Island",
		npc = "Lost Explorer"
	},
	["Great Rod of Oscar"] = {
		price = 2500000,
		island = "Snowcap Island",
		npc = "Spike Vault"
	},
	["Scurvy Rod"] = {
		price = 50000,
		island = "Forsaken Shores",
		npc = "Skull Cave"
	},
	["Reinforced Rod"] = {
		price = 20000,
		island = "The Desolate Deep",
		npc = "Deep Merchant"
	},
	["Trident Rod"] = {
		price = 150000,
		island = "The Desolate Deep",
		npc = "Trident Temple"
	},
	["Brick Rod"] = {
		price = 13337,
		island = "The Desolate Deep",
		npc = "Secret Elevator"
	},
	["Nocturnal Rod"] = {
		price = 11000,
		island = "Vertigo",
		npc = "Synth"
	},
	["Aurora Rod"] = {
		price = 90000,
		island = "Vertigo",
		npc = "Synth (Aurora Event)"
	},
	["Haunted Rod"] = {
		price = 30000,
		island = "Vertigo",
		npc = "Ghost Stand"
	},
	["Destiny Rod"] = {
		price = 190000,
		island = "The Arch",
		npc = "Cery (70% Bestiary)"
	},
	["Kings Rod"] = {
		price = 120000,
		island = "Keepers Altar",
		npc = "Keeper Altar"
	},
	["Depthseeker Rod"] = {
		price = 40000,
		island = "Atlantis",
		npc = "Atlantis Merchant"
	},
	["Champions Rod"] = {
		price = 90000,
		island = "Atlantis",
		npc = "Inn Keeper"
	},
	["Stone Rod"] = {
		price = 3000,
		island = "Ancient Isle",
		npc = "Pirate NPC"
	},
	["Relic Rod"] = {
		price = 8000,
		island = "Archaeological Site",
		npc = "Relic Stand"
	},
	["Precision Rod"] = {
		price = 0,
		island = "Ancient Archives",
		npc = "Crafting Altar"
	},
	["Wisdom Rod"] = {
		price = 0,
		island = "Ancient Archives",
		npc = "Crafting Altar"
	},
	["Voyager Rod"] = {
		price = 0,
		island = "Ancient Archives",
		npc = "Crafting Altar"
	},
	["Fungal Rod"] = {
		price = 0,
		island = "Mushgrove Swamp",
		npc = "Agaric NPC"
	},
	["Frog Rod"] = {
		price = 12000,
		island = "Mushgrove Swamp",
		npc = "Mushgrove Stand"
	},
	["Heaven's Rod"] = {
		price = 1750000,
		island = "Northern Summit",
		npc = "Glacial Vault"
	},
	["Avalanche Rod"] = {
		price = 35000,
		island = "Northern Expedition",
		npc = "Overgrowth Cave"
	},
	["Rod of the Zenith"] = {
		price = 250000,
		island = "Abyssal Zenith",
		npc = "Zenith Altar"
	},
	["Ruinous Oath"] = {
		price = 5000000,
		island = "Crimson Cavern",
		npc = "Crimson Vault"
	},
	["Firefly Rod"] = {
		price = 9500,
		island = "Castaway Cliffs",
		npc = "Castaway Stand"
	},
	["Daybreaker Rod"] = {
		price = 750000,
		island = "Ashbrook Town",
		npc = "Ashbrook Merchant"
	},
	["Volcanic Rod"] = {
		price = 150000,
		island = "Volcanic Vents",
		npc = "Vents Center"
	},
	["Poseidon Rod"] = {
		price = 450000,
		island = "Atlantis",
		npc = "Poseidon Temple"
	},
	["Zeus Rod"] = {
		price = 500000,
		island = "Atlantis",
		npc = "Zeus Trial Room"
	},
	["Lucid Rod"] = {
		price = 80000,
		island = "Ancient Archives",
		npc = "Crafting Altar"
	},
	["Sunken Rod"] = {
		price = 0,
		island = "Sunken Ship",
		npc = "Treasure Chest"
	},
	["Rod of the Depths"] = {
		price = 750000,
		island = "Challenger's Deep",
		npc = "Depths Serpent"
	},
	["Challenger's Rod"] = {
		price = 2500000,
		island = "Challenger's Deep",
		npc = "Depths Merchant"
	}
}
local locations = _G.getMod("Utils")
local t2 = {}

for k, v in pairs(t1) do
	v.pos = locations.ShopAnchor(k)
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
local function v22(name)
    if type(name)~="string" then return false end
    local key=name:lower()
    for _,folder in pairs({LocalPlayer:FindFirstChild("Backpack"),LocalPlayer.Character}) do
        for _,tool in ipairs(folder:GetChildren()) do
            if tool:IsA("Tool") and tool.Name:lower()==key then return true end
        end
    end
    local ok,owned=pcall(function()
        local controller=require(ReplicatedStorage.client.legacyControllers.DataController)
        local inventory=controller.InventoryReplicator:TryIndex({"Inventory"})
        for _,entry in pairs(type(inventory)=="table" and inventory or {}) do
            if type(entry)=="table" and type(entry.name)=="string" and entry.name:lower()==key then return true end
        end
        return false
    end)
    return ok and owned==true
end
local function v38(name)
    return locations.ShopDisplay(workspace:FindFirstChild("world"), LocalPlayer, name)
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
local function rodTrip(p5, trip)
	local Character = LocalPlayer.Character
	local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

	if not HumanoidRootPart then
		return false, "Character not found"
	end

	local CFrame_ = HumanoidRootPart.CFrame

	if v22(p5) then
		return false, "You already own " .. tostring(p5)
	end

    local display = v38(p5)
    local pos = display and display.Position or t2[p5]
    if not pos then
		return false, "No location found for " .. tostring(p5)
	end

	pcall(function()
		LocalPlayer:RequestStreamAroundAsync(pos)
	end)
	trip.root, trip.anchored, trip.character, trip.origin = HumanoidRootPart, HumanoidRootPart.Anchored, Character, CFrame_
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

	local v105 = v104
	local v106 = v104 and "Successfully bought " .. p5 or "Purchase attempted for " .. p5

	return v105, v106
end

local tripActive = false
local function v70(name)
    if tripActive then return false, "Rod trip already active" end
    tripActive = true
    local trip = {}
    local ok, result, message = pcall(rodTrip, name, trip)
    if trip.root then
        pcall(function() trip.root.Anchored = trip.anchored end)
        pcall(function()
            if LocalPlayer.Character == trip.character and trip.character:FindFirstChild("HumanoidRootPart") == trip.root then
                trip.character:PivotTo(trip.origin)
            end
        end)
    end
    tripActive = false
    if not ok then return false, "Rod trip interrupted: "..tostring(result) end
    return result, message
end

local configuredBuyer
local function purchaseRod(name)
    if configuredBuyer then return configuredBuyer(name,1) end
    return false,"Shop is not initialized."
end
local rodWorkerRunning=false
return {
	BuyRod = purchaseRod,
	BuyRodTP = purchaseRod,
    SetBuyer=function(callback) assert(type(callback)=="function"); configuredBuyer=callback end,
	OpenPrompt = v59,
    StartLoop = function()
        if rodWorkerRunning then return end
        if not _G.Config or not (_G.Config.AutoBuyAllRods or _G.Config.AutoBuyAllRodsDirect) then return end
        rodWorkerRunning=true
        task.spawn(function()
            local ok,err=xpcall(function()
			while _G.Config do
				if not (_G.Config.AutoBuyAllRods or _G.Config.AutoBuyAllRodsDirect) then
					break
				end

				pcall(function()
					for _, v in ipairs(t3) do
						if not _G.Config or not (_G.Config.AutoBuyAllRods or _G.Config.AutoBuyAllRodsDirect) then
							break
						end

						if not v22(v) then
                            local bought=purchaseRod(v)
                            if bought==false then
                                _G.Config.AutoBuyAllRods=false
                                _G.Config.AutoBuyAllRodsDirect=false
                                break
                            end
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
