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

local LocalPlayer = game:GetService("Players").LocalPlayer
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CollectionService = game:GetService("CollectionService")
local u7 = false
local t1 = {
	StatusCallback = nil,
	BazaarCallback = nil,
	ForceOpenHatch = nil,
	GetBazaarStatus = nil
}
local vector3 = Vector3.new(-1067.4, 130.8, -1163.3)
local vector32 = Vector3.new(388, 135, 245)

local function v11(p1)
	if p1 >= 1000000 then
		local v12 = p1 / 1000000

		return v12 % 1 == 0 and string.format("%dM", v12) or string.format("%.1fM", v12)
	end

	if not (p1 >= 1000) then
		return tostring(p1)
	end

	local v13 = p1 / 1000

	return v13 % 1 == 0 and string.format("%dk", v13) or string.format("%.1fk", v13)
end
local function v14()
    local client = ReplicatedStorage:WaitForChild("client", 3)
    if not client then return nil end
    for _, name in ipairs({"legacyControllers", "controllers"}) do
        local folder = client:FindFirstChild(name)
        local source = folder and folder:FindFirstChild("DataController")
        if source and source:IsA("ModuleScript") then
            local ok, controller = pcall(require, source)
            if ok and controller then return controller end
        end
    end
    return nil
end
local function v17()
	local ok, result = pcall(function()
		local PlayerStats = workspace:FindFirstChild("PlayerStats")
		local LocalPlayerName = PlayerStats and PlayerStats:FindFirstChild(LocalPlayer.Name)
		local T = LocalPlayerName and LocalPlayerName:FindFirstChild("T")
		local LocalPlayerName2 = T and T:FindFirstChild(LocalPlayer.Name)
		local Stats = LocalPlayerName2 and LocalPlayerName2:FindFirstChild("Stats")
		local level = Stats and Stats:FindFirstChild("level")

		return level and level.Value
	end)

	if ok and result then
		return result
	end

	local leaderstats = LocalPlayer:FindFirstChild("leaderstats")
	local Level = leaderstats and leaderstats:FindFirstChild("Level")
	local Value = Level and Level.Value or 0

	return Value
end
local function v29()
	local ok, result = pcall(function()
		local PlayerStats = workspace:FindFirstChild("PlayerStats")
		local LocalPlayerName = PlayerStats and PlayerStats:FindFirstChild(LocalPlayer.Name)
		local T = LocalPlayerName and LocalPlayerName:FindFirstChild("T")
		local LocalPlayerName2 = T and T:FindFirstChild(LocalPlayer.Name)
		local Stats = LocalPlayerName2 and LocalPlayerName2:FindFirstChild("Stats")
		local coins = Stats and Stats:FindFirstChild("coins")

		return coins and coins.Value
	end)

	if ok and result then
		return result
	end

	local leaderstats = LocalPlayer:FindFirstChild("leaderstats")
	local C = leaderstats and (leaderstats:FindFirstChild("C$") or leaderstats:FindFirstChild("E$"))
	local Value = C and C.Value or 0

	return Value
end
local function v41()
	local n1 = 0

	pcall(function()
		local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")
		local hud = PlayerGui and PlayerGui:FindFirstChild("hud")
		local safezone = hud and hud:FindFirstChild("safezone")
		local ShadyCoinGui = safezone and safezone:FindFirstChild("ShadyCoinGui")

		if ShadyCoinGui then
			local isTextLabel = ShadyCoinGui:IsA("TextLabel") and ShadyCoinGui or ShadyCoinGui:FindFirstChildWhichIsA("TextLabel") or ShadyCoinGui:FindFirstChildWhichIsA("TextButton")
			local Text = isTextLabel and isTextLabel.Text or ShadyCoinGui:IsA("TextLabel") and ShadyCoinGui.Text

			if Text then
				local v49 = Text:gsub(",", ""):gsub("%s*S%$.*", ""):gsub("[^%d]", "")

				n1 = tonumber(v49) or 0
			end
		end
	end)

	if n1 > 0 then
		return n1
	end

	pcall(function()
		local leaderstats = LocalPlayer:FindFirstChild("leaderstats")

		if leaderstats then
			local S = leaderstats:FindFirstChild("S$") or leaderstats:FindFirstChild("sc") or leaderstats:FindFirstChild("ShadyCoins") or leaderstats:FindFirstChild("Shady") or leaderstats:FindFirstChild("Bazaar")

			if S then
				n1 = tonumber(S.Value) or 0
			end
		end
	end)

	if n1 > 0 then
		return n1
	end

	pcall(function()
		local PlayerStats = workspace:FindFirstChild("PlayerStats")
		local LocalPlayerName = PlayerStats and PlayerStats:FindFirstChild(LocalPlayer.Name)
		local T = LocalPlayerName and LocalPlayerName:FindFirstChild("T")
		local LocalPlayerName2 = T and T:FindFirstChild(LocalPlayer.Name)
		local Stats = LocalPlayerName2 and LocalPlayerName2:FindFirstChild("Stats")

		if Stats then
			local sc = Stats:FindFirstChild("sc") or Stats:FindFirstChild("S$") or Stats:FindFirstChild("shadyCoins") or Stats:FindFirstChild("ShadyCoins") or Stats:FindFirstChild("bazaarCoins") or Stats:FindFirstChild("Bazaar_Coins")

			if sc then
				n1 = tonumber(sc.Value) or 0
			end
		end
	end)

	return n1
end
local function v58(p2, p3)
	for _, descendant in ipairs(p2:GetDescendants()) do
		if descendant:IsA("BasePart") or descendant:IsA("Decal") or descendant:IsA("Texture") then
			descendant.Transparency = p3

			if descendant:IsA("BasePart") then
				descendant.CanCollide = p3 == 0
			end
		end
	end
end
local function getBazaarStatus()
	local t2 = {
		FindFiguresDone = false,
		LighthouseDone = false,
		BazaarUnlocked = false,
		FoundLantern = false,
		FoundDiver = false,
		FoundWatchman = false
	}

	pcall(function()
		local v63 = require(ReplicatedStorage.client.modules.legacyLocalPlayerData).fetch()

		if not v63 then
			return
		end

		local Cache = v63:FindFirstChild("Cache")

		if not Cache then
			return
		end

		local Bazaar_FoundLantern = Cache:FindFirstChild("Bazaar_FoundLantern")
		local Bazaar_FoundDiver = Cache:FindFirstChild("Bazaar_FoundDiver")
		local Bazaar_FoundWatchman = Cache:FindFirstChild("Bazaar_FoundWatchman")
		local Bazaar_LighthousePassed = Cache:FindFirstChild("Bazaar_LighthousePassed")

		t2.FoundLantern = Bazaar_FoundLantern and Bazaar_FoundLantern.Value == true
		t2.FoundDiver = Bazaar_FoundDiver and Bazaar_FoundDiver.Value == true
		t2.FoundWatchman = Bazaar_FoundWatchman and Bazaar_FoundWatchman.Value == true
		t2.FindFiguresDone = t2.FoundLantern and t2.FoundDiver and t2.FoundWatchman
		t2.LighthouseDone = Bazaar_LighthousePassed and Bazaar_LighthousePassed.Value == true
	end)

	if not (t2.FindFiguresDone or t2.LighthouseDone) then
		pcall(function()
			local PlayerStats = workspace:FindFirstChild("PlayerStats")
			local LocalPlayerName = PlayerStats and PlayerStats:FindFirstChild(LocalPlayer.Name)
			local T = LocalPlayerName and LocalPlayerName:FindFirstChild("T")
			local LocalPlayerName2 = T and T:FindFirstChild(LocalPlayer.Name)
			local Cache = LocalPlayerName2 and LocalPlayerName2:FindFirstChild("Cache")

			if Cache then
				local Bazaar_FoundLantern = Cache:FindFirstChild("Bazaar_FoundLantern")
				local Bazaar_FoundDiver = Cache:FindFirstChild("Bazaar_FoundDiver")
				local Bazaar_FoundWatchman = Cache:FindFirstChild("Bazaar_FoundWatchman")
				local Bazaar_LighthousePassed = Cache:FindFirstChild("Bazaar_LighthousePassed")

				t2.FoundLantern = Bazaar_FoundLantern and Bazaar_FoundLantern.Value == true
				t2.FoundDiver = Bazaar_FoundDiver and Bazaar_FoundDiver.Value == true
				t2.FoundWatchman = Bazaar_FoundWatchman and Bazaar_FoundWatchman.Value == true
				t2.FindFiguresDone = t2.FoundLantern and t2.FoundDiver and t2.FoundWatchman
				t2.LighthouseDone = Bazaar_LighthousePassed and Bazaar_LighthousePassed.Value == true
			end
		end)
	end

	local u78 = _G.BazaarGuardTalked == true

	if not u78 then
		pcall(function()
			if v41() > 0 then
				u78 = true
				_G.BazaarGuardTalked = true
			end
		end)
	end

	t2.BazaarUnlocked = t2.FindFiguresDone and t2.LighthouseDone and u78

	return t2
end
local function v79(p4)
	if not p4 then
		return false
	end

	local Character = LocalPlayer.Character
	local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

	if not HumanoidRootPart then
		return false
	end

	local CFrame_

	pcall(function()
		if p4:IsA("BasePart") then
			CFrame_ = p4.CFrame
		elseif p4:IsA("Model") then
			if p4.PrimaryPart then
				CFrame_ = p4.PrimaryPart.CFrame
			else
				local boundingBox = p4:GetBoundingBox()

				CFrame_ = boundingBox
			end
		end
	end)

	if CFrame_ then
		HumanoidRootPart.CFrame = CFrame_ * CFrame.new(0, 0, 4)
		task.wait(1)
		pcall(function()
			if workspace.CurrentCamera then
				workspace.CurrentCamera.CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position, CFrame_.Position)
			end
		end)
		task.wait(0.2)
	end

	local ProximityPrompt = p4:FindFirstChildWhichIsA("ProximityPrompt", true)

	if not ProximityPrompt then
		return false
	end

	pcall(function()
		if ProximityPrompt.Enabled then
			ProximityPrompt:InputHoldBegin()
			ProximityPrompt.HoldDuration = 0
			ProximityPrompt:InputHoldEnd()
		end
	end)
	task.wait(1)
	pcall(function()
		local packages = ReplicatedStorage:FindFirstChild("packages")

		packages = packages and ReplicatedStorage.packages:FindFirstChild("Net") and ReplicatedStorage.packages.Net:FindFirstChild("RF/DialogInteract")

		if packages then
			packages:InvokeServer(2, 1)
		end
	end)
	task.wait(1)

	return true
end
local function v87()
	local Character = LocalPlayer.Character
	local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

	if not HumanoidRootPart then
		return
	end

	local CFrame_ = HumanoidRootPart.CFrame
	local AutoCast = _G.Config and _G.Config.AutoCast

	if _G.Config then
		_G.Config.AutoCast = false
	end

	task.wait(0.3)
	HumanoidRootPart.CFrame = CFrame.new(vector32)
	task.wait(1.5)

	local tagged = CollectionService:GetTagged("ShadyFigure")

	if #tagged == 0 then
		pcall(function()
			local world = workspace:FindFirstChild("world")
			local npcs = world and world:FindFirstChild("npcs")

			if npcs then
				for _, child in ipairs(npcs:GetChildren()) do
					local v97 = child.Name:lower()

					if not v97:find("shady") then
						if not (v97:find("lantern") or v97:find("diver") or v97:find("watchman") or v97:find("figure") or v97:find("fisher") or not not v97:find("bobber")) then
							continue
						end
					end

					tagged[#tagged + 1] = child
				end
			end
		end)
	end

	local t3 = {}
	local v99, v100, v101 = ipairs(tagged)

	for _, v in v99, v100, v101 do
		local ProximityPrompt = v:FindFirstChildWhichIsA("ProximityPrompt", true)
		local u105

		pcall(function()
			local CFrame_2

			if v:IsA("BasePart") then
				CFrame_2 = v.CFrame
				CFrame_2 = CFrame_2 or v.PrimaryPart and v.PrimaryPart.CFrame or u105
			else
				CFrame_2 = v.PrimaryPart and v.PrimaryPart.CFrame or u105
			end

			u105 = CFrame_2
		end)

		if ProximityPrompt and u105 then
			local Y = u105.Position.Y

			if Y > 100 and Y < 220 then
				table.insert(t3, v)
			end
		end
	end

	if #t3 == 0 then
		if _G.Config then
			_G.Config.AutoCast = AutoCast
		end

		return false
	end

	local v108 = getBazaarStatus()
	local v109, v110, v111 = ipairs(t3)
	local v112 = geniter(v109, v110, v111)

	while true do
		local v113 = table.pack(v112())

		if not v113[1] then
			break
		end

		local v114 = v113[3]
		local v115 = v114.Name:lower()
		local v116 = false

		if (v115:find("fisher") or v115:find("lantern")) and v108.FoundLantern then
			v116 = true
		elseif (v115:find("bobber") or v115:find("diver")) and v108.FoundDiver then
			v116 = true
		elseif v115:find("watchman") and v108.FoundWatchman then
			v116 = true
		end

		if v116 then
			continue
		end

		v79(v114)
		v108 = getBazaarStatus()

		if v108.FindFiguresDone then
			break
		end
	end

	if not getBazaarStatus().FindFiguresDone then
		local v117, v118, v119 = ipairs(t3)

		for _, v in v117, v118, v119 do
			v79(v)
			task.wait(0.5)
		end
	end

	HumanoidRootPart.CFrame = CFrame_
	task.wait(0.5)

	if _G.Config then
		_G.Config.AutoCast = AutoCast
	end

	return getBazaarStatus().FindFiguresDone
end
local function forceOpenHatch()
	local v123 = CollectionService:GetTagged("LighthouseHatch")[1]

	if v123 then
		local ShadyHatch = v123:FindFirstChild("ShadyHatch")
		local ShadyHatchOpen = v123:FindFirstChild("ShadyHatchOpen")

		if ShadyHatch and ShadyHatchOpen then
			v58(ShadyHatch, 1)
			v58(ShadyHatchOpen, 0)

			return true
		end
	end

	return false
end
local function v126()
	local Character = LocalPlayer.Character
	local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

	if not HumanoidRootPart then
		return
	end

	if (HumanoidRootPart.Position - vector3).Magnitude > 15 then
		HumanoidRootPart.CFrame = CFrame.new(vector3)
		task.wait(0.8)
	end
end
local function v129()
	local Character = LocalPlayer.Character
	local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

	if not HumanoidRootPart then
		return
	end

	if (HumanoidRootPart.Position - vector3).Magnitude > 15 then
		HumanoidRootPart.CFrame = CFrame.new(vector3)
		task.wait(0.8)
	end
end
local function v132()
	if forceOpenHatch() then
		return
	end

	pcall(function()
		local events = ReplicatedStorage:FindFirstChild("events")

		if events then
			local openBazaar = events:FindFirstChild("openBazaar") or events:FindFirstChild("OpenBazaar") or events:FindFirstChild("bazaarOpen")

			if openBazaar then
				openBazaar:FireServer()

				return
			end
		end

		local Net = ReplicatedStorage:FindFirstChild("packages") and ReplicatedStorage.packages:FindFirstChild("Net")

		if Net then
			local RFOpenBazaar = Net:FindFirstChild("RF/OpenBazaar") or Net:FindFirstChild("RE/OpenBazaar")

			if RFOpenBazaar then
				if RFOpenBazaar:IsA("RemoteFunction") then
					RFOpenBazaar:InvokeServer()
				else
					RFOpenBazaar:FireServer()
				end
			end
		end
	end)
end
local function v137()
	for _, v in ipairs({
		"Todd",
		"ShadyLighthouseFigure",
		"ShadyFigure",
		"Shady Figure",
		"Lighthouse Figure"
	}) do
		pcall(function()
			local v140 = workspace:FindFirstChild(v, true)

			if v140 then
				local ProximityPrompt = v140:FindFirstChildWhichIsA("ProximityPrompt", true)

				if ProximityPrompt and ProximityPrompt.Enabled then
					pcall(function()
						ProximityPrompt:InputHoldBegin()
						ProximityPrompt.HoldDuration = 0
						ProximityPrompt:InputHoldEnd()
					end)
					task.wait(0.5)
				end
			end
		end)
	end
end
local function v142()
	if LocalPlayer.Backpack:FindFirstChild("Sundial Totem") then
		return true
	end

	if LocalPlayer.Character then
		if LocalPlayer.Character:FindFirstChild("Sundial Totem") then
			return true
		end
	end

	local Inventory
	local v144 = v14()

	if v144 then
		pcall(function()
			if v144.InventoryReplicator then
				Inventory = v144.InventoryReplicator:Index({ "Inventory" })
			else
				Inventory = v144.fetch("Inventory")
			end
		end)
	end

	if Inventory then
		for _, v in pairs(Inventory) do
			if type(v) == "table" and v.name == "Sundial Totem" then
				return true
			end
		end
	end

	return false
end
local function v147(p5)
	local v148 = p5:gsub("%s*Rod%s*$", "")
	local v149 = v148 .. " Rod"
	local ok, result = pcall(function()
		local safezone = LocalPlayer.PlayerGui.hud.safezone.equipment.rods.scroll.safezone

		return safezone:FindFirstChild(v148) ~= nil or safezone:FindFirstChild(v149) ~= nil
	end)

	if ok and result then
		return true
	end

	local ok2, result2 = pcall(function()
		local Value = workspace.PlayerStats[LocalPlayer.Name].T[LocalPlayer.Name].Stats.rod.Value

		return Value == v148 or Value == v149
	end)

	if ok2 and result2 then
		return true
	end

	if not LocalPlayer.Backpack:FindFirstChild(v148) then
		if not LocalPlayer.Backpack:FindFirstChild(v149) then
			local Inventory, v157

			if not LocalPlayer.Character then
				Inventory = nil
				v157 = v14()

				if v157 then
					pcall(function()
						if v157.InventoryReplicator then
							Inventory = v157.InventoryReplicator:Index({ "Inventory" })
						else
							Inventory = v157.fetch("Inventory")
						end
					end)
				end

				if Inventory then
					for _, v in pairs(Inventory) do
						if type(v) == "table" and (v.name == v148 or v.name == v149) then
							return true
						end
					end
				end

				return false
			end

			if not LocalPlayer.Character:FindFirstChild(v148) then
				if not LocalPlayer.Character:FindFirstChild(v149) then
					Inventory = nil
					v157 = v14()

					if v157 then
						pcall(function()
							if v157.InventoryReplicator then
								Inventory = v157.InventoryReplicator:Index({ "Inventory" })
							else
								Inventory = v157.fetch("Inventory")
							end
						end)
					end

					if Inventory then
						for _, v in pairs(Inventory) do
							if type(v) == "table" and (v.name == v148 or v.name == v149) then
								return true
							end
						end
					end

					return false
				end
			end

			return true
		end
	end

	return true
end
local function v162()
	return v147("Shady Rod")
end
local function v163(p6)
	local Character = LocalPlayer.Character
	local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

	if not HumanoidRootPart then
		return
	end

	local CFrame_ = HumanoidRootPart.CFrame
	local AutoCast = _G.Config.AutoCast

	_G.Config.AutoCast = false
	task.wait(0.2)

	if p6 == "Fortune Rod" then
		HumanoidRootPart.CFrame = CFrame.new(-1508, 141, 750)
		task.wait(1.5)
	end

	local events = ReplicatedStorage:FindFirstChild("events")
	local purchase = events and events:FindFirstChild("purchase")

	if purchase then
		pcall(function()
			purchase:FireServer(p6, "Rod", nil, 1)
		end)
	end

	task.wait(1.5)
	HumanoidRootPart.CFrame = CFrame_
	task.wait(0.5)
	_G.Config.AutoCast = AutoCast
end
local function v170(p7)
	local v171 = p7:gsub("%s*Rod%s*$", "")
	local v172 = v171 .. " Rod"

	pcall(function()
		local RFRodEquip = ReplicatedStorage:WaitForChild("packages") and ReplicatedStorage.packages:WaitForChild("Net") and ReplicatedStorage.packages.Net:FindFirstChild("RF/Rod/Equip")

		if RFRodEquip and not RFRodEquip:InvokeServer(v172) then
			RFRodEquip:InvokeServer(v171)
		end
	end)
	task.wait(0.2)

	local Backpack = LocalPlayer:FindFirstChild("Backpack")
	local Character = LocalPlayer.Character
	local v176 = Backpack and (Backpack:FindFirstChild(v171) or Backpack:FindFirstChild(v172)) or Character and (Character:FindFirstChild(v171) or Character:FindFirstChild(v172))

	if v176 then
		local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

		if Humanoid then
			pcall(function()
				Humanoid:UnequipTools()
			end)
			task.wait(0.3)
			pcall(function()
				Humanoid:EquipTool(v176)
			end)
			task.wait(0.3)
			pcall(function()
				Humanoid:UnequipTools()
			end)
			task.wait(0.3)
			pcall(function()
				Humanoid:EquipTool(v176)
			end)
		end
	end
end
local function v178()
	local Character = LocalPlayer.Character
	local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

	if not HumanoidRootPart then
		return
	end

	local CFrame_ = HumanoidRootPart.CFrame
	local AutoCast = _G.Config.AutoCast

	_G.Config.AutoCast = false
	task.wait(0.2)
	HumanoidRootPart.CFrame = CFrame.new(-1215, 195.3, -1040)
	task.wait(1.5)
	pcall(function()
		local events = ReplicatedStorage:FindFirstChild("events")
		local purchase = events and events:FindFirstChild("purchase")

		if purchase then
			purchase:FireServer("Sundial Totem", "Item", nil, 1)
		end
	end)
	task.wait(1)
	HumanoidRootPart.CFrame = CFrame_
	task.wait(0.5)
	_G.Config.AutoCast = AutoCast
end
local function v185()
	local Character = LocalPlayer.Character
	local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

	if not HumanoidRootPart then
		return
	end

	local SundialTotem = LocalPlayer.Backpack:FindFirstChild("Sundial Totem")

	if not SundialTotem then
		return
	end

	local AutoCast = _G.Config.AutoCast

	_G.Config.AutoCast = false
	task.wait(0.2)
	SundialTotem.Parent = Character
	task.wait(0.5)
	pcall(function()
		SundialTotem:Activate()
	end)
	task.wait(4)

	if SundialTotem.Parent == Character then
		SundialTotem.Parent = LocalPlayer.Backpack
	end

	_G.Config.AutoCast = AutoCast
end
local function v190()
	local Character = LocalPlayer.Character
	local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

	if not HumanoidRootPart then
		return
	end

	local CFrame_ = HumanoidRootPart.CFrame
	local AutoCast = _G.Config.AutoCast

	_G.Config.AutoCast = false
	task.wait(0.2)
	HumanoidRootPart.CFrame = CFrame.new(-1067.4, 130.8, -1163.3)
	task.wait(1.5)

	local u195 = false

	pcall(function()
		local events = ReplicatedStorage:FindFirstChild("events")
		local purchase = events and events:FindFirstChild("purchase")

		if purchase then
			purchase:FireServer("Shady Rod", "Rod", "ShadyCoins", 1)
			u195 = true
		end
	end)

	if not u195 then
		pcall(function()
			local purchase = ReplicatedStorage:FindFirstChild("events") and ReplicatedStorage.events:FindFirstChild("purchase")

			if purchase then
				purchase:FireServer("Shady Rod", "Rod", nil, 1)
			end
		end)
	end

	task.wait(1.5)
	HumanoidRootPart.CFrame = CFrame_
	task.wait(0.5)
	_G.Config.AutoCast = AutoCast
end
local function v199()
	local Character = LocalPlayer.Character
	local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

	if not HumanoidRootPart then
		return
	end

	local CFrame_ = HumanoidRootPart.CFrame
	local AutoCast = _G.Config.AutoCast

	_G.Config.AutoCast = false
	task.wait(0.2)
	HumanoidRootPart.CFrame = CFrame.new(-2997, -1023, 6067)
	task.wait(1.5)
	pcall(function()
		local npcs = workspace:FindFirstChild("world") and workspace.world:FindFirstChild("npcs")

		npcs = npcs and (workspace.world.npcs:FindFirstChild("Shady Merchant") or workspace:FindFirstChild("Shady Merchant")) or workspace:FindFirstChild("Shady Merchant")

		if npcs then
			local ProximityPrompt = npcs:FindFirstChildWhichIsA("ProximityPrompt", true)

			if ProximityPrompt and ProximityPrompt.Enabled then
				pcall(function()
					ProximityPrompt:InputHoldBegin()
					ProximityPrompt.HoldDuration = 0
					ProximityPrompt:InputHoldEnd()
				end)
			end
		end
	end)
	task.wait(0.5)
	pcall(function()
		local RFDialogInteract = ReplicatedStorage:WaitForChild("packages"):WaitForChild("Net"):WaitForChild("RF/DialogInteract")

		if RFDialogInteract then
			RFDialogInteract:InvokeServer(1, 1)
		end
	end)
	task.wait(0.2)
	pcall(function()
		local purchase = ReplicatedStorage:FindFirstChild("events") and ReplicatedStorage.events:FindFirstChild("purchase")

		if purchase then
			purchase:FireServer("Shady Rod", "Rod", nil, 1)
		end
	end)
	task.wait(1.5)
	HumanoidRootPart.CFrame = CFrame_
	task.wait(0.5)
	_G.Config.AutoCast = AutoCast
end
local function v208(p8)
	if not t1.StatusCallback then
		return
	end

	pcall(function()
		local v209 = v17()
		local v210 = v29()
		local v211 = v41()
		local v212 = v142()
		local v213 = getBazaarStatus()
		local u214 = false

		pcall(function()
			u214 = ReplicatedStorage.world.cycle.Value == "Day"
		end)

		local v215 = v212 and 150000 or 152000
		local s1

		if v213.BazaarUnlocked then
			s1 = "Open ✓"
		elseif v213.FindFiguresDone then
			s1 = "Quest 1 ✓ | Quest 2 ✗"
		else
			s1 = "Not open"
		end

		local s2 = [[• Level: %d/50 [%s]
• Gold Coins: %s/%s [%s]
• Shady Coins: %s/%s [%s]
• Sundial Totem: %s
• Bazaar: %s
• Time: %s

Status: %s]]
		local v218 = v209
		local v219 = v209 >= 50 and "OK" or "NOT READY"
		local v220 = v11(v210)
		local v221 = v11(v215)
		local v222 = v210 >= v215 and "OK" or "NOT READY"
		local v223 = v11(v211)
		local v224 = string.format(s2, v218, v219, v220, v221, v222, v223, v11(4000), v211 >= 4000 and "OK" or "NOT READY", v212 and "Available" or "Unavailable (requires 2k C$)", s1, u214 and "Day" or "Night", p8 or "Checking...")

		t1.StatusCallback(v224)
	end)
end
local function v225()
	if _G.Config then
		_G.Config.AutoCast = true
		_G.Config.AutoReel = true
		_G.Config.InstantReel = true
		_G.Config.InstantCast = true
		_G.Config.AutoShake = true
		_G.Config.AutoPerfectCatch = true
		_G.Config.AutoSell = true
		_G.Config.isEquipRpd = true

		if _G.Config.FishingPosition ~= nil then
			_G.Config.FishingPosition = vector3
		end

		if _G.Config.OverridePosition ~= nil then
			_G.Config.OverridePosition = vector3
		end

		if _G.Config.CastPosition ~= nil then
			_G.Config.CastPosition = vector3
		end
	end

	v126()
end
local function v226(p9)
	return _G.getMod and _G.getMod(p9) or nil
end
local function v236()
	if _G.Config then
		_G.Config.AutoCast = true
		_G.Config.AutoReel = true
		_G.Config.InstantReel = true
		_G.Config.InstantCast = true
		_G.Config.AutoShake = true
		_G.Config.AutoPerfectCatch = true
		_G.Config.AutoSell = true
		_G.Config.isEquipRpd = true
		pcall(function()
			local AutoSell = v226("AutoSell")

			if AutoSell then
				task.spawn(function()
					AutoSell.AutoSell()
				end)
			end
		end)
		pcall(function()
			local MiscFishing = v226("MiscFishing")

			if MiscFishing then
				task.spawn(function()
					MiscFishing.AutoEquipRod(true)
				end)
			end
		end)

		if _G.Config.FishingPosition ~= nil then
			_G.Config.FishingPosition = vector32
		end

		if _G.Config.OverridePosition ~= nil then
			_G.Config.OverridePosition = vector32
		end

		if _G.Config.CastPosition ~= nil then
			_G.Config.CastPosition = vector32
		end
	end

	task.wait(0.1)

	if _G.AutoSellTeleporting then
		return
	end

	v129()
end
local function v239(p10)
	local world = workspace:FindFirstChild("world")
	local npcs = world and world:FindFirstChild("npcs")

	if npcs then
		local v242 = npcs:FindFirstChild(p10)

		if v242 then
			return v242
		end
	end

	return workspace:FindFirstChild(p10, true)
end
local function v243(p11)
	local Character = LocalPlayer.Character
	local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

	if not HumanoidRootPart then
		return nil
	end

	local Todd

	if p11 == "Todd" then
		HumanoidRootPart.CFrame = CFrame.new(499, 159, 218)
		task.wait(1)
		Todd = v239("Todd")
	else
		Todd = v239(p11)
	end

	if not Todd then
		return nil
	end

	local CFrame_

	if Todd:IsA("BasePart") then
		CFrame_ = Todd.CFrame
	elseif Todd:IsA("Model") then
		CFrame_ = Todd:GetPivot()
	end

	if CFrame_ then
		if p11 ~= "Todd" then
			HumanoidRootPart.CFrame = CFrame_ * CFrame.new(0, 0, 3)
		end

		task.wait(1)
		pcall(function()
			if workspace.CurrentCamera then
				workspace.CurrentCamera.CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position, CFrame_.Position)
			end
		end)
		task.wait(0.2)
	end

	return Todd
end
local function v248()
	local function v249()
		local PlayerStats = workspace:FindFirstChild("PlayerStats")
		local LocalPlayerName = PlayerStats

		LocalPlayerName = LocalPlayerName and PlayerStats:FindFirstChild(LocalPlayer.Name)

		local T = LocalPlayerName and LocalPlayerName:FindFirstChild("T")
		local LocalPlayerName2 = T and T:FindFirstChild(LocalPlayer.Name)
		local QuestActive = LocalPlayerName2 and LocalPlayerName2:FindFirstChild("QuestActive")

		return QuestActive and QuestActive:FindFirstChild("Bazaar_FindFigures") ~= nil
	end

	local ok, result = pcall(v249)
	local v257 = ok and result

	return v257
end
local function v258()
	local Todd = v243("Todd")

	if not Todd then
		return false
	end

	local ProximityPrompt = Todd:FindFirstChildWhichIsA("ProximityPrompt", true)

	if not ProximityPrompt or not ProximityPrompt.Enabled then
		return false
	end

	pcall(function()
		ProximityPrompt:InputHoldBegin()
		ProximityPrompt.HoldDuration = 0
		ProximityPrompt:InputHoldEnd()
	end)
	task.wait(1)
	pcall(function()
		table.pack(game:GetService("ReplicatedStorage").packages.Net["RF/DialogInteract"]:InvokeServer(5, 1))
		table.unpack({ "figures_accept" })
	end)

	return true
end
local function v261()
	local Todd = v243("Todd")

	if not Todd then
		return false
	end

	local ProximityPrompt = Todd:FindFirstChildWhichIsA("ProximityPrompt", true)

	if ProximityPrompt then
		if ProximityPrompt.Enabled then
			pcall(function()
				ProximityPrompt:InputHoldBegin()
				ProximityPrompt.HoldDuration = 0
				ProximityPrompt:InputHoldEnd()
			end)
			task.wait(1)

			local RFDialogInteract = ReplicatedStorage:FindFirstChild("packages") and ReplicatedStorage.packages:FindFirstChild("Net") and ReplicatedStorage.packages.Net:FindFirstChild("RF/DialogInteract")

			if RFDialogInteract then
				pcall(function()
					RFDialogInteract:InvokeServer(1, 7)
				end)
				task.wait(0.5)
				pcall(function()
					RFDialogInteract:InvokeServer(1, 8)
				end)
				task.wait(0.5)
			end

			return true
		end
	end

	return false
end
local function v265(p12, p13)
	local v266 = v243(p12)

	if not v266 then
		return false
	end

	local ProximityPrompt = v266:FindFirstChildWhichIsA("ProximityPrompt", true)

	if not ProximityPrompt or not ProximityPrompt.Enabled then
		return false
	end

	pcall(function()
		ProximityPrompt:InputHoldBegin()
		ProximityPrompt.HoldDuration = 0
		ProximityPrompt:InputHoldEnd()
	end)
	task.wait(1)

	local v268 = p13

	if p12 == "Todd" then
		v268 = 5
	end

	if v268 then
		pcall(function()
			local RFDialogInteract = ReplicatedStorage:FindFirstChild("packages") and ReplicatedStorage.packages:FindFirstChild("Net") and ReplicatedStorage.packages.Net:FindFirstChild("RF/DialogInteract")

			if RFDialogInteract then
				RFDialogInteract:InvokeServer(v268, 1)
			end
		end)
		task.wait(0.5)
	end

	return true
end
local function v270(p14)
	local tagged = game:GetService("CollectionService"):GetTagged("ShadyFigure")

	for _, v in ipairs(tagged) do
		local v274 = v.Name:lower()

		if p14 == "Fisher" and (v274 == "lantern figure" or v274 == "fisher") then
			return v
		end

		if p14 == "Diver" and (v274 == "diver" or v274 == "diver figure") then
			return v
		end

		if p14 == "Watchman" and (v274 == "watchman" or v274 == "watchman figure") then
			return v
		end
	end

	local world = workspace:FindFirstChild("world")
	local npcs = world and world:FindFirstChild("npcs")

	if npcs then
		for _, child in ipairs(npcs:GetChildren()) do
			local v279 = child.Name:lower()

			if p14 == "Fisher" and (v279 == "lantern figure" or v279 == "fisher") then
				return child
			end

			if p14 == "Diver" and (v279 == "diver" or v279 == "diver figure") then
				return child
			end

			if p14 == "Watchman" and (v279 == "watchman" or v279 == "watchman figure") then
				return child
			end
		end
	end

	for _, child in ipairs(workspace:GetChildren()) do
		if child:IsA("Model") then
			local v282 = child.Name:lower()

			if p14 == "Fisher" and (v282 == "lantern figure" or v282 == "fisher") then
				return child
			end

			if p14 == "Diver" and (v282 == "diver" or v282 == "diver figure") then
				return child
			end

			if p14 == "Watchman" and (v282 == "watchman" or v282 == "watchman figure") then
				return child
			end
		end
	end

	return nil
end
local function v283(p15)
	local Backpack = LocalPlayer:FindFirstChild("Backpack")

	if Backpack then
		local v285 = Backpack:FindFirstChild(p15)

		if v285 and v285:FindFirstChild("link") then
			pcall(function()
				local REBackpackEquip = ReplicatedStorage:WaitForChild("packages"):WaitForChild("Net"):WaitForChild("RE/Backpack/Equip")

				if REBackpackEquip then
					REBackpackEquip:FireServer(v285.link.Value)
				end
			end)
			task.wait(0.2)
		end
	end
end
local function v287(p16)
	local Character = LocalPlayer.Character
	local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
	local Backpack = LocalPlayer:FindFirstChild("Backpack")

	if Humanoid and Backpack then
		local v291 = Backpack:FindFirstChild(p16)

		if v291 then
			Humanoid:EquipTool(v291)
			task.wait(0.2)
		end
	end
end
local function v292()
	local v293

	for _, v in ipairs({
		"..?",
		"Some Shady Guy",
		"ShadyLighthouseFigure",
		"Lighthouse Figure"
	}) do
		v293 = workspace:FindFirstChild(v, true)

		if v293 then
			break
		end
	end

	if not v293 then
		return false
	end

	local HumanoidRootPart = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

	if not HumanoidRootPart then
		return false
	end

	HumanoidRootPart.CFrame = v293:GetPivot() * CFrame.new(0, 0, 3)
	task.wait(1)
	pcall(function()
		if workspace.CurrentCamera then
			workspace.CurrentCamera.CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position, v293:GetPivot().Position)
		end
	end)
	task.wait(0.2)

	local ProximityPrompt = v293:FindFirstChildWhichIsA("ProximityPrompt", true)

	if not ProximityPrompt or not ProximityPrompt.Enabled then
		return false
	end

	pcall(function()
		ProximityPrompt:InputHoldBegin()
		ProximityPrompt.HoldDuration = 0
		ProximityPrompt:InputHoldEnd()
	end)
	task.wait(1.5)
	pcall(function()
		table.pack(game:GetService("ReplicatedStorage").packages.Net["RF/DialogInteract"]:InvokeServer(7, 1))
		table.unpack({ "challenge_done" })
	end)
	task.wait(1)

	return true
end
local function v298()
	local HumanoidRootPart = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

	if not HumanoidRootPart then
		return false
	end

	HumanoidRootPart.CFrame = CFrame.new(686, 139, 321)
	task.wait(1.5)

	local v300

	for _, v in ipairs({
		"Bazaar Guard",
		"Bazaar guard",
		"Guard"
	}) do
		v300 = workspace:FindFirstChild(v, true)

		if v300 then
			break
		end
	end

	if not v300 then
		_G.BazaarGuardTalked = true

		return false
	end

	pcall(function()
		if workspace.CurrentCamera then
			workspace.CurrentCamera.CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position, v300:GetPivot().Position)
		end
	end)
	task.wait(0.2)

	local ProximityPrompt = v300:FindFirstChildWhichIsA("ProximityPrompt", true)

	if not ProximityPrompt or not ProximityPrompt.Enabled then
		_G.BazaarGuardTalked = true

		return true
	end

	pcall(function()
		ProximityPrompt:InputHoldBegin()
		ProximityPrompt.HoldDuration = 0
		ProximityPrompt:InputHoldEnd()
	end)
	task.wait(1)
	pcall(function()
		game:GetService("ReplicatedStorage").packages.Net["RF/DialogInteract"]:InvokeServer(1, 1)
	end)
	task.wait(1)
	_G.BazaarGuardTalked = true

	return true
end
local function v304()
	if u7 then
		return
	end

	u7 = true
	task.spawn(function()
		while _G.Config do
			if not _G.Config.AutoQuestShady then
				break
			end

			task.wait(1)
			pcall(function()
				if _G.AutoSellTeleporting then
					v208("Waiting for AutoSell merchant...")

					return
				end

				if v162() then
					v208("Shady Rod already owned! ✓")
					_G.Config.AutoQuestShady = false

					return
				end

				if v29() >= 11000 and not v147("Fortune Rod") then
					v208("Buying Fortune Rod...")
					v163("Fortune Rod")
					task.wait(1.5)
				end

				if v147("Fortune Rod") then
					local s4 = ""

					pcall(function()
						s4 = workspace.PlayerStats[LocalPlayer.Name].T[LocalPlayer.Name].Stats.rod.Value
					end)

					if s4 ~= "Fortune Rod" and s4 ~= "Shady Rod" then
						v208("Equipping Fortune Rod...")
						v170("Fortune Rod")
						task.wait(1)
					end
				end

				local v306 = v17()
				local v307 = v29()
				local v308 = v41()
				local v309 = v142()
				local v310 = getBazaarStatus()

				if v310.BazaarUnlocked then
					if v310.LighthouseDone and not v310.BazaarUnlocked then
						local v311 = v309 and 150000 or 152000

						if not (v306 < 50) and not (v307 < v311) then
							v208("Talking to the Bazaar Guard...")
							v298()
							task.wait(2)

							return
						end

						v208(string.format("Leveling/farming in Moosewood (%d/50, %d/%d C$)...", v306, v307, v311))
						v236()

						return
					end

					if not (v308 >= 4000) then
						v208(string.format("Leveling/farming in Moosewood (%d/50, %d/%d C$)...", v306, v307, v309 and 150000 or 152000))
						v236()
						_G.Config.AutoCast = true
						_G.Config.AutoReel = true
						_G.Config.InstantReel = true
						_G.Config.InstantCast = true
						_G.Config.AutoShake = true
						_G.Config.AutoPerfectCatch = true
						_G.Config.AutoSell = true

						return
					end

					v208("Buying Shady Rod at the Bazaar...")
					v190()
					task.wait(2)

					if v162() then
						v208("Shady Rod acquired! ✓")
						_G.Config.AutoQuestShady = false
					end

					return
				end

				local v312 = getBazaarStatus()

				if v312.FoundLantern and v312.FoundDiver and v312.FoundWatchman then
					if v248() then
						v208("Found all figures! Equipping item...")
						pcall(function()
							local Net = ReplicatedStorage:WaitForChild("packages"):WaitForChild("Net")

							Net["RF/Lanterns/SetEquipped"]:InvokeServer("Tarnished Lantern")
							task.wait(0.2)
							Net["RF/AccessoryService/ToggleAccessory"]:InvokeServer("Crow Feather Charm")
							task.wait(0.2)
							Net["RE/Bobber/Equip"]:FireServer("Barnacled Hook")
						end)
						task.wait(1.5)
						v208("Talking to Todd after equipping item...")
						v261()
						task.wait(2)

						return
					end

					if not v310.LighthouseDone then
						v208("Heading to the lighthouse for the riddle...")
						v292()
						task.wait(2)

						return
					end

					local v314 = v309 and 150000 or 152000

					if not (v306 < 50) and not (v307 < v314) then
						v208("Talking to the Bazaar Guard...")
						v298()
						task.wait(2)

						return
					end

					v208(string.format("Leveling/farming in Moosewood (%d/50, %d/%d C$)...", v306, v307, v314))
					v236()

					return
				end

				if not v248() then
					v208("Starting quest: talking to Todd...")
					v258()
					task.wait(2)

					return
				end

				local u315 = false

				pcall(function()
					u315 = ReplicatedStorage.world.cycle.Value == "Day"
				end)

				if u315 then
					if v142() then
						v208("Daytime: using a Sundial Totem for night...")
						v185()
						task.wait(3)

						return
					end

					v208("Daytime: waiting for night to find figures...")
					task.wait(2)

					return
				end

				v208("Looking for quest figures at night...")

				local Fisher = v270("Fisher")
				local Diver = v270("Diver")
				local Watchman = v270("Watchman")

				if Fisher and not v312.FoundLantern then
					v208("Found Fisher! Approaching...")
					v79(Fisher)
					task.wait(2)

					return
				end

				if Diver and not v312.FoundDiver then
					v208("Found Diver! Approaching...")
					v79(Diver)
					task.wait(2)

					return
				end

				if not Watchman or v312.FoundWatchman then
					return
				end

				v208("Found Watchman! Approaching...")
				v79(Watchman)
				task.wait(2)
			end)
		end

		u7 = false
	end)
end

t1.ForceOpenHatch = forceOpenHatch
t1.GetBazaarStatus = getBazaarStatus
t1.RefreshStatus = function(p17)
	v208(p17 or "Ready (enable the toggle to begin)")
end
t1.DebugShadyCoins = function()
	print("=== DEBUG SHADY COINS ===")

	local leaderstats = LocalPlayer:FindFirstChild("leaderstats")

	if leaderstats then
		for _, child in ipairs(leaderstats:GetChildren()) do
			print("[leaderstats]", child.Name, "=", child.Value)
		end
	end

	pcall(function()
		local v322 = workspace.PlayerStats[LocalPlayer.Name].T[LocalPlayer.Name]
		local Stats = v322:FindFirstChild("Stats")

		if Stats then
			for _, child in ipairs(Stats:GetChildren()) do
				local print_ = print
				local Name = child.Name
				local ok = pcall(function()
					return child.Value
				end)

				print_("[PlayerStats/Stats]", Name, "=", ok)
			end
		end

		local Cache = v322:FindFirstChild("Cache")

		if Cache then
			for _, child in ipairs(Cache:GetChildren()) do
				if not child.Name:lower():find("coin") then
					if not child.Name:lower():find("shady") then
						if not (child.Name:lower():find("bazaar") or child.Name == "sc") and child.Name ~= "S$" then
							continue
						end
					end
				end

				local print_ = print
				local Name = child.Name
				local ok = pcall(function()
					return child.Value
				end)

				print_("[PlayerStats/Cache]", Name, "=", ok)
			end
		end
	end)
	print("getShadyCoins() =", v41())
	print("=========================")
end
setmetatable(t1, {
	__call = function(p18, p19)
		_G.Config.AutoQuestShady = p19

		if p19 then
			v304()
		else
			v208("Inactive")
		end
	end
})

return t1
