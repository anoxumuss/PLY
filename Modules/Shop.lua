-- User-supplied deobfuscated source

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = game:GetService("Players").LocalPlayer

local function v3(p1)
	return _G.getMod and _G.getMod(p1) or nil
end
local function v13(p2, p3, p4, p5, cageSection, marketSection, Speed_Library)
    cageSection = cageSection or p3
    marketSection = marketSection or p3
	local purchase = ReplicatedStorage:WaitForChild("events"):WaitForChild("purchase")
	local u15
	local n1 = 1
	local t1 = {
		["Bait Crate"] = Vector3.new(315, 135, 335),
		["Quality Bait Crate"] = Vector3.new(-185, 134, 1940),
		["Common Crate"] = Vector3.new(384.5, 135.5, 337.5),
		["Carbon Crate"] = Vector3.new(384.5, 135.5, 337.5),
		["Tropical Bait Crate"] = Vector3.new(-935, 132, -1125),
		["Coral Geode"] = Vector3.new(-185, 134, 1940),
		["Volcanic Geode"] = Vector3.new(-1930, 165, 310),
		["Festive Bait Crate"] = Vector3.new(2625, 135, 2370),
		["Bloop Cosmetic Crate"] = Vector3.new(384.5, 135.5, 337.5),
		["Crab Cage"] = Vector3.new(465, 150, 235),
		GPS = Vector3.new(446, 150, 230),
		["Fish Radar"] = Vector3.new(387, 133, 258),
		["Basic Diving Gear"] = Vector3.new(387, 133, 258),
		Flippers = Vector3.new(387, 133, 258),
		Glider = Vector3.new(387, 133, 258),
		Firework = Vector3.new(387, 133, 258),
		["Fish Barrel"] = Vector3.new(465, 150, 235),
		Carrot = Vector3.new(266, 147, -146),
		["Advanced Glider"] = Vector3.new(19939, 1142, 5544),
		["Advanced Diving Gear"] = Vector3.new(-790.2, 130, -3103),
		["Super Flippers"] = Vector3.new(-1650, -215, -2850),
		Tidebreaker = Vector3.new(-1650, -215, -2850),
		["Conception Conch"] = Vector3.new(-105, -515, 1070),
		["The Depths Key"] = Vector3.new(-105, -515, 1070),
		["Enchant Relic"] = Vector3.new(-929, 224, -996),
		["Exalted Relic"] = Vector3.new(1310.5, -799.4, -82.7),
		["Cosmic Relic"] = Vector3.new(1310.5, -799.4, -82.7),
		["Sundial Totem"] = Vector3.new(-1215, 195.3, -1041),
		["Clearcast Totem"] = Vector3.new(701, 250, 305),
		["Tempest Totem"] = Vector3.new(20, 130, 1860),
		["Windset Totem"] = Vector3.new(2850, 180, 2700),
		["Smokescreen Totem"] = Vector3.new(2791, 140, -623),
		["Meteor Totem"] = Vector3.new(-1944, 275, 230),
		["Aurora Totem"] = Vector3.new(-1810, -135, -3280),
		["Eclipse Totem"] = Vector3.new(5967, 274, 839),
		["Blizzard Totem"] = Vector3.new(20147, 743, 5805),
		["Avalanche Totem"] = Vector3.new(2710, 140, 2480),
		["Starfall Totem"] = Vector3.new(-935, 132, -1125),
		["Shiny Totem"] = Vector3.new(-935, 132, -1125),
		["Sparkling Totem"] = Vector3.new(-935, 132, -1125),
		["Kraken Hunt Totem"] = Vector3.new(-935, 132, -1125),
		["Megalodon Hunt Totem"] = Vector3.new(-935, 132, -1125),
		["Scylla Hunt Totem"] = Vector3.new(-935, 132, -1125),
		["Flimsy Rod"] = Vector3.new(464.1, 150.5, 230.5),
		["Training Rod"] = Vector3.new(465, 150, 235),
		["Plastic Rod"] = Vector3.new(454.2, 150.5, 207.1),
		["Carbon Rod"] = Vector3.new(450.5, 150.5, 214.6),
		["Fast Rod"] = Vector3.new(458, 150.5, 218),
		["Lucky Rod"] = Vector3.new(446.8, 150.5, 222),
		["Long Rod"] = Vector3.new(480, 150, 250),
		["Mythical Rod"] = Vector3.new(389.5, 134.2, 305.8),
		["Midas Rod"] = Vector3.new(389.5, 134.2, 305.8),
		["Steady Rod"] = Vector3.new(-1480, 132, 715),
		["Fortune Rod"] = Vector3.new(-1508, 141, 750),
		["Rapid Rod"] = Vector3.new(-1475, 132, 720),
		["Magma Rod"] = Vector3.new(-1930, 165, 310),
		["Phoenix Rod"] = Vector3.new(-1930, 165, 310),
		["Shady Rod"] = Vector3.new(-1067.4, 130.8, -1163.3),
		["Magnet Rod"] = Vector3.new(-185, 134, 1940),
		["Wildflower Rod"] = Vector3.new(-185, 134, 1940),
		["The Lost Rod"] = Vector3.new(-935, 132, -1125),
		["Great Rod of Oscar"] = Vector3.new(2625, 135, 2370),
		["Scurvy Rod"] = Vector3.new(-2830, 214, 1510),
		["Reinforced Rod"] = Vector3.new(-1650, -215, -2850),
		["Trident Rod"] = Vector3.new(-1485, -225, -2200),
		["Brick Rod"] = Vector3.new(-1650, -215, -2850),
		["Nocturnal Rod"] = Vector3.new(-115, -515, 1070),
		["Aurora Rod"] = Vector3.new(-115, -515, 1070),
		["Haunted Rod"] = Vector3.new(-115, -515, 1070),
		["Destiny Rod"] = Vector3.new(985.2, 142.5, -1220),
		["Kings Rod"] = Vector3.new(1296.06, -802.01, -299.01),
		["Depthseeker Rod"] = Vector3.new(-4319.76, -603.71, 1716.2),
		["Champions Rod"] = Vector3.new(-4350, -603.71, 1730),
		["Stone Rod"] = Vector3.new(5965.37, 258.97, 223.25),
		["Relic Rod"] = Vector3.new(5740, 135, 420),
		["Precision Rod"] = Vector3.new(-3163.59, -753.32, 1860.06),
		["Wisdom Rod"] = Vector3.new(-3163.59, -753.32, 1860.06),
		["Voyager Rod"] = Vector3.new(-3163.59, -753.32, 1860.06),
		["Fungal Rod"] = Vector3.new(2791, 140, -623),
		["Heaven's Rod"] = Vector3.new(19980, 916, 5384),
		["Avalanche Rod"] = Vector3.new(20147, 743, 5805),
		["Rod of the Zenith"] = Vector3.new(-13810, -11541, 106.92),
		["Ruinous Oath"] = Vector3.new(-998.65, -335.17, -4886.02),
		["Sunken Rod"] = Vector3.new(-2500, -280, 1500),
		["Rod of the Depths"] = Vector3.new(732.13, -3363.06, -1628.91),
		["Challenger's Rod"] = Vector3.new(732.13, -3363.06, -1628.91),
		["Firefly Rod"] = Vector3.new(690, 135, -1693),
		["Daybreaker Rod"] = Vector3.new(-5160, 137.99, -1452.02),
		["Volcanic Rod"] = Vector3.new(-3136.28, -2010.89, 4056.85),
		["Poseidon Rod"] = Vector3.new(-4319.76, -603.71, 1716.2),
		["Zeus Rod"] = Vector3.new(-4319.76, -603.71, 1716.2),
		["Lucid Rod"] = Vector3.new(-3163.59, -753.32, 1860.06),
		["Frog Rod"] = Vector3.new(2791, 140, -623)
	}

	local function v18(p6)
		if not p6 then
			return nil
		end

		if p6:lower() == "reinforced crab cage" then return nil end
		if t1[p6] then
			return t1[p6]
		end

		local v19 = p6:lower()

		for k, v in pairs(t1) do
			if k:lower() == v19 then
				return v
			end

			if k:lower():find(v19, 1, true) or v19:find(k:lower(), 1, true) then
				return v
			end
		end

		if v19:find("crate") or v19:find("bait") then
			return Vector3.new(384.5, 135.5, 337.5)
		end

		return Vector3.new(387, 133, 258)
	end
	local function v22(p7, p8)
		if not p7 or not p8 then
			return
		end

		pcall(function()
			local HumanoidRootPart = p7:FindFirstChild("HumanoidRootPart")
			local Humanoid = p7:FindFirstChildOfClass("Humanoid")

			if HumanoidRootPart then
				HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
				HumanoidRootPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0)

				if Humanoid then
					Humanoid:ChangeState(Enum.HumanoidStateType.Running)
				end

				p7:PivotTo(p8)
				task.wait(0.05)
				HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			end
		end)
	end
	local function v25(p9)
		if not p9 then
			return nil, nil
		end

		local world = workspace:FindFirstChild("world")
		local interactables = world and world:FindFirstChild("interactables")
        -- Never use a regular cage, a placed trap, or an unrelated world prompt.
        if p9 == "Reinforced Crab Cage" then
            if not interactables then return nil, nil end
            local best, prompt, distance
            local root = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            if not root then return nil, nil end
            for _, obj in ipairs(interactables:GetDescendants()) do
                if obj:IsA("ProximityPrompt") and obj.Enabled then
                    local part = obj:FindFirstAncestorWhichIsA("BasePart")
                    local node = obj.Parent
                    local exact = obj.ObjectText == p9
                    while node and node ~= interactables do
                        if node.Name == p9 then exact = true; break end
                        node = node.Parent
                    end
                    if exact and part and part:IsDescendantOf(interactables) then
                        local d = (root.Position - part.Position).Magnitude
                        if not distance or d < distance then best, prompt, distance = part, obj, d end
                    end
                end
            end
            return best, prompt
        end

		if interactables then
			local v28 = interactables:FindFirstChild(p9)

			if v28 then
				local ProximityPrompt = v28:FindFirstChildWhichIsA("ProximityPrompt", true)
				local isBasePart = v28:IsA("BasePart") and v28 or v28:FindFirstChildWhichIsA("BasePart", true) or ProximityPrompt and ProximityPrompt.Parent

				if ProximityPrompt and isBasePart then
					return isBasePart, ProximityPrompt
				end
			end

			for _, descendant in ipairs(interactables:GetDescendants()) do
				if descendant:IsA("ProximityPrompt") then
					local v33 = descendant.Parent and descendant.Parent.Name:lower() or ""
					local v34 = descendant.ObjectText and descendant.ObjectText:lower() or ""
					local v35 = p9:lower()

					if not v33:find(v35) and not v34:find(v35) then
						continue
					end

					local Parent = descendant.Parent:IsA("BasePart") and descendant.Parent or descendant.Parent:FindFirstChildWhichIsA("BasePart")

					return Parent or descendant.Parent, descendant
				end
			end
		end

		if world then
			for _, descendant in ipairs(world:GetDescendants()) do
				if descendant:IsA("ProximityPrompt") then
					local v39 = descendant.Parent and descendant.Parent.Name:lower() or ""
					local v40 = descendant.ObjectText and descendant.ObjectText:lower() or ""
					local v41 = p9:lower()

					if v39:find(v41) or v40:find(v41) then
						return descendant.Parent:IsA("BasePart") and descendant.Parent or descendant.Parent:FindFirstChildWhichIsA("BasePart") or descendant.Parent, descendant
					end
				end
			end
		end

		return nil, nil
	end
	local function v42(p10)
		if not p10 then
			return
		end

		if fireproximityprompt then
			fireproximityprompt(p10)
		elseif p10.InputHoldBegin then
			p10:InputHoldBegin()
			task.wait(p10.HoldDuration or 0.1)
			p10:InputHoldEnd()
		end
	end
	local function v43()
		local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")

		if not PlayerGui then
			return false
		end

		local hud = PlayerGui:FindFirstChild("hud")

		if hud and hud:FindFirstChild("safezone") then
			local safezone = hud.safezone

			for _, v in ipairs({
				"prompt",
				"Prompt",
				"dialogue",
				"Dialogue",
				"merchant",
				"Merchant",
				"confirm",
				"Confirm",
				"purchase",
				"Purchase",
				"buying"
			}) do
				local v49 = safezone:FindFirstChild(v)

				if v49 and v49:IsA("GuiObject") and v49.Visible then
					return true
				end
			end
		end

		for _, v in ipairs({
			"prompt",
			"Prompt",
			"PurchasePrompt",
			"purchase",
			"dialogue",
			"Dialogue",
			"Merchant",
			"ItemPrompt",
			"Confirm"
		}) do
			local v52 = PlayerGui:FindFirstChild(v)

			if v52 then
				if v52:IsA("ScreenGui") and v52.Enabled then
					return true
				end

				if v52:IsA("GuiObject") and v52.Visible then
					return true
				end
			end
		end

		for _, child in ipairs(PlayerGui:GetChildren()) do
			if child:IsA("ScreenGui") and child.Enabled and child.Name ~= "ShielD_UI" then
				if child.Name:find("Notification") then
					continue
				end

				local prompt = child:FindFirstChild("prompt", true) or child:FindFirstChild("Prompt", true) or child:FindFirstChild("dialogue", true) or child:FindFirstChild("Dialogue", true)

				if prompt and prompt:IsA("GuiObject") and prompt.Visible then
					return true
				end
			end
		end

		return false
	end
	local function v56(p11, p12, p13)
		local v57 = p12 or "Item"
		local v58 = p13 or 100
		local prompt = ReplicatedStorage:FindFirstChild("events") and ReplicatedStorage.events:FindFirstChild("prompt")

		if not prompt then
			return
		end

		local Character = LocalPlayer.Character
		local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
		local v62, v63 = v25(p11)
        if p11 == "Reinforced Crab Cage" and not v62 then
            local message = "Reinforced cage display not found nearby. Visit the vendor and try again."
            if Speed_Library then Speed_Library:SetNotification({Title="Shop",Content=message,Delay=7}) else warn(message) end
            return
        end

		if not v62 then
			local v64 = v18(p11)

			if v64 and Character and HumanoidRootPart then
				pcall(function()
					LocalPlayer:RequestStreamAroundAsync(v64)
				end)
				v22(Character, CFrame.new(v64 + Vector3.new(0, 2.5, 0)))
				task.wait(0.5)
				v62, v63 = v25(p11)
			end
		end

		local v65 = v58

		if p11 == "Bait Crate" then
			v65 = 75
		end

		if v63 then
			v42(v63)
		elseif firesignal then
			firesignal(prompt.OnClientEvent, p11, v65, v57, nil, v62)
		end
	end
	local function v66()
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
	local function v78()
		local ok, result = pcall(function()
			return require(ReplicatedStorage.client.legacyControllers.CurrencyController):Get()
		end)

		if ok and typeof(result) == "number" then
			return result
		end

		local leaderstats = LocalPlayer:FindFirstChild("leaderstats")

		if leaderstats then
			local exitTo
			local v83

			for _, child in ipairs(leaderstats:GetChildren()) do
				if child:IsA("ValueBase") then
					if child.Name == "C$" then
						v83 = child
						exitTo = 1

						break
					end

					if child.Name:lower():find("coin") then
						v83 = child
						exitTo = 1

						break
					elseif child.Name:lower():find("money") then
						v83 = child
						exitTo = 1

						break
					end
				end
			end

			if exitTo == 1 then
				local v86 = tonumber(v83.Value) or 0

				return v86
			end
		end

		return -1
	end
    local function purchaseCategory(name, fallback)
        local ok,library=pcall(function()
            return require(ReplicatedStorage.shared.modules.library)
        end)
        if ok and type(library)=="table" then
            for _,entry in ipairs({
                {"Item","items"},{"Fish","fish"},{"Utility","utilities"},
                {"Rod","rods"},{"Bait","bait"},{"Spear","spears"},{"Lantern","lanterns"},
            }) do
                local catalogue=library[entry[2]]
                if type(catalogue)=="table" and type(catalogue[name])=="table" then return entry[1]end
            end
        end
        return fallback
    end
    local purchaseBusy=false
    local uncertainSpecial={}
    local specialRoutes={
        ["Aurora Totem"]="AuroraTotem/Purchase",
        ["Northstar Nuke"]="NorthstarNuke/Purchase",
    }
    local function invokeSpecial(route,context)
        local net=require(ReplicatedStorage.packages.Net)
        local remote=net:RemoteFunction(route)
        local reply={done=false}
        task.spawn(function()
            local ok,accepted,message=pcall(function()return remote:InvokeServer(context)end)
            reply.ok,reply.accepted,reply.message=ok,accepted,message
            reply.done=true
        end)
        local deadline=os.clock()+15
        while not reply.done and os.clock()<deadline do task.wait(.05)end
        if not reply.done then return false,"Purchase response timed out; outcome is unknown.",true end
        if not reply.ok then return false,"Purchase request failed; outcome is unknown.",true end
        if reply.accepted~=true then
            return false,type(reply.message)=="string" and reply.message or "The game rejected this purchase.",false
        end
        return true
    end
    local function v87(name, category, quantity)
        if purchaseBusy then return false,"A purchase is already in progress." end
        if uncertainSpecial[name] then
            return false,"A previous special purchase has an unknown outcome. Rejoin and check inventory before buying again."
        end
        quantity=tonumber(quantity)
        if type(name)~="string" or name=="" or type(category)~="string"
            or not quantity or quantity~=quantity or quantity==math.huge or quantity==-math.huge
            or quantity<1 or quantity>1000 or quantity%1~=0 then
            warn("[PLY Shop] Select an item and a whole-number quantity from 1 to 1000.")
            return false,"Invalid purchase."
        end
        category=purchaseCategory(name,category)
        purchaseBusy=true
        local completed=0
        local ok,reason=xpcall(function()
            local utils=require(ReplicatedStorage.shared.utils.FischUtils)
            local data=require(ReplicatedStorage.client.legacyControllers.DataController)
            local function count()
                local replicator=data.InventoryReplicator
                if not replicator or type(replicator.TryIndex)~="function" then return nil end
                local entries=replicator:TryIndex({"Inventory"})
                if type(entries)~="table" then return nil end
                local total=0
                for _,entry in pairs(entries)do
                    if type(entry)=="table" and entry.name==name then
                        local stack=type(entry.sub)=="table" and entry.sub.Stack or 1
                        total=total+(type(stack)=="number" and stack or 1)
                    end
                end
                return total
            end
            -- Check the game's own current requirements, not guessed price/type rules.
            local allowed,message,metadata=utils.CanPurchase(LocalPlayer,category,name)
            if not allowed then error(message or "The game does not allow this purchase.",0)end
            if type(metadata)~="table" then error("Purchase metadata unavailable.",0)end
            local specialRoute=specialRoutes[name]
            local char=LocalPlayer.Character
            local hrp=char and char:FindFirstChild("HumanoidRootPart")
            if not hrp then error("Character is not ready.",0)end
            local display=v25(name)
            if name=="Reinforced Crab Cage" and not display then
                error("Reinforced cage display not found nearby. Visit the vendor and try again.",0)
            end
            local position
            if display then
                position=display:IsA("BasePart") and display.Position or display:GetPivot().Position
            else
                position=v18(name)
            end
            if position and (hrp.Position-position).Magnitude>15 then
                pcall(function()LocalPlayer:RequestStreamAroundAsync(position)end)
                v22(char,CFrame.new(position+Vector3.new(0,2.5,0)))
                task.wait(.4)
            end
            if specialRoute then
                display=v25(name)
                if not display then
                    error("The special purchase display is not loaded. Visit the vendor and retry.",0)
                end
            end
            while completed<quantity do
                if LocalPlayer.Character~=char then error("Character changed; purchase stopped.",0)end
                local canBuy,why=utils.CanPurchase(LocalPlayer,category,name)
                if not canBuy then error(why or "Purchase requirements changed.",0)end
                local before=count()
                if before==nil then error("Inventory is not loaded; no purchase sent.",0)end
                local batch=specialRoute and 1 or math.min(quantity-completed,50)
                if specialRoute then
                    local accepted,why,uncertain=invokeSpecial(specialRoute,display)
                    if uncertain then uncertainSpecial[name]=true end
                    if not accepted then error(why,0)end
                    completed=completed+1
                else
                    purchase:FireServer(name,category,nil,batch)
                local deadline=os.clock()+5
                local after
                repeat
                    task.wait(.1)
                    after=count()
                until (after and after>before) or os.clock()>=deadline or LocalPlayer.Character~=char
                if not after or after<=before then
                    error("No inventory confirmation for "..name..". The server may have rejected it; no blind retry was sent.",0)
                end
                local received=math.min(after-before,batch)
                completed=completed+received
                if received<batch then error("Partial purchase confirmed; stopped to avoid overbuying.",0)end
                end
            end
        end,function(err)return tostring(err)end)
        purchaseBusy=false
        local message=ok and ("Confirmed "..completed.." × "..name..".") or ("Confirmed "..completed.."/"..quantity..". "..tostring(reason))
        if Speed_Library and Speed_Library.SetNotification then
            Speed_Library:SetNotification({Title="Shop",Content=message,Delay=8})
        else warn("[PLY Shop] "..message)end
        return ok,message
    end

	p2:AddParagraph({
		Title = "Bait purchases",
		Content = "Orders are split into batches of up to 50. Each batch waits for inventory confirmation."
	})
	p2:AddDropdown({
		Title = "Select Bait",
		Content = "Choose a Bait to Purchase",
		Multi = false,
		Options = {
			"Common Crate",
			"Tropical Bait Crate",
			"Carbon Crate",
			"Bait Crate",
			"Quality Bait Crate",
			"Coral Geode",
			"Volcanic Geode",
			"Festive Bait Crate",
			"Ancient Crate",
			"Fish Head Crate"
		},
		Callback = function(p17)
			u15 = p17
		end
	})
	p2:AddInput({
		Title = "Buy Amount",
		Content = "Amount To Buy Bait",
		Value = "1",
		Callback = function(p18)
			local v120 = tonumber(p18)

			if v120 then
				n1 = v120
			end
		end
	})
	p2:AddButton({
		Title = "Buy Bait Crate",
		Content = "Purchase selected crate",
		Callback = function()
			if not u15 then
				return
			end

			task.spawn(function()
				v87(u15, "Fish", n1)
			end)
		end
	})
	p2:AddButton({
		Title = "Open Prompt (Dialog)",
		Content = "Open the standard purchase dialog.",
		Callback = function()
			if u15 then
				v56(u15, "Fish", 75)

				return
			end
		end
	})
	p2:AddSeperator({
		Title = "Auto Buy Bait (NPC)"
	})
	p2:AddToggle({
		Title = "Enable Auto Buy Bait",
		Default = _G.Config.AutoBuyBait or false,
		Callback = function(p19)
			_G.Config.AutoBuyBait = p19
		end
	})
	p2:AddToggle({
		Title = "Auto Open Bait Crate",
		Default = _G.Config.AutoOpenBaitCrate ~= false,
		Callback = function(p20)
			_G.Config.AutoOpenBaitCrate = p20
		end
	})
	p2:AddToggle({
		Title = "Auto Equip Purchased Bait",
		Default = _G.Config.AutoEquipBait or false,
		Callback = function(p21)
			_G.Config.AutoEquipBait = p21
		end
	})
	p2:AddDropdown({
		Title = "Auto Buy Bait Type",
		Content = "Select crate or individual bait to buy automatically",
		Options = {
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
		},
		Default = _G.Config.SelectedBait or "Bait Crate",
		Callback = function(p22)
			_G.Config.SelectedBait = p22
		end
	})
	p2:AddInput({
		Title = "Auto Buy Quantity",
		Content = "Quantity of bait to purchase automatically",
		Value = tostring(_G.Config.BuyBaitAmount or 1),
		Callback = function(p23)
			local buyBaitAmount = tonumber(p23)

			if buyBaitAmount then
				_G.Config.BuyBaitAmount = buyBaitAmount
			end
		end
	})

    local function v122(name)
        return purchaseCategory(name,"Item")
    end

	local t2 = {}
	local ok, result = pcall(function()
		return require(ReplicatedStorage:WaitForChild("shared"):WaitForChild("modules"):WaitForChild("library"):WaitForChild("items"))
	end)

	if ok and typeof(result) == "table" then
		local Items = result.Items or result.items or result

		if typeof(Items) == "table" then
			for k, Item in pairs(Items) do
				if typeof(k) ~= "string" or k:find("Template") or k:find("__") then
					if typeof(Item) == "table" and Item.Name then
						table.insert(t2, Item.Name)
					end
				else
					table.insert(t2, k)
				end
			end
		end
	end

	for _, v in ipairs({
		"Crab Cage",
		"Reinforced Crab Cage",
		"GPS",
		"Fish Radar",
		"Glider",
		"Advanced Glider",
		"Flippers",
		"Super Flippers",
		"Tidebreaker",
		"Basic Diving Gear",
		"Advanced Diving Gear",
		"Conception Conch",
		"The Depths Key",
		"Enchant Relic",
		"Exalted Relic",
		"Cosmic Relic",
		"Clearcast Totem",
		"Sundial Totem",
		"Aurora Totem",
		"Windset Totem",
		"Smokescreen Totem",
		"Tempest Totem",
		"Eclipse Totem",
		"Meteor Totem",
		"Avalanche Totem",
		"Blizzard Totem",
		"Starfall Totem",
		"Shiny Totem",
		"Sparkling Totem",
		"Kraken Hunt Totem",
		"Megalodon Hunt Totem",
		"Scylla Hunt Totem",
		"Firework",
		"Fish Barrel",
		"Carrot",
		"Common Crate",
		"Carbon Crate",
		"Bait Crate",
		"Quality Bait Crate",
		"Tropical Bait Crate",
		"Coral Geode",
		"Volcanic Geode",
		"Festive Bait Crate",
		"Bloop Cosmetic Crate"
	}) do
		if not table.find(t2, v) then
			table.insert(t2, v)
		end
	end

	table.sort(t2)

	local n7 = 1
	local s2 = "Crab Cage"

	p3:AddDropdown({
		Title = "Choose item",
		Content = "Select Reinforced Crab Cage here for the reinforced version.",
		Options = t2,
		Multi = false,
		Default = "Crab Cage",
		Callback = function(p26)
			s2 = p26
		end
	})
	p3:AddInput({
		Title = "Purchase Quantity",
		Content = "Number of the selected item to buy.",
		Value = "1",
		Callback = function(p25)
			local v133 = tonumber(p25)

			n7 = v133
		end
	})
	p3:AddButton({
		Title = "Buy Selected Item",
		Content = "Purchase and confirm the selected standard item automatically",
		Callback = function()
			if not s2 then
				return
			end

			task.spawn(function()
				v87(s2, v122(s2), n7)
			end)
		end
	})
	p3:AddButton({
		Title = "Open Prompt (Selected Item)",
		Content = "Open the standard purchase dialog.",
		Callback = function()
			if not s2 then
				return
			end

			v56(s2, v122(s2), 100)
		end
	})
	p3:AddToggle({
		Title = "Auto Buy Selected Item",
		Content = "Automatically purchase selected item repeatedly",
		Default = _G.Config.AutoBuySelectedItem or false,
		Callback = function(p27)
			_G.Config.AutoBuySelectedItem = p27

			if p27 then
				task.spawn(function()
					while _G.Config.AutoBuySelectedItem do
						if s2 then
	                        local bought=v87(s2,v122(s2),n7)
                        if not bought then
                            _G.Config.AutoBuySelectedItem=false
                            break
                        end
						end

						task.wait(2)
					end
				end)
			end
		end
	})
	local n8 = 1

	cageSection:AddInput({
		Title = "Crab Cage Amount",
		Content = "Amount of Crab Cages to buy",
		Value = "1",
		Callback = function(p28)
			local v135 = tonumber(p28)

			n8 = v135
		end
	})
	cageSection:AddButton({
		Title = "Buy Crab Cage",
		Content = "Regular cages only. For reinforced cages, use Choose item.",
		Callback = function()
			task.spawn(function()
				v87("Crab Cage", "Item", n8)
			end)
		end
	})
	cageSection:AddButton({
		Title = "Open Prompt (Crab Cage)",
		Content = "Open the standard Crab Cage dialog.",
		Callback = function()
			v56("Crab Cage", "Item", 45)
		end
	})
	cageSection:AddToggle({
		Title = "Auto Buy Crab Cage",
		Content = "Automatically buy Crab Cages when toggled",
		Default = _G.Config.AutoBuyCrabCage or false,
		Callback = function(p29)
			_G.Config.AutoBuyCrabCage = p29

			if p29 then
				task.spawn(function()
					while _G.Config.AutoBuyCrabCage do
                        local bought=v87("Crab Cage","Item",n8)
                        if not bought then
                            _G.Config.AutoBuyCrabCage=false
                            break
                        end
						task.wait(2)
					end
				end)
			end
		end
	})
	local List = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("hud"):WaitForChild("safezone"):WaitForChild("BlackMarket"):WaitForChild("List")
	local REBlackMarketPurchase = ReplicatedStorage:WaitForChild("packages"):WaitForChild("Net"):WaitForChild("RE/BlackMarket/Purchase")
	local t3 = {
		Enabled = false,
		TargetItem = nil,
		Items = {},
		ItemIDs = {},
		DropdownUI = nil
	}

	local function v139()
		t3.Items = {}
		t3.ItemIDs = {}

		for _, child in ipairs(List:GetChildren()) do
			if child:IsA("Frame") and child:FindFirstChild("ItemPreview") then
				local ItemTitle = child.ItemPreview:FindFirstChild("ItemHeader") and child.ItemPreview.ItemHeader:FindFirstChild("ItemTitle")

				if ItemTitle then
					local Text = ItemTitle.Text

					table.insert(t3.Items, Text)
					t3.ItemIDs[Text] = child.Name
				end
			end
		end

		if #t3.Items == 0 then
			table.insert(t3.Items, "No items found")
		end

		if t3.DropdownUI then
			pcall(function()
				if t3.DropdownUI.SetValues then
					t3.DropdownUI:SetValues(t3.Items)
				elseif t3.DropdownUI.SetOptions then
					t3.DropdownUI:SetOptions(t3.Items)
				elseif t3.DropdownUI.Refresh then
					t3.DropdownUI:Refresh(t3.Items)
				end
			end)
		end
	end

	t3.DropdownUI = marketSection:AddDropdown({
		Title = "Choose market item",
		Options = t3.Items,
		Multi = false,
		Value = nil,
		Callback = function(p30)
			if p30 and t3.ItemIDs[p30] then
				t3.TargetItem = p30
			end
		end
	})
	marketSection:AddButton({
		Title = "Refresh market items",
		Callback = function()
			v139()
		end
	})
	marketSection:AddToggle({
		Title = "Auto buy market item",
		Content = "Automatically buy selected item repeatedly",
		Default = false,
		Callback = function(p31)
			t3.Enabled = p31

			if p31 then
				task.spawn(function()
					while t3.Enabled do
						if t3.TargetItem and t3.ItemIDs[t3.TargetItem] then
							local v144 = t3.ItemIDs[t3.TargetItem]

							pcall(function()
								REBlackMarketPurchase:FireServer(v144)
							end)
							task.wait(1)
						else
							task.wait(0.5)
						end
					end
				end)
			end
		end
	})
	p3:AddToggle({
		Title = "Auto Buy Carrot",
		Default = _G.Config.AutoBuyCarrot or false,
		Callback = function(p32)
			_G.Config.AutoBuyCarrot = p32

			if p32 then
				task.spawn(function()
					while _G.Config.AutoBuyCarrot do
						pcall(function()
							local Character = LocalPlayer.Character

							if Character and Character:FindFirstChild("HumanoidRootPart") then
								Character.HumanoidRootPart.CFrame = CFrame.new(266, 147, -146)
							end

							task.wait(0.2)

							local t4 = { buffer.fromstring("h\0\6Carrot") }

							ReplicatedStorage:WaitForChild("SharedModules"):WaitForChild("Packet"):WaitForChild("RemoteEvent"):FireServer(unpack(t4))
						end)
						task.wait(0.5)
					end
				end)
			end
		end
	})

	local t5 = {}
	local ok2, result2 = pcall(function()
		return require(ReplicatedStorage:WaitForChild("shared"):WaitForChild("modules"):WaitForChild("library"):WaitForChild("rods"))
	end)

	if ok2 and result2 then
		local Rods = result2.Rods or result2

		if typeof(Rods) == "table" then
			for k in pairs(Rods) do
				table.insert(t5, k)
			end
		end
	end

	local function v152()
		return v3("AutoBuyRod")
	end

	local v153 = v152()

	if v153 and v153.ROD_DATA then
		for k in pairs(v153.ROD_DATA) do
			if not table.find(t5, k) then
				table.insert(t5, k)
			end
		end
	end

	for _, v in ipairs({
		"Flimsy Rod",
		"Training Rod",
		"Plastic Rod",
		"Carbon Rod",
		"Fast Rod",
		"Lucky Rod",
		"Long Rod",
		"Mythical Rod",
		"Midas Rod",
		"Steady Rod",
		"Fortune Rod",
		"Rapid Rod",
		"Magma Rod",
		"Phoenix Rod",
		"Shady Rod",
		"Magnet Rod",
		"Wildflower Rod",
		"The Lost Rod",
		"Great Rod of Oscar",
		"Scurvy Rod",
		"Reinforced Rod",
		"Trident Rod",
		"Brick Rod",
		"Nocturnal Rod",
		"Aurora Rod",
		"Haunted Rod",
		"Destiny Rod",
		"Kings Rod",
		"Depthseeker Rod",
		"Champions Rod",
		"Stone Rod",
		"Relic Rod",
		"Precision Rod",
		"Wisdom Rod",
		"Voyager Rod",
		"Fungal Rod",
		"Frog Rod",
		"Heaven's Rod",
		"Avalanche Rod",
		"Rod of the Zenith",
		"Ruinous Oath",
		"Firefly Rod",
		"Daybreaker Rod",
		"Volcanic Rod",
		"Poseidon Rod",
		"Zeus Rod",
		"Lucid Rod",
		"Sunken Rod",
		"Rod of the Depths",
		"Challenger's Rod"
	}) do
		if not table.find(t5, v) then
			table.insert(t5, v)
		end
	end

	table.sort(t5)

	local u157 = t5[1] or "Carbon Rod"
	local v158 = p4:AddParagraph({
		Title = "Rod Info: " .. tostring(u157),
		Content = "Loading rod location..."
	})

	local function v159(p33)
		if not v158 then
			return
		end

		local v160 = v152()
		local ROD_DATA = v160 and v160.ROD_DATA and v160.ROD_DATA[p33]
		local v162

		if ROD_DATA then
			v162 = string.format("📍 Location: %s\n👤 Seller / stand: %s\n💰 Price: %s C$", ROD_DATA.island or "Unknown", ROD_DATA.npc or "Display Stand", ROD_DATA.price and ROD_DATA.price > 0 and tostring(ROD_DATA.price) or "0 / Quest")
		elseif t1[p33] then
			local v163 = t1[p33]

			v162 = string.format("📍 Location: X: %d, Y: %d, Z: %d\n💰 Price: Fisch Merchant", math.floor(v163.X), math.floor(v163.Y), math.floor(v163.Z))
		else
			v162 = "📍 Location: Scan World / ProximityPrompt\n💰 Price: Library Fisch"
		end

		pcall(function()
			v158:Set({
				Title = "Rod Info: " .. tostring(p33),
				Content = v162
			})
		end)
	end

	task.spawn(function()
		task.wait(0.5)
		v159(u157)
	end)
	p4:AddDropdown({
		Title = "Select Rod (TP Method)",
		Options = t5,
		Multi = false,
		Default = u157,
		Callback = function(p34)
			u157 = p34
			v159(p34)
		end
	})
	p4:AddButton({
		Title = "Buy Selected Rod (TP Method)",
		Content = "Automatically purchase the selected rod and return.",
		Callback = function()
			if not u157 then
				return
			end

			task.spawn(function()
				local v164 = v152()

				if v164 and v164.BuyRodTP then
					local v165, v166 = v164.BuyRodTP(u157)

					if Speed_Library and Speed_Library.SetNotification then
						Speed_Library:SetNotification({
							Title = "Buy Rod",
							Content = v166 or v165 and "Purchased " .. u157 or "Could not purchase " .. u157,
							Time = 0.5,
							Delay = 3
						})
					end
				else
					local Character = LocalPlayer.Character
					local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
					local v169 = t1[u157]

					if HumanoidRootPart and v169 then
						local CFrame_ = HumanoidRootPart.CFrame

						pcall(function()
							LocalPlayer:RequestStreamAroundAsync(v169)
						end)
						Character:PivotTo(CFrame.new(v169 + Vector3.new(0, 3, 0)))
						task.wait(1.5)
						pcall(function()
							purchase:FireServer(u157, "Rod", nil, 1)
						end)
						task.wait(0.5)
						Character:PivotTo(CFrame_)
					end
				end
			end)
		end
	})
	p4:AddButton({
		Title = "Open Prompt (Selected Rod)",
		Content = "Open the standard rod purchase dialog (manual purchase).",
		Callback = function()
			if not u157 then
				return
			end

			local v171 = v152()

			if v171 and v171.OpenPrompt then
				v171.OpenPrompt(u157)
			else
				v56(u157, "Rod", 1000)
			end
		end
	})
	p4:AddButton({
		Title = "Buy Selected Rod (Direct)",
		Content = "Directly purchase rod via purchase:FireServer without teleport",
		Callback = function()
			if not u157 then
				return
			end

			task.spawn(function()
				local v172 = v152()

				if v172 then
					if v172.BuyRod then
						v172.BuyRod(u157)
					else
						pcall(function()
							purchase:FireServer(u157, "Rod", nil, 1)
						end)
					end
				else
					pcall(function()
						purchase:FireServer(u157, "Rod", nil, 1)
					end)

					return
				end
			end)
		end
	})
	p4:AddToggle({
		Title = "Auto Buy All Rods (TP Method)",
		Content = "Automatically teleports to buy all available rods",
		Default = _G.Config.AutoBuyAllRods or false,
		Callback = function(p35)
			_G.Config.AutoBuyAllRods = p35

			if p35 then
				task.spawn(function()
					local v173 = v152()

					if v173 and v173.StartLoop then
						v173.StartLoop()
					end
				end)
			end
		end
	})
	p4:AddToggle({
		Title = "Auto Buy All Rods (Direct Remote)",
		Content = "Buys all rods directly via purchase:FireServer without teleporting",
		Default = _G.Config.AutoBuyAllRodsDirect or false,
		Callback = function(p36)
			_G.Config.AutoBuyAllRodsDirect = p36

			if p36 then
				task.spawn(function()
					local v174 = v152()

					for _, v in ipairs(t5) do
						if _G.Config.AutoBuyAllRodsDirect then
							if v174 and v174.BuyRod then
								v174.BuyRod(v)
							else
								pcall(function()
									purchase:FireServer(v, "Rod", nil, 1)
								end)
							end

							task.wait(0.5)
						else
							break
						end
					end
				end)
			end
		end
	})

	local function v177(p37)
		if p37:IsA("ProximityPrompt") then
			if p37.Enabled then
				pcall(function()
					if workspace.CurrentCamera then
						local WorldPosition

						if p37.Parent:IsA("Attachment") then
							WorldPosition = p37.Parent.WorldPosition
						elseif p37.Parent:IsA("BasePart") then
							WorldPosition = p37.Parent.Position
						end

						if WorldPosition then
							workspace.CurrentCamera.CFrame = CFrame.lookAt(workspace.CurrentCamera.CFrame.Position, WorldPosition)
							task.wait(0.1)
						end
					end
				end)
				p37:InputHoldBegin()
				p37.HoldDuration = 0
				p37:InputHoldEnd()
			end
		end
	end

	-- Removed external dialog tracker loader; its source was not supplied.

	local t6 = {
		relic = {
			startNode = 2,
			startChoice = 1,
			buyNode = 5,
			buyChoice = 1
		},
		luck = {
			startNode = 2,
			startChoice = 2,
			buyNode = 25,
			buyChoice = 1
		},
		lure = {
			startNode = 2,
			startChoice = 2,
			buyNode = 26,
			buyChoice = 1
		},
		xp = {
			startNode = 2,
			startChoice = 2,
			buyNode = 27,
			buyChoice = 1
		},
		twisted = {
			startNode = 2,
			startChoice = 2,
			buyNode = 29,
			buyChoice = 1
		},
		chasm = {
			startNode = 2,
			startChoice = 3,
			buyNode = 3,
			buyChoice = 1
		}
	}

	local function v180(p38, p39, p40)
		if p38 then
			if string.find(tostring(p38):lower(), "merlin") then
				if p40 then
					if type(p40.dialog) == "table" then
						local dialog = p40.dialog
						local n9 = 2

						for i, v in ipairs(dialog) do
							if v.choices and #v.choices >= 2 then
								for i2, choice in ipairs(v.choices) do
									local v187 = tostring(choice.text):lower()

									if string.find(v187, "power") or string.find(v187, "relic") then
										t6.relic.startNode = i
										t6.relic.startChoice = i2
										n9 = i
									elseif string.find(v187, "shop") then
										t6.luck.startNode = i
										t6.luck.startChoice = i2
										t6.lure.startNode = i
										t6.lure.startChoice = i2
										t6.xp.startNode = i
										t6.xp.startChoice = i2
									elseif string.find(v187, "chasm") then
										t6.chasm.startNode = i
										t6.chasm.startChoice = i2
									end
								end
							end
						end

						for i, v in ipairs(dialog) do
							local v190 = tostring(v.text or ""):lower()

							if v.choices then
								for i2, choice in ipairs(v.choices) do
									local v193 = v190 .. " " .. tostring(choice.text or ""):lower()

									if string.find(v193, "luck") then
										t6.luck.buyNode = i
										t6.luck.buyChoice = i2
									elseif string.find(v193, "lure") then
										t6.lure.buyNode = i
										t6.lure.buyChoice = i2
									elseif string.find(v193, "xp") or string.find(v193, "exp") or string.find(v193, "experience") then
										t6.xp.buyNode = i
										t6.xp.buyChoice = i2
									elseif (string.find(v193, "relic") or string.find(v193, "power") or string.find(v193, "twisted")) and i ~= n9 then
										t6.relic.buyNode = i
										t6.relic.buyChoice = i2
									end
								end
							end
						end

						print("[Shop/Merlin] Dynamic nodes resolved | Relic:", t6.relic.buyNode, "| Luck:", t6.luck.buyNode, "| Lure:", t6.lure.buyNode, "| XP:", t6.xp.buyNode)

						return
					end
				end

				return
			end
		end
	end

	pcall(function()
		local events = ReplicatedStorage:WaitForChild("events", 5)

		if events then
			if events:FindFirstChild("dialogstart") then
				events.dialogstart.OnClientEvent:Connect(v180)
			end

			if events:FindFirstChild("clientdialog") then
				events.clientdialog.Event:Connect(v180)
			end
		end
	end)

	local clone

	local function v196()
		local CFrame_ = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") and LocalPlayer.Character.HumanoidRootPart.CFrame

		if LocalPlayer.Character then
			if LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
				LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-952, 223, -987)
			end
		end

		task.wait(0.5)

		local npcs = workspace:FindFirstChild("world") and workspace.world:FindFirstChild("npcs")
		local Merlin = npcs and npcs:FindFirstChild("Merlin")
		local ProximityPrompt = Merlin and Merlin:FindFirstChild("ProximityPrompt")

		if ProximityPrompt then
			v177(ProximityPrompt)
		end

		task.wait(2)

		if Merlin then
			clone = Merlin:Clone()
			clone.Parent = npcs
			clone.Name = "MerlinClone"
		end

		task.wait(0.3)

		if CFrame_ and LocalPlayer.Character then
			if LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
				LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame_
			end
		end

		task.wait(0.5)
	end
	local function v201(p41, p42)
		local v202 = t6[p41]

		if not v202 then
			return
		end

		local DialogInteract

		pcall(function()
			DialogInteract = require(ReplicatedStorage.packages.Net):RemoteFunction("DialogInteract")
		end)

		if not DialogInteract then
			DialogInteract = ReplicatedStorage:FindFirstChild("packages") and ReplicatedStorage.packages:FindFirstChild("Net") and ReplicatedStorage.packages.Net:FindFirstChild("RF/DialogInteract")
		end

		if not DialogInteract then
			return
		end

		pcall(function()
			if v202.startNode and v202.startChoice then
				DialogInteract:InvokeServer(v202.startNode, v202.startChoice)
				task.wait(0.08)
			end

			DialogInteract:InvokeServer(v202.buyNode, p42 or v202.buyChoice or 1)
		end)
	end

	local t7 = {
		"1",
		"2",
		"5",
		"10",
		"25",
		"50"
	}
	local n10 = 1

	p5:AddDropdown({
		Title = "Relic Buy Amount",
		Options = t7,
		Default = "1",
		Callback = function(p43)
			for i, v in ipairs(t7) do
				if v == p43 then
					n10 = i

					break
				end
			end
		end
	})
	p5:AddToggle({
		Title = "Auto Buy Relic (Spam)",
		Default = _G.Config.AutoBuyMerlin or false,
		Callback = function(p44)
			_G.Config.AutoBuyMerlin = p44

			if p44 then
				task.spawn(function()
					if not clone or not clone.Parent then
						v196()
					end

					while _G.Config.AutoBuyMerlin do
						v201("relic", n10)
						task.wait(0.5)
					end

					if clone and clone.Parent then
						clone:Destroy()
						clone = nil
					end
				end)
			end
		end
	})

	local t8 = {
		{
			Title = "Auto Buy - Temporary Luck Boost",
			Key = "luck"
		},
		{
			Title = "Auto Buy - Temporary Lure Boost",
			Key = "lure"
		},
		{
			Title = "Auto Buy - Temporary XP Boost",
			Key = "xp"
		},
		{
			Title = "Auto Buy - Twisted Relic",
			Key = "twisted"
		}
	}

	for _, v in ipairs(t8) do
		local v211 = "AutoBuyMerlin_" .. v.Key

		p5:AddToggle({
			Title = v.Title,
			Default = _G.Config[v211] or false,
			Callback = function(p45)
				_G.Config[v211] = p45

				if p45 then
					task.spawn(function()
						if not clone or not clone.Parent then
							v196()
						end

						v201(v.Key, 1)

						while _G.Config[v211] do
							task.wait(1800)

							if _G.Config[v211] then
								v201(v.Key, 1)
							else
								break
							end
						end
					end)
				else
					local v212 = false

					for _, v2 in ipairs(t8) do
						if _G.Config["AutoBuyMerlin_" .. v2.Key] then
							v212 = true

							break
						end
					end

					if not v212 and not _G.Config.AutoBuyMerlin and clone and clone.Parent then
						clone:Destroy()
						clone = nil
					end
				end
			end
		})
	end
end

return v13
