local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
local u4 = false
local u5 = false
local u6 = false
local u7
local idle
local u9
local idle2
local DataController

local function v12()
	if DataController then
		return DataController
	end

	pcall(function()
		DataController = require(ReplicatedStorage:WaitForChild("client"):WaitForChild("legacyControllers"):WaitForChild("DataController"))
	end)

	return DataController
end
local function v13()
	local v14 = v12()

	if not v14 then
		return nil
	end

	local Inventory

	pcall(function()
		if v14.InventoryReplicator then
			Inventory = v14.InventoryReplicator:Index({ "Inventory" })
		else
			Inventory = v14.fetch("Inventory")
		end
	end)

	return Inventory
end
local function v16(p1)
	if not p1 then
		return false
	end

	local v17 = p1:lower()
	local t1 = {
		"geode",
		"relic",
		"key",
		"crate",
		"totem",
		"potion",
		"bait",
		"rod",
		"coin",
		"wood",
		"stone",
		"fragment",
		"essence",
		"gps",
		"glider",
		"whistle",
		"compass",
		"anchor",
		"bag",
		"chest",
		"barrel",
		"conch",
		"amulet",
		"flipper",
		"glove",
		"plushie",
		"waders",
		"suit",
		"gear",
		"matrix",
		"nuke",
		"nuklir",
		"tool",
		"card",
		"present",
		"gift",
		"ticket",
		"bucket",
		"flashlight",
		"hat",
		"mask"
	}

	if string.find(v17, "wood", 1, true) and not string.find(v17, "driftwood", 1, true) then
		return false
	end

	for _, v in ipairs(t1) do
		if string.find(v17, v, 1, true) then
			return false
		end
	end

	return true
end
local function v21(p2, p3, p4)
	local t2 = {
		"shady",
		"sludge"
	}

	local function v23(p5)
		if not p5 then
			return false
		end

		local v24 = tostring(p5):lower()

		for _, v in ipairs(t2) do
			if v24:find(v, 1, true) then
				return true
			end
		end

		return false
	end

	if v23(p2) then
		return true
	end

	if v23(p3) then
		return true
	end

	if type(p4) == "table" then
		if v23(p4.name) or v23(p4.Name) then
			return true
		end

		local sub = p4.sub or p4

		if type(sub) == "table" then
			if not v23(sub.Mutation) and not v23(sub.mutation) and not v23(sub.Name) then
				if not v23(sub.Variant) and not v23(sub.Tier) then
					if type(sub.Mutation) == "table" then
						for k, v in pairs(sub.Mutation) do
							if v23(k) then
								return true
							end

							if not v23(v) then
								continue
							end

							return true
						end
					end

					return false
				end
			end

			return true
		end
	end

	return false
end
local function v30()
	local v31 = false
	local n1 = 0
	local v33 = v13()

	if v33 then
		for _, v in pairs(v33) do
			if v and v.sub then
				if not v.sub.Favourited and (v.sub.Weight or v.sub.weight) and v16(v.name) then
					if v21(v.name, v.sub.Mutation or v.sub.mutation, v) then
						v31 = true
					else
						n1 += 1
					end
				end
			end
		end
	end

	return v31, n1
end
local function v36()
	if _G.ShadyInInventory then
		return true
	end

	if _G.LastShadyStartReelTime then
		if tick() - _G.LastShadyStartReelTime < 20 then
			return true
		end
	end

	local v37 = v30()

	if not v37 then
		return false
	end

	_G.ShadyInInventory = true

	return true
end
local function v39()
	local ShieldNPCStorage = ReplicatedStorage:FindFirstChild("ShieldNPCStorage")

	if not ShieldNPCStorage then
		ShieldNPCStorage = Instance.new("Folder")
		ShieldNPCStorage.Name = "ShieldNPCStorage"
		ShieldNPCStorage.Parent = ReplicatedStorage
	end

	return ShieldNPCStorage
end
local function v41(p6, p7)
	if not p6 then
		return nil, nil
	end

	local v42 = v39()
	local v43 = v42:FindFirstChild(p7)

	if v43 then
		local description = v43:FindFirstChild("description")
		local idle3 = description and description:FindFirstChild("idle")

		if idle3 then
			return v43, idle3
		end
	end

	local clone

	pcall(function()
		p6.Archivable = true
		clone = p6:Clone()

		if clone then
			clone.Name = p7
			clone.Parent = v42
		end
	end)

	if clone then
		local description = clone:FindFirstChild("description")

		if description then
			local idle3 = description:FindFirstChild("idle")

			if idle3 then
				return clone, idle3
			end
		end
	end

	return nil, nil
end
local function v49(p8)
	local v50 = v39()
	local v51 = v50:FindFirstChild(p8) or workspace:FindFirstChild(p8)

	if v51 then
		local description = v51:FindFirstChild("description")
		local idle3 = description and description:FindFirstChild("idle")

		if idle3 then
			return v51, idle3
		end
	end

	local Model = Instance.new("Model")

	Model.Name = p8

	local Folder = Instance.new("Folder")

	Folder.Name = "description"
	Folder.Parent = Model

	local Animation = Instance.new("Animation")

	Animation.Name = "idle"
	Animation.Parent = Folder
	Model.Parent = v50

	return Model, Animation
end
local function v57()
	if u6 then
		return
	end

	if u7 and idle and u9 and idle2 then
		return
	end

	u6 = true
	task.spawn(function()
		local v58 = v39()

		if not u7 or not idle then
			local MarcMerchant = v58:FindFirstChild("Marc Merchant")

			if MarcMerchant then
				if MarcMerchant:FindFirstChild("description") then
					if MarcMerchant.description:FindFirstChild("idle") then
						u7 = MarcMerchant
						idle = MarcMerchant.description.idle
					end
				end
			end
		end

		if not u9 or not idle2 then
			local ShadyMerchant = v58:FindFirstChild("Shady Merchant")

			if ShadyMerchant then
				if ShadyMerchant:FindFirstChild("description") then
					if ShadyMerchant.description:FindFirstChild("idle") then
						u9 = ShadyMerchant
						idle2 = ShadyMerchant.description.idle
					end
				end
			end
		end

		local npcs = workspace:FindFirstChild("world") and workspace.world:FindFirstChild("npcs")

		if (not u7 or not idle) and npcs then
			local MarcMerchant = npcs:FindFirstChild("Marc Merchant")

			if MarcMerchant then
				local marcMerchant, v64 = v41(MarcMerchant, "Marc Merchant")

				u7 = marcMerchant
				idle = v64
			end
		end

		if not u9 or not idle2 then
			if npcs then
				local ShadyMerchant = npcs:FindFirstChild("Shady Merchant")

				if ShadyMerchant then
					local shadyMerchant, v67 = v41(ShadyMerchant, "Shady Merchant")

					u9 = shadyMerchant
					idle2 = v67
				end
			end
		end

		if not u7 or not idle or not u9 or not idle2 then
            local tools=_G.getMod("Utils")
            local release=_G.Config and _G.Config.AutoSell and tools.ReserveBackground("Auto Sell")
            if release then
                local origin,originalRoot
                pcall(function()
                    local Character = LocalPlayer.Character
                    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

                    if HumanoidRootPart then
                        origin=HumanoidRootPart.CFrame
                        originalRoot=HumanoidRootPart
                        if not u7 or not idle then
                            HumanoidRootPart.CFrame = CFrame.new(466, 151, 229)
                            task.wait(1.5)

                            local npcs2 = workspace:FindFirstChild("world") and workspace.world:FindFirstChild("npcs")
                            local MarcMerchant = npcs2 and npcs2:FindFirstChild("Marc Merchant")

                            if MarcMerchant then
                                local marcMerchant, v75 = v41(MarcMerchant, "Marc Merchant")

                                u7 = marcMerchant
                                idle = v75
                            end
                        end

                        if _G.Config and _G.Config.AutoSell and LocalPlayer.Character==Character and (not u9 or not idle2) then
                            HumanoidRootPart.CFrame = CFrame.new(-2997, -1023, 6067)
                            task.wait(1.5)

                            local npcs2 = workspace:FindFirstChild("world") and workspace.world:FindFirstChild("npcs")
                            local ShadyMerchant = npcs2 and npcs2:FindFirstChild("Shady Merchant")

                            if ShadyMerchant then
                                local shadyMerchant, v79 = v41(ShadyMerchant, "Shady Merchant")

                                u9 = shadyMerchant
                                idle2 = v79
                            end
                        end

                        task.wait(0.3)
                    end
                end)
                pcall(function()
                    local current=LocalPlayer.Character
                    if origin and current and current:FindFirstChild("HumanoidRootPart")==originalRoot then
                        originalRoot.CFrame=origin
                    end
                end)
                release()
            end
		end

		if not u7 or not idle then
			local marcMerchant, v81 = v49("Marc Merchant")

			u7 = marcMerchant
			idle = v81
		end

		if not u9 or not idle2 then
			local shadyMerchant, v83 = v49("Shady Merchant")

			u9 = shadyMerchant
			idle2 = v83
		end

		u6 = false
	end)
end


local function v84()
	if u7 and u7.Parent and idle and idle.Parent then
		return u7, idle
	end

	local MarcMerchant = v39():FindFirstChild("Marc Merchant")

	if MarcMerchant then
		if MarcMerchant:FindFirstChild("description") then
			if MarcMerchant.description:FindFirstChild("idle") then
				u7 = MarcMerchant
				idle = MarcMerchant.description.idle

				return u7, idle
			end
		end
	end

	local marcMerchant, v87 = v49("Marc Merchant")

	u7 = marcMerchant
	idle = v87

	return u7, idle
end
local function v88()
	if u9 and u9.Parent then
		if idle2 and idle2.Parent then
			return u9, idle2
		end
	end

	local ShadyMerchant = v39():FindFirstChild("Shady Merchant")

	if ShadyMerchant and ShadyMerchant:FindFirstChild("description") then
		if ShadyMerchant.description:FindFirstChild("idle") then
			u9 = ShadyMerchant
			idle2 = ShadyMerchant.description.idle

			return u9, idle2
		end
	end

	local shadyMerchant, v91 = v49("Shady Merchant")

	u9 = shadyMerchant
	idle2 = v91

	return u9, idle2
end

local events

local function v93()
	if not events then
		pcall(function()
			events = ReplicatedStorage:WaitForChild("events", 5)
		end)
	end

	return events
end
local function v94()
	pcall(function()
		local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")

		if not PlayerGui then
			return
		end

		for _, v in ipairs({
			PlayerGui:FindFirstChild("dialogue"),
			PlayerGui:FindFirstChild("Dialogue"),
			PlayerGui:FindFirstChild("merchant"),
			PlayerGui:FindFirstChild("Merchant"),
			PlayerGui:FindFirstChild("confirm"),
			PlayerGui:FindFirstChild("Confirm")
		}) do
			if v then
				if v.Enabled then
					for _, descendant in ipairs(v:GetDescendants()) do
						if not descendant:IsA("TextButton") then
							if not descendant:IsA("ImageButton") then
								continue
							end
						end

						if descendant.Visible then
							local v100 = tostring(descendant.Text or ""):lower()
							local v101 = tostring(descendant.Name):lower()

							if not v100:find("yes") then
								if not v100:find("ya") then
									if not v100:find("confirm") then
										if not v100:find("sell") then
											if not v101:find("yes") then
												if not v101:find("confirm") then
													continue
												end
											end
										end
									end
								end
							end

							local t3 = {
								UserInputType = Enum.UserInputType.MouseButton1
							}

							if firesignal then
								pcall(function()
									firesignal(descendant.Activated, t3)
								end)
							end

							if getconnections then
								for _, v2 in ipairs(getconnections(descendant.MouseButton1Click)) do
									pcall(function()
										v2:Fire()
									end)
								end
							end
						end
					end
				end
			end
		end
	end)
end
local function v105()
	pcall(function()
		local v106, v107 = v88()
		local v108 = v93()

		if v108 and v106 and v107 then
			local t4 = { {
				voice = 12,
				uid = "Shady Merchant",
				npc = v106,
				idle = v107
			} }

			if v108:FindFirstChild("ShadySellAll") then
				v108.ShadySellAll:InvokeServer(unpack(t4))
			end

			task.wait(0.2)
			v94()
		end
	end)
	_G.ShadyInInventory = false
end
local function v110()
	pcall(function()
		local v111, v112 = v84()
		local v113 = v93()

		if v113 and v111 and v112 then
			local t5 = { {
				voice = 12,
				uid = "merchant_moosewood",
				npc = v111,
				idle = v112
			} }

			if v113:FindFirstChild("SellAll") then
				v113.SellAll:InvokeServer(unpack(t5))
			end

			pcall(function()
				local Net = ReplicatedStorage:FindFirstChild("packages") and ReplicatedStorage.packages:FindFirstChild("Net")

				if Net and Net:FindFirstChild("RF/SellAllItems") then
					Net["RF/SellAllItems"]:InvokeServer()
				end
			end)
			task.wait(0.2)
			v94()
		end
	end)
end
local function v116()
	pcall(v105)
	task.wait(0.8)
	pcall(v110)
end
local function v117()
	if u4 then
		return
	end

	u4 = true
	task.spawn(function()
		v57()
		pcall(v116)

		while _G.Config and _G.Config.AutoSell do
			local v118 = tonumber(_G.Config and _G.Config.AutoSellInterval) or 3

			if v118 < 1 then
				v118 = 1
			end

			local v119 = v118 * 60
			local n2 = 0

			while n2 < v119 do
				if not _G.Config or not _G.Config.AutoSell then
					break
				end

				task.wait(1)
				n2 += 1
			end

			if _G.Config and _G.Config.AutoSell then
				pcall(v116)

				continue
			end

			break
		end

		u4 = false
	end)
end

local t6 = {
	AutoSell = v117,
	AutoSellStorage = function()
		if u5 then
			return
		end

		u5 = true
		task.spawn(function()
			local v122, v123 = v84()

			if v122 then
				if v123 then
					local t7 = { {
						voice = 12,
						uid = "merchant_moosewood",
						npc = v122,
						idle = v123
					} }

					while _G.Config and _G.Config.AutoSellStorage do
						pcall(function()
							local events2 = game:GetService("ReplicatedStorage"):WaitForChild("events", 5)
							local SellAllStorage = events2 and events2:FindFirstChild("SellAllStorage")

							if SellAllStorage then
								task.spawn(function()
									pcall(function()
										SellAllStorage:InvokeServer(unpack(t7))
									end)
								end)
								task.wait(0.5)
								v94()
							end
						end)
						task.wait(5)
					end

					u5 = false

					return
				end
			end

			u5 = false
		end)
	end,
	sellShadyInventory = v105,
	performSellAll = v110,
	InitMerchants = v57
}

setmetatable(t6, {
	__call = function(p9, p10)
		_G.Config.AutoSell = p10

		if p10 then
			v117()
		end
	end
})
task.spawn(function()
	pcall(function()
		local events2 = game:GetService("ReplicatedStorage"):WaitForChild("events", 10)
		local anno_catch = events2 and (events2:FindFirstChild("anno_catch") or events2:WaitForChild("anno_catch", 5))

		if anno_catch then
			anno_catch.OnClientEvent:Connect(function(p11)
				if not p11 then
					return
				end

				local v129 = tostring(p11.Mutation or ""):lower()
				local v130 = tostring(p11.Name or ""):lower()

				if v129:find("shady", 1, true) then
					_G.ShadyInInventory = true
					_G.LastShadyStartReelTime = tick()

					return
				elseif v129:find("sludge", 1, true) or v130:find("shady", 1, true) or v130:find("sludge", 1, true) then
					_G.ShadyInInventory = true
					_G.LastShadyStartReelTime = tick()
				end
			end)
		end
	end)
end)

return t6
