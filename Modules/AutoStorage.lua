-- User-supplied deobfuscated source

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local u4 = false
local u5 = false
local clone
local u7 = false
local u8
local t1 = {
	totem = true,
	gps = true,
	suit = true,
	["diving gear"] = true,
	cage = true,
	bag = true,
	cloak = true,
	glider = true,
	keystone = true,
	thread = true,
	potion = true,
	map = true,
	tank = true,
	fragment = true,
	essence = true,
	amulet = true,
	conch = true,
	egg = true,
	shard = true,
	firework = true,
	flipper = true,
	bait = true,
	rod = true,
	translator = true,
	spearhead = true,
	glove = true,
	plushie = true,
	coil = true,
	seal = true,
	waders = true,
	whistle = true,
	matrix = true
}

local function v10()
	local AutoCast = _G.Config and _G.Config.AutoCast
	local equipRod = _G.Config and _G.Config.equipRod

	if _G.Config then
		_G.Config.equipRod = false
		_G.Config.AutoCast = false
	end

	return AutoCast, equipRod
end
local function v13(p1, p2)
	if _G.Config then
		if p2 ~= nil then
			_G.Config.equipRod = p2
		end

		if p1 ~= nil then
			_G.Config.AutoCast = p1
		end
	end
end
local function v14()
	local ok, result = pcall(function()
		return Players.LocalPlayer.PlayerGui.hud.safezone.worldstatuses["1_adminevent"].label.Text
	end)

	if not ok or not result then
		return "None"
	end

	local v17 = tostring(result):lower():gsub("[%s]+", " "):gsub("^%s+", ""):gsub("%s+$", ""):gsub("[:%-]", "")

	if not v17:find("weather%s*status") and not v17:find("weatherstatus") and v17 ~= "none" then
		return result
	end

	return "None"
end
local function v18()
	if u4 then
		return
	end

	u4 = true

	local u19
	local u20

	task.spawn(function()
		local ok, result = pcall(function()
			local v23 = not clone or not clone.Parent

			if v23 then
				local v24, v25 = v10()

				u19 = v24
				u20 = v25
				pcall(function()
					local Character = Players.LocalPlayer.Character

					if Character then
						local Humanoid = Character:FindFirstChildOfClass("Humanoid")

						task.wait(0.2)

						if Humanoid then
							Humanoid:UnequipTools()
						end

						task.wait(1.5)
					end
				end)
			end

			local ok, result = pcall(function()
				local Net = require(ReplicatedStorage.packages.Net)
				local DataController = require(ReplicatedStorage.client.legacyControllers.DataController)
				local itemDisplayInfo = require(ReplicatedStorage.client.modules.ui.Backpack.itemDisplayInfo)
				local LocalPlayer = Players.LocalPlayer
				local Character = LocalPlayer.Character

				if not Character then
					return
				end

				local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

				if not HumanoidRootPart then
					return
				end

				local RequestBulkMove = Net:RemoteFunction("Storage/RequestBulkMove")
				local rePersonalAquariumJoin = ReplicatedStorage.packages.Net["RE/PersonalAquarium/Join"]
				local t2 = {}
				local AutoStorageRarities = _G.Config.AutoStorageRarities or {}

				for _, AutoStorageRarity in ipairs(AutoStorageRarities) do
					t2[AutoStorageRarity] = true
				end

				if next(t2) == nil then
					return
				end

				local function v42(p3, p4, p5)
					local now = tick()
					local v44 = p5 or 10

					while tick() - now < v44 do
						local v45 = p3:FindFirstChild(p4)

						if v45 then
							return v45
						end

						task.wait(0.1)
					end

					return nil
				end
				local function v46(p6)
					if not p6 then
						return true
					end

					local v47 = string.lower(p6)

					if string.find(v47, "cindercoil eel") or string.find(v47, "molten serpent") or string.find(v47, "obsidian ray") or string.find(v47, "infernal isonade") then
						return false
					end

					for k in pairs(t1) do
						if string.find(v47, k) then
							return true
						end
					end

					return false
				end

				if not clone or not clone.Parent then
					local CFrame = HumanoidRootPart.CFrame

					u5 = true

					local function v50()
						while u5 do
							local Character2 = LocalPlayer.Character

							if Character2 then
								local HumanoidRootPart2 = Character2:FindFirstChild("HumanoidRootPart")
								local Humanoid = Character2:FindFirstChildOfClass("Humanoid")

								if HumanoidRootPart2 then
									if CFrame then
										HumanoidRootPart2.CFrame = CFrame
										HumanoidRootPart2.AssemblyLinearVelocity = Vector3.zero
										HumanoidRootPart2.AssemblyAngularVelocity = Vector3.zero

										if Humanoid then
											Humanoid:ChangeState(Enum.HumanoidStateType.Seated)
										end
									end
								end
							end

							task.wait()
						end
					end

					task.spawn(v50)
					task.wait(4)
					pcall(function()
						rePersonalAquariumJoin:FireServer(LocalPlayer.UserId)
					end)
					task.wait(2)

					local v54 = v42(Workspace, tostring(LocalPlayer.UserId), 5)

					if v54 then
						local storageCrate = v42(v54, "StorageCrate", 3)

						if storageCrate then
							pcall(function()
								clone = storageCrate:Clone()
								clone.Name = "ClonedStorageCrate_" .. LocalPlayer.UserId
								clone.Parent = ReplicatedStorage
							end)
						end
					end

					task.wait(0.5)
				end

				local Inventory

				pcall(function()
					if DataController.InventoryReplicator then
						Inventory = DataController.InventoryReplicator:Index({ "Inventory" })
					else
						Inventory = DataController.fetch("Inventory")
					end
				end)

				if not Inventory then
					return
				end

				local t3 = {}

				for k, v in pairs(Inventory) do
					local v60 = itemDisplayInfo[v.name]
					local v61 = false

					if v60 and v60.rarity then
						if t2[v60.rarity] then
							v61 = true
						end
					end

					local v62 = string.find(string.lower(v.name), "geode") ~= nil

					if v61 or v62 then
						if not (v.sub and v.sub.Favourited) and not v46(v.name) then
							table.insert(t3, k)
						end
					end
				end

				if #t3 > 0 then
					pcall(function()
						RequestBulkMove:InvokeServer(t3, false)
					end)
					task.wait(0.5)
				end

				u5 = false
			end)

			u5 = false

			if not ok then
				warn("[AutoStorage] Inner error: " .. tostring(result))
			end

			if v23 then
				task.spawn(function()
					v13(u19, u20)

					local Backpack = Players.LocalPlayer:FindFirstChild("Backpack")

					if Backpack then
						local Rod = Backpack:FindFirstChild("Rod") or Backpack:FindFirstChildOfClass("Tool")

						if Rod then
							local Character = Players.LocalPlayer.Character

							if Character then
								local Humanoid = Character:FindFirstChildOfClass("Humanoid")

								if Humanoid then
									Humanoid:EquipTool(Rod)
								end
							end
						end
					end
				end)
			end
		end)

		if not ok then
			warn("[AutoStorage] Error: " .. tostring(result))
		end

		u5 = false
		u4 = false
	end)
end
local storageWorkerRunning=false
local function v67()
    if storageWorkerRunning then return end
    if not _G.Config or not _G.Config.AutoStorageEnabled then return end
    storageWorkerRunning=true
    task.spawn(function()
        local ok,err=xpcall(function()
		while _G.Config and _G.Config.AutoStorageEnabled do
			if u4 then
				task.wait(1)
			else
				v18()

				while u4 and _G.Config and _G.Config.AutoStorageEnabled do
					task.wait(0.5)
				end

				if _G.Config then
					if _G.Config.AutoStorageEnabled then
						task.wait(_G.Config.AutoStorageInterval or 60)
					end
				end
			end
		end
        end, function(err)return tostring(err)end)
        storageWorkerRunning=false
        if not ok then warn("[PLY Storage] "..err)end
    end)
end
local function v68()
	if u7 then
		return
	end

	u7 = true
	task.spawn(function()
		local npcs = Workspace:FindFirstChild("world") and Workspace.world:FindFirstChild("npcs")
		local MarcMerchant = npcs and npcs:FindFirstChild("Marc Merchant") or Workspace:FindFirstChild("Marc Merchant")
		local idle = MarcMerchant and MarcMerchant:FindFirstChild("description") and MarcMerchant.description:FindFirstChild("idle")

		if not MarcMerchant or not idle then
			local Model = Instance.new("Model")

			Model.Name = "Marc Merchant"

			local Folder = Instance.new("Folder")

			Folder.Name = "description"
			Folder.Parent = Model
			idle = Instance.new("Animation")
			idle.Name = "idle"
			idle.Parent = Folder
			Model.Parent = Workspace
			MarcMerchant = Model
		end

		local t4 = { {
			voice = 12,
			uid = "merchant_moosewood",
			npc = MarcMerchant,
			idle = idle
		} }

		while _G.Config and _G.Config.AutoSellStorage do
			local v75 = v14()
			local AutoSellEvents = _G.Config.AutoSellEvents or {}
			local v77 = false

			if v75 ~= "None" then
				local v78 = v75:lower()

				for _, AutoSellEvent in pairs(AutoSellEvents) do
					if v78:find(AutoSellEvent) then
						v77 = true

						break
					end
				end
			end

			if v77 and v75 ~= u8 then
				u8 = v75

				local events = ReplicatedStorage:WaitForChild("events")

				task.spawn(function()
					pcall(function()
						events:WaitForChild("SellAllStorage"):InvokeServer(unpack(t4))
					end)
				end)
			end

			task.wait(5)
		end

		u7 = false
	end)
end

return {
	Execute = v18,
	StartLoop = v67,
	StartSellStorage = v68
}
