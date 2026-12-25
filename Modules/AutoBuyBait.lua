-- User-supplied deobfuscated source

local LocalPlayer = game:GetService("Players").LocalPlayer
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local t1 = {
	"Bait Crate",
	"Quality Bait Crate",
	"Tropical Bait Crate",
	"Festive Bait Crate",
	"Common Crate",
	"Carbon Crate",
	"Coral Geode",
	"Volcanic Geode"
}
local t2 = {
	"Bait Crate",
	"Quality Bait Crate",
	"Tropical Bait Crate",
	"Festive Bait Crate",
	"Common Crate",
	"Carbon Crate",
	"Coral Geode",
	"Volcanic Geode",
	"Worm",
	"Cricket",
	"Leech",
	"Minnow",
	"Firefly",
	"Shrimp",
	"Squid",
	"Sand Dollar",
	"Pearl",
	"Phantom Worm",
	"Enchanted Bait",
	"Seaside Sardine",
	"Truffle Worm",
	"Instant Catch Bait",
	"Deep Coral",
	"Magnet Bait",
	"Rapid Catch",
	"Night Shrimp",
	"Fish Head",
	"Super Flakes",
	"Golden Hook",
	"Maggot",
	"Shark Bait"
}

local function v5()
	pcall(function()
		local events = ReplicatedStorage:FindFirstChild("events")
		local PromptAmount = events and events:FindFirstChild("PromptAmount")

		if PromptAmount then
			PromptAmount.OnClientInvoke = function(p1, p2)
				local u8 = p2 or 1

				pcall(function()
					local DataController = require(ReplicatedStorage.client.legacyControllers.DataController)

					if DataController and DataController.InventoryReplicator then
						local n1 = 0

						for _, v in DataController.InventoryReplicator:TryIndex({ "Inventory" }) do
							if v.name == p1 then
								if not v.sub or not v.sub.Favourited then
									n1 += v.sub and v.sub.Stack or 1
								end
							end
						end

						if n1 > 0 then
							u8 = n1
						end
					end
				end)

				return math.clamp(u8, 1, 1000), true
			end
		end

		local Character = LocalPlayer.Character
		local Backpack = LocalPlayer:FindFirstChild("Backpack")

		if not Character or not Backpack then
			return
		end

		local Tool = Character:FindFirstChildOfClass("Tool")

		if Tool then
			if not Tool.Name:find("Crate") then
				if not Tool.Name:find("Geode") then
					if not Tool.Name:find("Bait") then
						Tool.Parent = Backpack
						task.wait(0.2)
					end
				end
			end
		end

		for _, child in ipairs(Backpack:GetChildren()) do
			if child:IsA("Tool") then
				if not child.Name:find("Crate") then
					if not child.Name:find("Geode") then
						if not child.Name:find("Bait") then
							continue
						end
					end
				end

				child.Parent = Character
				task.wait(0.25)
				child.Enabled = true
				child:Activate()
				task.wait(0.65)

				if child.Parent == Character then
					child.Parent = Backpack
				end
			end
		end
	end)
end
local function v18(p3)
	if not p3 then
		return nil, nil
	end

	local world = workspace:FindFirstChild("world")
	local interactables = world and world:FindFirstChild("interactables")

	if interactables then
		local v21 = interactables:FindFirstChild(p3)

		if v21 then
			local ProximityPrompt = v21:FindFirstChildWhichIsA("ProximityPrompt", true)
			local isBasePart = v21:IsA("BasePart") and v21 or v21:FindFirstChildWhichIsA("BasePart", true) or ProximityPrompt and ProximityPrompt.Parent

			if ProximityPrompt and isBasePart then
				return isBasePart, ProximityPrompt
			end
		end

		for _, descendant in ipairs(interactables:GetDescendants()) do
			if not descendant:IsA("ProximityPrompt") then
				continue
			end

			local v26 = descendant.Parent and descendant.Parent.Name:lower() or ""
			local v27 = descendant.ObjectText and descendant.ObjectText:lower() or ""
			local v28 = p3:lower()

			if v26:find(v28) or v27:find(v28) then
				local Parent = descendant.Parent:IsA("BasePart") and descendant.Parent

				return Parent or descendant.Parent:FindFirstChildWhichIsA("BasePart") or descendant.Parent, descendant
			end
		end
	end

	if world then
		for _, descendant in ipairs(world:GetDescendants()) do
			if not descendant:IsA("ProximityPrompt") then
				continue
			end

			local v32 = descendant.Parent and descendant.Parent.Name:lower() or ""
			local v33 = descendant.ObjectText and descendant.ObjectText:lower() or ""
			local v34 = p3:lower()

			if v32:find(v34) or v33:find(v34) then
				return descendant.Parent:IsA("BasePart") and descendant.Parent or descendant.Parent:FindFirstChildWhichIsA("BasePart") or descendant.Parent, descendant
			end
		end
	end

	return nil, nil
end
local function v35(p4)
	if not p4 then
		return
	end

	if fireproximityprompt then
		fireproximityprompt(p4)
	elseif p4.InputHoldBegin then
		p4:InputHoldBegin()
		task.wait(p4.HoldDuration or 0.1)
		p4:InputHoldEnd()
	end
end

local t3 = {
	["Bait Crate"] = Vector3.new(384.5, 135.5, 337.5),
	["Quality Bait Crate"] = Vector3.new(384.5, 135.5, 337.5),
	["Common Crate"] = Vector3.new(384.5, 135.5, 337.5),
	["Carbon Crate"] = Vector3.new(384.5, 135.5, 337.5),
	["Tropical Bait Crate"] = Vector3.new(-1480, 132, 715),
	["Coral Geode"] = Vector3.new(-185, 134, 1940),
	["Volcanic Geode"] = Vector3.new(-1930, 165, 310),
	["Festive Bait Crate"] = Vector3.new(2625, 135, 2370)
}

local function v37(p5)
	if not p5 then
		return nil
	end

	if t3[p5] then
		return t3[p5]
	end

	local v38 = p5:lower()

	for k, v in pairs(t3) do
		if k:lower() == v38 then
			return v
		end

		if k:lower():find(v38, 1, true) or v38:find(k:lower(), 1, true) then
			return v
		end
	end

	return Vector3.new(384.5, 135.5, 337.5)
end
local function v41(p6, p7)
	if p6 then
		if p7 then
			pcall(function()
				local HumanoidRootPart = p6:FindFirstChild("HumanoidRootPart")
				local Humanoid = p6:FindFirstChildOfClass("Humanoid")

				if HumanoidRootPart then
					HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
					HumanoidRootPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0)

					if Humanoid then
						Humanoid:ChangeState(Enum.HumanoidStateType.Running)
					end

					p6:PivotTo(p7)
					task.wait(0.05)
					HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
				end
			end)

			return
		end
	end
end
local function v44()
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

		local TweenService = game:GetService("TweenService")
		local Lighting = game:GetService("Lighting")
		local uiblur = Lighting:FindFirstChild("uiblur")
		local uicc = Lighting:FindFirstChild("uicc")

		if PlayerGui and PlayerGui:FindFirstChild("hud") then
			PlayerGui.hud.Enabled = true
		end

		if PlayerGui and PlayerGui:FindFirstChild("backpack") then
			PlayerGui.backpack.Enabled = true
		end

		if workspace.CurrentCamera then
			TweenService:Create(workspace.CurrentCamera, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
				FieldOfView = 70
			}):Play()
		end

		if uiblur then
			TweenService:Create(uiblur, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
				Size = 0
			}):Play()
			uiblur.Size = 0
		end

		if uicc then
			TweenService:Create(uicc, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
				Brightness = 0,
				Saturation = 0,
				TintColor = Color3.fromRGB(255, 255, 255)
			}):Play()
			uicc.Brightness = 0
			uicc.Saturation = 0
			uicc.TintColor = Color3.fromRGB(255, 255, 255)
		end
	end)
	task.delay(0.25, function()
		pcall(function()
			local Lighting = game:GetService("Lighting")
			local uiblur = Lighting:FindFirstChild("uiblur")

			if uiblur and uiblur.Size > 0 then
				uiblur.Size = 0
			end

			local uicc = Lighting:FindFirstChild("uicc")

			if uicc then
				uicc.Brightness = 0
				uicc.Saturation = 0
				uicc.TintColor = Color3.fromRGB(255, 255, 255)
			end

			if workspace.CurrentCamera and workspace.CurrentCamera.FieldOfView < 70 then
				workspace.CurrentCamera.FieldOfView = 70
			end
		end)
	end)
end
local function v56(p8, p9)
	local v57 = p9 or 1
	local v58 = p8 or "Bait Crate"
	local Character = LocalPlayer.Character
	local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

	if not HumanoidRootPart then
		return false
	end

	local CFrame_ = HumanoidRootPart.CFrame
	local v62, v63 = v18(v58)
	local Position

	if v62 then
		Position = v62:IsA("BasePart") and v62.Position or v62:GetPivot().Position
	else
		Position = v37(v58)
	end

	local v65 = false

	if Position then
		if (HumanoidRootPart.Position - Position).Magnitude > 15 then
			v65 = true
			pcall(function()
				LocalPlayer:RequestStreamAroundAsync(Position)
			end)
			v41(Character, CFrame.new(Position + Vector3.new(0, 2.5, 0)))
			HumanoidRootPart.Anchored = true

			local n2 = 0

			while not v63 do
				task.wait(0.1)
				n2 += 0.1
				v62, v63 = v18(v58)

				if v63 or not (n2 < 2) then
					break
				end
			end

			if v62 then
				v41(Character, CFrame.new((v62:IsA("BasePart") and v62.Position or v62:GetPivot().Position) + Vector3.new(0, 2.5, 0)))
			end
		end

		v44()
	end

	local events = ReplicatedStorage:FindFirstChild("events")
	local purchase = events and events:FindFirstChild("purchase")

	if not purchase then
		local Net = ReplicatedStorage:FindFirstChild("packages") and ReplicatedStorage.packages:FindFirstChild("Net")
		local RFPurchaseBait = Net and (Net:FindFirstChild("RF/PurchaseBait") or Net:FindFirstChild("RF/Bait/Purchase"))

		if not RFPurchaseBait or not pcall(function()
			for i = 1, v57 do
				if not _G.Config or not _G.Config.AutoBuyBait then
					break
				end

				RFPurchaseBait:InvokeServer(v58)

				if v57 > 1 then
					task.wait(0.1)
				end
			end
		end) then
			return false
		end

		return true
	end

	local v72 = v57

	while v72 > 0 and _G.Config and _G.Config.AutoBuyBait do
		local v73 = v72 > 50 and 50 or v72

		pcall(function()
			purchase:FireServer(v58, "Fish", nil, v73)
		end)
		v72 -= v73

		if v72 > 0 then
			task.wait(0.25)
		end
	end

	v44()

	if v65 and CFrame_ and Character and Character:FindFirstChild("HumanoidRootPart") then
		task.wait(0.2)

		local HumanoidRootPart2 = Character:FindFirstChild("HumanoidRootPart")

		if HumanoidRootPart2 then
			HumanoidRootPart2.Anchored = false
			v41(Character, CFrame_)
		end
	else
		HumanoidRootPart.Anchored = false
	end

	return true
end
local function v75(p10)
	local Net = ReplicatedStorage:FindFirstChild("packages") and ReplicatedStorage.packages:FindFirstChild("Net")
	local RFEquipBait = Net and (Net:FindFirstChild("RF/EquipBait") or Net:FindFirstChild("RF/Bait/Equip"))

	if RFEquipBait then
		pcall(function()
			RFEquipBait:InvokeServer(p10)
		end)
	end
end
local function v78()
	task.spawn(function()
		while task.wait(1.5) do
			if _G.Config and _G.Config.AutoBuyBait then
				pcall(function()
					local SelectedBait = _G.Config.SelectedBait or "Bait Crate"

					v56(SelectedBait, _G.Config.BuyBaitAmount or 1)

					if _G.Config.AutoOpenBaitCrate or SelectedBait:find("Crate") or SelectedBait:find("Geode") then
						task.wait(0.3)
						v5()
					end

					if _G.Config.AutoEquipBait then
						task.wait(0.3)
						v75(SelectedBait)
					end
				end)
			end
		end
	end)
end

v78()

return {
	Init = function()
	end,
	GetBaitList = function()
		return t2
	end,
	GetCrateList = function()
		return t1
	end,
	BuyBait = v56,
	EquipBait = v75,
	OpenCrates = v5,
	BaitList = t2,
	CrateList = t1
}
