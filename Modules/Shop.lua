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
    local locations = v3("Utils")
    local function v18(name)
        return locations.ShopAnchor(name)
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
    local function v25(name)
        return locations.ShopDisplay(workspace:FindFirstChild("world"), LocalPlayer, name)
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
        if not v62 and not v18(p11) then
            local message = "No verified location for " .. tostring(p11) .. ". Visit the vendor and try again."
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
    local function destination(name)
        local display = v25(name)
        if display then return display.Position, "Loaded display", name end
        local point = v18(name)
        if point then return point, "Saved display", name end
        return locations.ShopGuide(name)
    end
    local function locationText(name)
        local point, kind, label = destination(name)
        if not point then return label .. ". Check again near a display." end
        return string.format("%s • %s  (%.1f, %.1f, %.1f)",kind,label,point.X,point.Y,point.Z)
    end
    local travelling, purchaseBusy = false, false
    local window=Speed_Library and Speed_Library.ActiveWindow
    if window then
        window.ShopBusy=function() return travelling or purchaseBusy end
    end
    local blockedBy,blockedAt=nil,-math.huge
    local function shopBlocked()
        local reason=window and window.ShopConflict and window.ShopConflict()
        if reason and (blockedBy~=reason or os.clock()-blockedAt>30) then
            blockedBy,blockedAt=reason,os.clock()
            Speed_Library:SetNotification({Title="PLY",Description="Activity",
                Content="Shop actions paused because "..reason.." is active.",Delay=5})
        end
        if not reason then blockedBy=nil end
        return reason
    end
    local function travelButton(section, title, selection, refresh)
        section:AddButton({Title=title,Resources={movement="shop",dialog="shop",checkout=true},Content="Travel only. Use the normal prompt on arrival.",Callback=function()
            local function notify(message)
                if Speed_Library then
                    Speed_Library:SetNotification({Title="Shop travel",Content=message,Delay=6})
                else warn(message) end
            end
            if travelling or purchaseBusy then notify("Already travelling."); return end
            local name = selection()
            if not name then notify("Choose an item first."); return end
            travelling = true
            local ok, message = pcall(function()
                local point, kind, label = destination(name)
                if not point then return label .. ". No move made." end
                local character = LocalPlayer.Character
                local root = character and character:FindFirstChild("HumanoidRootPart")
                if not root or root.Anchored then return "Wait until your character can move." end
                if workspace.StreamingEnabled then
                    LocalPlayer:RequestStreamAroundAsync(point, 6)
                end
                if LocalPlayer.Character ~= character or character:FindFirstChild("HumanoidRootPart") ~= root
                    or root.Anchored or selection() ~= name then return "Travel cancelled. Character or selection changed." end
                local loaded = v25(name)
                if loaded then
                    point,kind,label = loaded.Position,"Loaded display",name
                elseif kind == "Loaded display" then
                    return "That display is no longer available."
                end
                local floor = locations.ShopLanding(workspace, character, point)
                if not floor then return "No clear landing near "..label..". No move made." end
                character:PivotTo(CFrame.new(floor) * root.CFrame.Rotation)
                root.AssemblyLinearVelocity = Vector3.zero
                root.AssemblyAngularVelocity = Vector3.zero
                if refresh then refresh(name) end
                return kind.." • "..label
            end)
            travelling = false
            notify(ok and message or "Could not complete travel. Check the location and try again.")
        end})
    end
    local function buyTrip(name, amount)
        local function notify(message)
            if Speed_Library then
                Speed_Library:SetNotification({Title="Shop",Content=message,Delay=6})
            else warn(message) end
        end
        if travelling or purchaseBusy or shopBlocked() then return nil,"busy" end
        if type(name)~="string" or name=="" then notify("Select an item first."); return false end
        amount=tonumber(amount)
        if not amount or amount%1~=0 or amount<1 or amount>1000 then
            notify("Choose a whole number from 1 to 1000."); return false
        end
        local char=LocalPlayer.Character
        local root=char and char:FindFirstChild("HumanoidRootPart")
        if not root or root.Anchored then notify("Wait until your character can move."); return false end
        local origin=char:GetPivot()
        local moved,confirmed=false,false
        local function same()
            return LocalPlayer.Character==char and char:FindFirstChild("HumanoidRootPart")==root
        end
        local function dialog()
            local gui=LocalPlayer:FindFirstChild("PlayerGui")
            local over=gui and gui:FindFirstChild("over")
            return over and (over:FindFirstChild("prompt") or over:FindFirstChild("rodprompt"))
        end
        local function stream(point)
            if workspace.StreamingEnabled then LocalPlayer:RequestStreamAroundAsync(point,6) end
        end
        local function move(point)
            if not same() or root.Anchored then return false end
            local floor=locations.ShopLanding(workspace,char,point)
            if not floor then return false end
            char:PivotTo(CFrame.new(floor)*origin.Rotation)
            moved=true
            root.AssemblyLinearVelocity=Vector3.zero
            root.AssemblyAngularVelocity=Vector3.zero
            return true
        end
        local function observedCount()
            local ok,value=pcall(function()
                local controller=require(ReplicatedStorage.client.legacyControllers.DataController)
                local inventory=controller.InventoryReplicator:TryIndex({"Inventory"})
                if type(inventory)~="table" then return nil end
                local total=0
                for _,item in pairs(inventory) do
                    if type(item)=="table" and item.name==name then
                        local n
                        if type(item.sub)=="table" then n=item.sub.Stack end
                        if n==nil then n=1 end
                        if type(n)~="number" or n<0 or n==math.huge or n%1~=0 then return nil end
                        total=total+n
                    end
                end
                return total
            end)
            if ok then return value end
        end
        local function visit()
            if dialog() then return "Close the current dialog first." end
            local point,kind,label=destination(name)
            if not point then return label..". No move made." end
            if kind=="Quest" then return "This is a quest reward. Use Travel to visit the NPC." end
            stream(point)
            if not same() then return "Character changed." end
            local display,prompt=v25(name)
            if not display and kind=="Loaded display" then return "The display disappeared." end
            if not display then
                if not move(point) then return "No clear landing near "..label.."." end
                local deadline=os.clock()+5
                repeat
                    task.wait(.2)
                    if not same() then return "Character changed." end
                    display,prompt=v25(name)
                until display or os.clock()>=deadline
            end
            if not display or not prompt then return "No matching vendor for "..name.."." end
            if (root.Position-display.Position).Magnitude>prompt.MaxActivationDistance then
                if (display.Position-point).Magnitude>100 then return "Display is too far from the listed location." end
                if not move(display.Position) then return "No clear landing beside the vendor." end
                task.wait(.2)
            end
            local before=observedCount()
            local current,livePrompt=v25(name)
            if not same() or current~=display or livePrompt~=prompt or not prompt.Enabled
                or (root.Position-display.Position).Magnitude>prompt.MaxActivationDistance then
                return "Vendor unavailable or out of range."
            end
            if dialog() then return "Another dialog is already open." end
            prompt:InputHoldBegin()
            task.wait(prompt.HoldDuration+.05)
            prompt:InputHoldEnd()
            local deadline=os.clock()+6
            local window=dialog()
            while not window and same() and os.clock()<deadline do
                task.wait(.1)
                window=dialog()
            end
            if not same() then return "Character changed." end
            if not window then return "The vendor did not open a purchase dialog." end
            local question=window:FindFirstChild("question")
            if not question or not question.Text:find("["..name.."]",1,true) then
                return "Could not verify the item in the dialog. No changes made."
            end
            local quantity=window:FindFirstChild("amount")
            if quantity and quantity:IsA("TextBox") and quantity.Visible then
                quantity.Text=tostring(amount)
            end
            task.wait(.15)
            local function stillMatches()
                if not same() or dialog()~=window or window:FindFirstChild("question")~=question
                    or not question.Text:find("["..name.."]",1,true) then return false end
                if window:FindFirstChild("amount")~=quantity then return false end
                if quantity and quantity:IsA("TextBox") and quantity.Visible then
                    return tonumber(quantity.Text)==amount
                end
                return amount==1
            end
            if not stillMatches() then return "Item or quantity changed. Purchase stopped." end
            local confirm=window:FindFirstChild("confirm")
            if not confirm or not confirm:IsA("GuiButton") or not confirm.Visible or not confirm.Active then
                return "Purchase confirmation is unavailable."
            end
            local signal=confirm.Activated
            local trigger
            if type(firesignal)=="function" then
                trigger=function() firesignal(signal) end
            elseif type(getconnections)=="function" then
                local handlers={}
                for _,connection in ipairs(getconnections(signal)) do
                    if connection.Enabled~=false and type(connection.Function)=="function" then
                        handlers[#handlers+1]=connection.Function
                    end
                end
                if #handlers==1 then trigger=handlers[1] end
            end
            if not trigger then return "Runtime cannot activate the game confirmation." end
            task.spawn(function()
                if stillMatches() and window:FindFirstChild("confirm")==confirm and confirm.Active and confirm.Visible then
                    local ok,err=pcall(trigger)
                    if not ok then warn("[PLY Shop] Confirmation failed: "..tostring(err)) end
                end
            end)
            deadline=os.clock()+15
            while same() and dialog()==window and os.clock()<deadline do task.wait(.15) end
            if not same() then return "Character changed." end
            if dialog()==window then return "Dialog timed out. Purchase unconfirmed." end
            if before~=nil then
                deadline=os.clock()+3
                repeat
                    local after=observedCount()
                    if after and after>before then
                        confirmed=after-before>=amount
                        return "Received "..(after-before).." / "..amount.." × "..name.."."
                    end
                    task.wait(.15)
                until not same() or os.clock()>=deadline
            end
            return "Dialog closed. No inventory increase confirmed."
        end
        travelling,purchaseBusy=true,true
        local ok,result=pcall(visit)
        local message=ok and result or "Trip interrupted. Check inventory before retrying."
        if moved and same() then
            pcall(stream,origin.Position)
            if same() then
                local restored=pcall(function()
                    char:PivotTo(origin)
                    root.AssemblyLinearVelocity=Vector3.zero
                    root.AssemblyAngularVelocity=Vector3.zero
                end)
                if not restored then confirmed=false end
                message=message..(restored and " Returned." or " Return failed.")
            else
                confirmed=false
            end
        end
        travelling,purchaseBusy=false,false
        notify(message)
        return ok and confirmed and same(),message
    end
    local shopWorkers={}
    local function worker(key, enabled, action)
        if not enabled or shopWorkers[key] then return end
        shopWorkers[key]=true
        task.spawn(function()
            local ok,err=pcall(action)
            shopWorkers[key]=nil
            if not ok then warn("[PLY Shop] "..tostring(err)) end
        end)
    end
    local function vendorAction(point, action)
        if travelling or purchaseBusy or shopBlocked() then return nil,"busy" end
        local char=LocalPlayer.Character
        local root=char and char:FindFirstChild("HumanoidRootPart")
        if not point or not root or root.Anchored then return false,"Vendor location unavailable." end
        local origin=char:GetPivot()
        local moved=false
        travelling,purchaseBusy=true,true
        local ok,result=pcall(function()
            if workspace.StreamingEnabled then LocalPlayer:RequestStreamAroundAsync(point,6) end
            if LocalPlayer.Character~=char or char:FindFirstChild("HumanoidRootPart")~=root or root.Anchored then return false end
            local floor=locations.ShopLanding(workspace,char,point)
            if not floor then return false end
            char:PivotTo(CFrame.new(floor)*origin.Rotation)
            moved=true
            root.AssemblyLinearVelocity=Vector3.zero
            root.AssemblyAngularVelocity=Vector3.zero
            local reply={}
            task.spawn(function()
                reply.ok,reply.result=pcall(action)
                reply.done=true
            end)
            local deadline=os.clock()+15
            while not reply.done and os.clock()<deadline do task.wait(.1) end
            if not reply.done then
                warn("[PLY Shop] Checkout timed out. Check inventory before retrying.")
                return false
            end
            return reply.ok and reply.result
        end)
        if moved and LocalPlayer.Character==char and char:FindFirstChild("HumanoidRootPart")==root then
            if workspace.StreamingEnabled then
                pcall(function() LocalPlayer:RequestStreamAroundAsync(origin.Position,6) end)
            end
            if LocalPlayer.Character==char and char:FindFirstChild("HumanoidRootPart")==root then
                local restored=pcall(function()
                    char:PivotTo(origin)
                    root.AssemblyLinearVelocity=Vector3.zero
                    root.AssemblyAngularVelocity=Vector3.zero
                end)
                if not restored then result=false end
            else
                result=false
            end
        end
        travelling,purchaseBusy=false,false
        if not ok then warn("[PLY Shop] Vendor checkout failed: "..tostring(result));return false end
        return result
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
        if travelling or purchaseBusy then return false,"A purchase is already in progress." end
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
        if travelling or purchaseBusy or (shopBlocked and shopBlocked()) then return false,"Shop is busy." end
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
            local allowed,message,metadata=utils.CanPurchase(LocalPlayer,category,name)
            if not allowed then error(message or "The game does not allow this purchase.",0)end
            if type(metadata)~="table" then error("Purchase metadata unavailable.",0)end
            local specialRoute=specialRoutes[name]
            local char=LocalPlayer.Character
            local hrp=char and char:FindFirstChild("HumanoidRootPart")
            if not hrp then error("Character is not ready.",0)end
            local display=v25(name)
            if not display and not v18(name) then
                error("No verified location for "..name..". Visit the vendor and try again.",0)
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
		Content = "Choose a crate and amount. Check the final amount in the vendor dialog."
	})
	local baitLocation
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
            if baitLocation then baitLocation:SetContent(locationText(u15)) end
		end
	})
	baitLocation = p2:AddParagraph({Title="Bait location",Content="Choose a crate to check its location."})
    travelButton(p2,"Travel to bait vendor",function()return u15 end,function(name)
        baitLocation:SetContent(locationText(name))
    end)
	p2:AddInput({
		Title = "Buy Amount",
		Content = "Amount To Buy Bait",
		Value = "1",
		Callback = function(p18)
			local v120 = tonumber(p18)

            n1 = v120
		end
	})
	p2:AddButton({
		Title = "Buy Bait Crate", Resources={movement="shop",dialog="shop",checkout=true},
		Content = "Visit the vendor, automatically confirm once, then return.",
        Callback = function() buyTrip(u15,n1) end
	})
	p2:AddButton({
		Title = "Open Prompt (Dialog)", Resources={movement="shop",dialog="shop",checkout=true},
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
		Title = "Enable Auto Buy Bait", StateKey="AutoBuyBait", Resources={movement="shop",dialog="shop"}, Momentary=true,
		Default = _G.Config.AutoBuyBait or false,
		Callback = function(p19)
			_G.Config.AutoBuyBait = p19
		end
	})
	local openCrateToggle = p2:AddToggle({
		Title = "Auto Open Bait Crate",
        Content = "Waits for a break in fishing. Auto Open Bait handles this when both are on.",
		Default = _G.Config.AutoOpenBaitCrate ~= false,
		Callback = function(p20)
			_G.Config.AutoOpenBaitCrate = p20
		end
	})
    if type(getgenv)=="function" and getgenv().regUIElement then
        getgenv().regUIElement(openCrateToggle,"AutoOpenBaitCrate")
    end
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

            _G.Config.BuyBaitAmount = buyBaitAmount or 0
		end
	})

    local function v122(name)
        return purchaseCategory(name,"Item")
    end

	local t2 = {}
	local ok, result = pcall(function()
		return require(ReplicatedStorage:WaitForChild("shared", 3):WaitForChild("modules", 3):WaitForChild("library", 3):WaitForChild("items", 3))
	end)

	if ok and typeof(result) == "table" then
		local Items = result.Items or result.items or result

        t2 = locations.CatalogNames(Items)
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
    local AutoBuySelectedItemWorker=false
	local s2 = "Crab Cage"
    local itemLocation

	p3:AddDropdown({
		Title = "Choose item",
		Content = "Select Reinforced Crab Cage here for the reinforced version.",
		Options = t2,
		Multi = false,
		Default = "Crab Cage",
		Callback = function(p26)
			s2 = p26
            if itemLocation then itemLocation:SetContent(locationText(s2)) end
		end
	})
    itemLocation = p3:AddParagraph({Title="Item location",Content=locationText(s2)})
    travelButton(p3,"Travel to item location",function()return s2 end,function(name)
        itemLocation:SetContent(locationText(name))
    end)
    p3:AddButton({Title="Refresh location",Callback=function()
        itemLocation:SetContent(locationText(s2))
    end})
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
		Title = "Buy Selected Item", Resources={movement="shop",dialog="shop",checkout=true},
		Content = "Visit the vendor, automatically confirm once, then return.",
        Callback = function() buyTrip(s2,n7) end
	})
	p3:AddButton({
		Title = "Open Prompt (Selected Item)", Resources={movement="shop",dialog="shop",checkout=true},
		Content = "Open the standard purchase dialog.",
		Callback = function()
			if not s2 then
				return
			end

			v56(s2, v122(s2), 100)
		end
	})
	p3:AddToggle({
		Title = "Auto Buy Selected Item", StateKey="AutoBuySelectedItem", Resources={movement="shop",dialog="shop"}, Momentary=true,
		Content = "Automatically purchase selected item repeatedly",
		Default = _G.Config.AutoBuySelectedItem or false,
		Callback = function(p27)
			_G.Config.AutoBuySelectedItem = p27
            if AutoBuySelectedItemWorker then return end

			if p27 then
				AutoBuySelectedItemWorker=true
                task.spawn(function()
					local ok,err=pcall(function()
                    while _G.Config.AutoBuySelectedItem do
						if s2 then
	                        local bought=buyTrip(s2,n7)
                        if bought==false then
                            _G.Config.AutoBuySelectedItem=false
                            break
                        end
						end

						task.wait(2)
					end
                    end)
                    AutoBuySelectedItemWorker=false
                    if not ok then _G.Config.AutoBuySelectedItem=false; warn(tostring(err)) end
				end)
			end
		end
	})
	local n8 = 1
    local AutoBuyCrabCageWorker=false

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
		Title = "Buy Crab Cage", Resources={movement="shop",dialog="shop",checkout=true},
		Content = "Visit the vendor, automatically confirm once, then return.",
        Callback = function() buyTrip("Crab Cage",n8) end
	})
	cageSection:AddButton({
		Title = "Open Prompt (Crab Cage)", Resources={movement="shop",dialog="shop",checkout=true},
		Content = "Open the standard Crab Cage dialog.",
		Callback = function()
			v56("Crab Cage", "Item", 45)
		end
	})
	cageSection:AddToggle({
		Title = "Auto Buy Crab Cage", StateKey="AutoBuyCrabCage", Resources={movement="shop",dialog="shop"}, Momentary=true,
		Content = "Automatically buy Crab Cages when toggled",
		Default = _G.Config.AutoBuyCrabCage or false,
		Callback = function(p29)
			_G.Config.AutoBuyCrabCage = p29
            if AutoBuyCrabCageWorker then return end

			if p29 then
				AutoBuyCrabCageWorker=true
                task.spawn(function()
					local ok,err=pcall(function()
                    while _G.Config.AutoBuyCrabCage do
                        local bought=buyTrip("Crab Cage",n8)
                        if bought==false then
                            _G.Config.AutoBuyCrabCage=false
                            break
                        end
						task.wait(2)
					end
                    end)
                    AutoBuyCrabCageWorker=false
                    if not ok then _G.Config.AutoBuyCrabCage=false; warn(tostring(err)) end
				end)
			end
		end
	})
    local function marketChild(parent, path)
        for _, name in ipairs(path) do
            parent = parent and parent:FindFirstChild(name)
            if not parent then return nil end
        end
        return parent
    end
    local REBlackMarketPurchase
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

		local List = marketChild(LocalPlayer, {"PlayerGui","hud","safezone","BlackMarket","List"})
        REBlackMarketPurchase = marketChild(ReplicatedStorage, {"packages","Net","RE/BlackMarket/Purchase"})
        for _, child in ipairs(List and List:GetChildren() or {}) do
			if child:IsA("Frame") and child:FindFirstChild("ItemPreview") then
				local ItemTitle = child.ItemPreview:FindFirstChild("ItemHeader") and child.ItemPreview.ItemHeader:FindFirstChild("ItemTitle")

				if ItemTitle then
					local Text = ItemTitle.Text

					table.insert(t3.Items, Text)
					t3.ItemIDs[Text] = child.Name
				end
			end
		end

		if t3.TargetItem and not t3.ItemIDs[t3.TargetItem] then t3.TargetItem = nil end
        if #t3.Items == 0 then
			table.insert(t3.Items, List and "No items found" or "Open the market, then refresh")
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
	v139()
	marketSection:AddButton({
		Title = "Refresh market items",
		Callback = function()
			v139()
		end
	})
	marketSection:AddToggle({
		Title = "Auto buy market item", Resources={movement="shop",dialog="shop"}, Momentary=true,
		Content = "Automatically buy selected item repeatedly",
		Default = false,
		Callback = function(p31)
			t3.Enabled = p31

			if p31 then
				worker("market", true, function()
					while t3.Enabled do
						if REBlackMarketPurchase and t3.TargetItem and t3.ItemIDs[t3.TargetItem] then
							local v144 = t3.ItemIDs[t3.TargetItem]

                            local display=v25(t3.TargetItem)
                            local root=LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                            local point=display and display.Position or root and root.Position
                            local result=vendorAction(point,function()
                                if not t3.Enabled or t3.ItemIDs[t3.TargetItem]~=v144 then return false end
                                REBlackMarketPurchase:FireServer(v144)
                                return true
                            end)
                            if result==false then t3.Enabled=false;break end
							task.wait(1)
						else
							task.wait(0.5)
						end
					end
				end)
			end
		end
	})
    local carrotWorker=false
    p3:AddToggle({
        Title="Auto Buy Carrot", StateKey="AutoBuyCarrot", Resources={movement="shop",dialog="shop"}, Momentary=true,
        Default=_G.Config.AutoBuyCarrot or false,
        Callback=function(value)
            _G.Config.AutoBuyCarrot=value
            if not value or carrotWorker then return end
            carrotWorker=true
            task.spawn(function()
                local ok,err=pcall(function()
                    while _G.Config.AutoBuyCarrot do
                        if buyTrip("Carrot",1)==false then _G.Config.AutoBuyCarrot=false;break end
                        task.wait(1)
                    end
                end)
                carrotWorker=false
                if not ok then _G.Config.AutoBuyCarrot=false;warn(tostring(err))end
            end)
        end
    })

	local t5 = {}
	local ok2, result2 = pcall(function()
		return require(ReplicatedStorage:WaitForChild("shared", 3):WaitForChild("modules", 3):WaitForChild("library", 3):WaitForChild("rods", 3))
	end)

    if ok2 and type(result2)=="table" then
        t5 = locations.CatalogNames(result2.Rods or result2.rods or result2)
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
        local v162 = locationText(p33)
        if ROD_DATA then
            local price = tonumber(ROD_DATA.price)
            v162 = v162 .. "\n" .. (price and price > 0 and tostring(price).." C$" or "Price unavailable")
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
    travelButton(p4,"Travel to rod location",function()return u157 end,v159)
	p4:AddButton({
		Title = "Buy Selected Rod (TP Method)", Resources={movement="shop",dialog="shop",checkout=true},
		Content = "Visit the vendor, automatically confirm once, then return.",
        Callback = function() buyTrip(u157,1) end
	})
	p4:AddButton({
		Title = "Open Prompt (Selected Rod)", Resources={movement="shop",dialog="shop",checkout=true},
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
        Title="Buy Selected Rod (Direct)", Resources={movement="shop",dialog="shop",checkout=true},
        Content="Uses the same confirmed vendor trip.",
        Callback=function() buyTrip(u157,1) end
    })
	p4:AddToggle({
		Title = "Auto Buy All Rods (TP Method)", StateKey="AutoBuyAllRods", Resources={rodBuyer=true},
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
        Title="Auto Buy All Rods (Direct Remote)", StateKey="AutoBuyAllRodsDirect", Resources={rodBuyer=true},
        Content="Uses the same confirmed vendor trips.",
        Default=_G.Config.AutoBuyAllRodsDirect or false,
        Callback=function(value)
            _G.Config.AutoBuyAllRodsDirect=value
            local rods=v152()
            if value and rods and rods.StartLoop then rods.StartLoop() end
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
		local npcs = workspace:FindFirstChild("world") and workspace.world:FindFirstChild("npcs")
		local Merlin = npcs and npcs:FindFirstChild("Merlin")
		if not Merlin then
            warn("[PLY Shop] Merlin is not loaded. No move made.")
            return false
        end
        local ProximityPrompt = Merlin:FindFirstChild("ProximityPrompt")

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

        return true
    end
	local function merlinCheckout(p41, p42)
		local v202 = t6[p41]

        if not v202 then return false end

		local DialogInteract

		pcall(function()
			DialogInteract = require(ReplicatedStorage.packages.Net):RemoteFunction("DialogInteract")
		end)

		if not DialogInteract then
			DialogInteract = ReplicatedStorage:FindFirstChild("packages") and ReplicatedStorage.packages:FindFirstChild("Net") and ReplicatedStorage.packages.Net:FindFirstChild("RF/DialogInteract")
		end

		if not DialogInteract then
			return false
		end

        local ok,result=pcall(function()
			if v202.startNode and v202.startChoice then
				DialogInteract:InvokeServer(v202.startNode, v202.startChoice)
				task.wait(0.08)
			end

			return DialogInteract:InvokeServer(v202.buyNode, p42 or v202.buyChoice or 1)
        end)
        return ok and result~=false
    end
    local function v201(key,amount,flag)
        while travelling or purchaseBusy do
            if flag and not _G.Config[flag] then return false end
            task.wait(.2)
        end
        if flag and not _G.Config[flag] then return false end
        local point=select(1,locations.ShopGuide("Enchant Relic"))
        return vendorAction(point,function()
            if not clone or not clone.Parent then
                if not v196() then return false end
            end
            return merlinCheckout(key,amount)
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

    travelButton(p5,"Travel to Merlin",function()return "Enchant Relic" end)
	p5:AddDropdown({
		Title = "Relic Buy Amount",
		Options = t7,
		Default = "1",
		Callback = function(p43)
			for i, v in ipairs(t7) do
				if v == p43 then
					n10 = tonumber(v)

					break
				end
			end
		end
	})
	p5:AddToggle({
		Title = "Auto Buy Relic (Spam)", StateKey="AutoBuyMerlin", Resources={movement="shop",dialog="shop"}, Momentary=true,
		Default = _G.Config.AutoBuyMerlin or false,
		Callback = function(p44)
			_G.Config.AutoBuyMerlin = p44

			if p44 then
				worker("merlinRelic", true, function()
					while _G.Config.AutoBuyMerlin do
						if v201("relic", n10,"AutoBuyMerlin")==false then _G.Config.AutoBuyMerlin=false; break end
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
			Title = v.Title, StateKey=v211, Resources={movement="shop",dialog="shop"}, Momentary=true,
			Default = _G.Config[v211] or false,
			Callback = function(p45)
				_G.Config[v211] = p45

				if p45 then
					worker(v211, true, function()
						if v201(v.Key, 1,v211)==false then _G.Config[v211]=false; return end

						while _G.Config[v211] do
							task.wait(1800)

							if _G.Config[v211] then
								if v201(v.Key, 1,v211)==false then _G.Config[v211]=false; return end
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
    local function installBuyer(moduleName)
        local module=v3(moduleName)
        if module and module.SetBuyer then module.SetBuyer(buyTrip) end
    end
    installBuyer("AutoBuyBait")
    installBuyer("AutoBuyRod")

end

return v13
