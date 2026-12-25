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

local locations = _G.getMod("Utils")
local function isContainer(tool, selected)
    if not tool or not tool:IsA("Tool") then return false end
    if selected and tool.Name~=selected then return false end
    local name=tool.Name:lower()
    -- A rod with "Bait" in its name is never a container.
    if name:find("rod",1,true) then return false end
    return name:find("crate",1,true) or name:find("geode",1,true)
        or name:find("present",1,true) or name:find("barrel",1,true) or name:find("bait",1,true)
end
local function openOne(item, character, pack, valid)
    local function available()
        return valid() and LocalPlayer:FindFirstChild("Backpack")==pack
            and (item.Parent==pack or item.Parent==character)
    end
    return locations.WithBaitTurn(LocalPlayer,character,available,function(safe)
        local previous=character:FindFirstChildOfClass("Tool")
        if previous==item then previous=nil end
        local inserted=item.Parent==pack
        local originalEnabled=item.Enabled
        local ok,opened=pcall(function()
            if previous then
                previous.Parent=pack
                task.wait(.2)
            end
            if not safe() then return false end
            local held=character:FindFirstChildOfClass("Tool")
            if held and held~=item then return false end
            if inserted then
                item.Parent=character
                task.wait(.25)
            end
            if not safe() or item.Parent~=character then return false end
            item.Enabled=true
            item:Activate()
            task.wait(.65)
            return true
        end)
        -- Only release tools we moved. Never replace a manual selection or
        -- transfer a tool to the next character after a respawn.
        pcall(function()
            if item.Parent==character or item.Parent==pack then
                item.Enabled=originalEnabled
            end
        end)
        if LocalPlayer.Character==character and LocalPlayer:FindFirstChild("Backpack")==pack then
            if inserted and item.Parent==character then pcall(function() item.Parent=pack end) end
            if previous and previous.Parent==pack and not character:FindFirstChildOfClass("Tool") then
                previous.Parent=character
            end
        end
        if not ok then error(opened,0) end
        return opened
    end)
end
local function v5(selected, valid, single)
    local character=LocalPlayer.Character
    local pack=LocalPlayer:FindFirstChild("Backpack")
    if not character or not pack then return false end
    valid=valid or function() return true end
    local candidates={}
    for _,folder in ipairs({character,pack}) do
        for _,item in ipairs(folder:GetChildren()) do
            if isContainer(item,selected) then candidates[#candidates+1]=item end
        end
    end
    local opened=false
    for _,item in ipairs(candidates) do
        while valid() and LocalPlayer.Character==character and (item.Parent==pack or item.Parent==character) do
            local success,reason=openOne(item,character,pack,valid)
            if reason~="busy" then
                opened=opened or success
                break
            end
            task.wait(.1)
        end
        if single or not valid() then break end
    end
    return opened
end
local function v18(name)
    return locations.ShopDisplay(workspace:FindFirstChild("world"), LocalPlayer, name)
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

local function v37(name)
    return locations.ShopAnchor(name)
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

	if not Position then return false end
    local v65 = false

    local anchored = HumanoidRootPart.Anchored
    local ok, bought = pcall(function()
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

        return true
    end)
    if v65 then
        pcall(function() HumanoidRootPart.Anchored = anchored end)
        if LocalPlayer.Character == Character and Character:FindFirstChild("HumanoidRootPart") == HumanoidRootPart then
            pcall(v41, Character, CFrame_)
        end
    end
    if not ok then warn("[PLY] Bait shop failed: "..tostring(bought)); return false end
    return bought == true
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
local configuredBuyer
local function purchaseBait(name,amount)
    if configuredBuyer then return configuredBuyer(name,amount) end
    return nil,"Shop is not initialized."
end
local function v78()
	task.spawn(function()
		while task.wait(1.5) do
			if _G.Config and _G.Config.AutoBuyBait then
				local ok,err=pcall(function()
					local SelectedBait = _G.Config.SelectedBait or "Bait Crate"

					local bought=purchaseBait(SelectedBait, _G.Config.BuyBaitAmount or 1)
                    if bought~=true then
                        if bought==false then _G.Config.AutoBuyBait=false end
                        return
                    end

                    local function stillSelected()
                        local cfg=_G.Config
                        return cfg and cfg.AutoBuyBait and (cfg.SelectedBait or "Bait Crate")==SelectedBait
                    end
                    if stillSelected() and _G.Config.AutoOpenBaitCrate~=false
                        and (SelectedBait:find("Crate",1,true) or SelectedBait:find("Geode",1,true)) then
                        task.wait(.3)
                        local function shouldOpen()
                            return stillSelected() and _G.Config.AutoOpenBaitCrate~=false and not _G.Config.AutoOpenBait
                        end
                        -- The inventory loop already covers this purchase when enabled.
                        if shouldOpen() then v5(SelectedBait,shouldOpen,true) end
                    end
                    if stillSelected() and _G.Config.AutoEquipBait then
                        task.wait(.3)
                        if stillSelected() and _G.Config.AutoEquipBait then v75(SelectedBait) end
                    end
                end)
                if not ok then _G.Config.AutoBuyBait=false;warn("[PLY Bait] "..tostring(err)) end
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
	BuyBait = purchaseBait,
    SetBuyer=function(callback) assert(type(callback)=="function"); configuredBuyer=callback end,
	EquipBait = v75,
	OpenCrates = function() return v5() end,
    OpenNext = function(valid) return v5(nil,valid,true) end,
	BaitList = t2,
	CrateList = t1
}
