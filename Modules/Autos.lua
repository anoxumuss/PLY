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

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local function v7(p1)
	return _G.getMod and _G.getMod(p1) or nil
end
local function v17(p2, p3, p4, p5, p6, p7, p8, p9, p10, p11)
	local DataController = require(ReplicatedStorage:WaitForChild("client"):WaitForChild("legacyControllers"):WaitForChild("DataController"))
	local InventoryController

	pcall(function()
		InventoryController = require(ReplicatedStorage.client.legacyControllers.InventoryController)
	end)

	local function v20(p12)
		if p12:IsA("ProximityPrompt") and p12.Enabled then
			pcall(function()
				if workspace.CurrentCamera then
					local WorldPosition

					if p12.Parent:IsA("Attachment") then
						WorldPosition = p12.Parent.WorldPosition
					elseif p12.Parent:IsA("BasePart") then
						WorldPosition = p12.Parent.Position
					end

					if WorldPosition then
						workspace.CurrentCamera.CFrame = CFrame.lookAt(workspace.CurrentCamera.CFrame.Position, WorldPosition)
						task.wait(0.1)
					end
				end
			end)
			p12:InputHoldBegin()
			p12.HoldDuration = 0
			p12:InputHoldEnd()
		end
	end
	local function v22()
		if InventoryController and InventoryController.EquippedItemId then
			return InventoryController.EquippedItemId
		end

		local Character = LocalPlayer.Character

		if not Character then
			return nil
		end

		local Tool = Character:FindFirstChildOfClass("Tool")

		if not Tool then
			return nil
		end

		local link = Tool:FindFirstChild("link")

		return link and link.Value or nil
	end
	local function v26(p13)
		if not p13 then
			return nil
		end

		local Character = LocalPlayer.Character

		if not Character then
			return nil
		end

		local Humanoid = Character:FindFirstChildOfClass("Humanoid")

		if not Humanoid then
			return nil
		end

		local Tool = Character:FindFirstChildOfClass("Tool")

		if Tool then
			local link = Tool:FindFirstChild("link")

			if link and link.Value == p13 then
				return Tool
			end
		end

		local v31
		local v32, v33, v34 = ipairs(Character:GetChildren())
		local v35 = geniter(v32, v33, v34)

		while true do
			local v36 = table.pack(v35())

			if not v36[1] then
				break
			end

			local v37 = v36[3]

			if v37:IsA("Tool") then
				local link = v37:FindFirstChild("link")

				if link and link.Value == p13 then
					v31 = v37

					break
				end
			end
		end

		if not v31 then
			local Backpack = LocalPlayer:FindFirstChild("Backpack")

			if Backpack then
				local v40, v41, v42 = ipairs(Backpack:GetChildren())

				for _, v in v40, v41, v42 do
					if v:IsA("Tool") then
						local link = v:FindFirstChild("link")

						if link and link.Value == p13 then
							v31 = v

							break
						end
					end
				end
			end
		end

		if v31 and v31.Parent ~= Character then
			Humanoid:EquipTool(v31)

			local n1 = 0

			while v31.Parent ~= Character and n1 < 0.5 do
				task.wait(0.05)
				n1 += 0.05
			end
		end

		return v31
	end
	local function v47()
		local fish

		pcall(function()
			local library = require(game:GetService("ReplicatedStorage").shared.modules.library)

			if library and library.fish then
				fish = library.fish
			elseif typeof(library) == "table" then
				fish = library
			end
		end)

		if not fish then
			pcall(function()
				fish = require(game:GetService("ReplicatedStorage").shared.modules.library.fish)
			end)
		end

		return fish
	end

	local u50 = v47()
	local s2 = ""

	pcall(function()
		local events = ReplicatedStorage:WaitForChild("events", 5)

		if events then
			local function v53(p14)
				if typeof(p14) == "string" and string.find(p14:lower(), "appraise") then
					s2 = p14
				end
			end

			local anno_thought = events:FindFirstChild("anno_thought")

			if anno_thought then
				anno_thought.OnClientEvent:Connect(v53)
			end

			local anno_thought_big = events:FindFirstChild("anno_thought_big")

			if anno_thought_big then
				anno_thought_big.OnClientEvent:Connect(v53)
			end

			local anno_localthought = events:FindFirstChild("anno_localthought")

			if anno_localthought then
				anno_localthought.Event:Connect(v53)
			end

			local anno_localthoughtbig = events:FindFirstChild("anno_localthoughtbig")

			if anno_localthoughtbig then
				anno_localthoughtbig.Event:Connect(v53)
			end
		end

		local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")
		local announcements = PlayerGui and PlayerGui:FindFirstChild("hud") and PlayerGui.hud:FindFirstChild("safezone") and PlayerGui.hud.safezone:FindFirstChild("announcements")

		if announcements then
			announcements.ChildAdded:Connect(function(child)
				task.wait(0.05)

				local Main = child:FindFirstChild("Main")

				if Main then
					if Main:IsA("TextLabel") and Main.Text then
						if string.find(Main.Text:lower(), "appraise") then
							s2 = Main.Text
						end
					end
				end
			end)
		end
	end)

	local function v61(p15, p16, p17)
		pcall(function()
			game:GetService("StarterGui"):SetCore("SendNotification", {
				Title = p15 or "Auto Appraise",
				Text = p16 or "",
				Duration = p17 or 3
			})
		end)
		print(string.format("[%s] %s", tostring(p15), tostring(p16)))
	end
	local function v62(p18, p19)
		if not p19 or #p19 == 0 then
			return false, nil, nil, "No keywords"
		end

		local t1 = {}
		local v64, v65, v66 = ipairs(p19)

		for _, v in v64, v65, v66 do
			table.insert(t1, string.lower(v))
		end

		local Character = LocalPlayer.Character
		local Tool = Character and Character:FindFirstChildOfClass("Tool")
		local Backpack, v72, v73, v74, v75, v76

		if not Tool then
			Backpack = LocalPlayer:FindFirstChild("Backpack")

			if Backpack then
				if p18 then
					v72, v73, v74 = ipairs(Backpack:GetChildren())
					v75 = geniter(v72, v73, v74)

					while true do
						local v77 = table.pack(v75())

						if not v77[1] then
							break
						end

						v76 = v77[3]

						if v76:IsA("Tool") then
							if v76:FindFirstChild("link") and v76.link.Value == p18 then
								Tool = v76

								break
							end
						end
					end
				end
			end
		elseif p18 then
			if Tool:FindFirstChild("link") and Tool.link.Value ~= p18 then
				Backpack = LocalPlayer:FindFirstChild("Backpack")

				if Backpack then
					if p18 then
						v72, v73, v74 = ipairs(Backpack:GetChildren())
						v75 = geniter(v72, v73, v74)

						while true do
							local v78 = table.pack(v75())

							if not v78[1] then
								break
							end

							v76 = v78[3]

							if v76:IsA("Tool") then
								if v76:FindFirstChild("link") and v76.link.Value == p18 then
									Tool = v76

									break
								end
							end
						end
					end
				end
			end
		end

		local itemFromLink

		pcall(function()
			if Tool and InventoryController then
				if InventoryController.GetItemFromLink then
					itemFromLink = InventoryController:GetItemFromLink(Tool)
				end
			end

			if not itemFromLink then
				if InventoryController and InventoryController.EquippedItem then
					itemFromLink = InventoryController.EquippedItem
				end
			end

			if not itemFromLink and DataController and DataController.InventoryReplicator then
				local Value = Tool and Tool:FindFirstChild("link") and Tool.link.Value or p18

				if Value then
					itemFromLink = DataController.InventoryReplicator:TryIndex({
						"Inventory",
						Value
					})
				end
			end
		end)

		local s3 = ""

		if itemFromLink then
			local u82
			local u83

			pcall(function()
				local FischUtils = require(game:GetService("ReplicatedStorage").shared.utils.FischUtils)

				if FischUtils and FischUtils.ItemDisplay then
					local v85 = FischUtils.ItemDisplay(itemFromLink, {
						disable_color = true,
						disable_newlines = true
					})

					if v85 then
						u83 = tostring(v85)

						local v86 = u83:lower()

						for _, v in ipairs(t1) do
							if string.find(v86, v, 1, true) then
								u82 = v

								break
							end
						end
					end
				end
			end)

			if u82 then
				return true, u82, u83, u83
			end
		end

		if itemFromLink and itemFromLink.sub then
			local sub = itemFromLink.sub
			local v90 = tostring(sub.Mutation or "None")
			local tostring_ = tostring
			local Weight = sub.Weight or sub.weight
			local v93 = tostring_(Weight or "0")

			s3 = string.format("Mut: %s | W: %s", v90, v93)

			local v94, v95, v96 = pairs(sub)
			local v97, v98, v99

			for _, v in v94, v95, v96 do
				local v102 = tostring(v):lower()
				local exitTo

				for _, v2 in ipairs(t1) do
					if v2 == "shiny" and sub.Shiny == true then
						v97 = v2
						exitTo = 1

						break
					end

					if v2 == "sparkling" and sub.Sparkling == true then
						v98 = v2
						exitTo = 2

						break
					end

					if v102 == v2 then
						v99 = v2
						exitTo = 3

						break
					elseif v102 ~= "none" then
						if string.find(v102, v2, 1, true) then
							v99 = v2
							exitTo = 3

							break
						end
					end
				end

				if exitTo == 1 then
					local v106 = v97
					local name = itemFromLink.name or Tool and Tool.Name or "Item"

					return true, v106, name, s3
				end

				if exitTo == 2 then
					local v108 = v98
					local name = itemFromLink.name or Tool and Tool.Name or "Item"

					return true, v108, name, s3
				end

				if exitTo == 3 then
					local v110 = v99
					local name = itemFromLink.name or Tool and Tool.Name or "Item"

					return true, v110, name, s3
				end
			end

			if not u50 then
				u50 = v47()
			end

			local name = itemFromLink.name or Tool and Tool.Name

			if name and u50 and u50[name] then
				local v113 = u50[name]
				local v114 = tonumber(sub.Weight or sub.weight)

				if v114 and v113.WeightPool and v113.WeightPool[2] then
					local v115 = v113.WeightPool[2] / 10
					local v116, v117, v118 = ipairs(t1)

					for _, v in v116, v117, v118 do
						if v == "big" and v115 < v114 then
							return true, "Big", name, s3 .. string.format(" (Big: %.1f > %.1fkg)", v114, v115)
						end

						if v ~= "giant" or not (v115 * 1.5 <= v114) then
							continue
						end

						return true, "Giant", name, s3 .. string.format(" (Giant: %.1f > %.1fkg)", v114, v115)
					end
				end
			end
		end

		if s2 ~= "" then
			local v121 = s2:lower()
			local v122, v123, v124 = ipairs(t1)

			for _, v in v122, v123, v124 do
				if not string.find(v121, v, 1, true) then
					continue
				end

				return true, v, s2, s2
			end
		end

		if Tool then
			local v127 = Tool.Name:lower()
			local v128, v129, v130 = ipairs(t1)

			for _, v in v128, v129, v130 do
				if not string.find(v127, v, 1, true) then
					continue
				end

				local v133 = v
				local Name = Tool.Name
				local Name2 = s3 ~= "" and s3 or Tool.Name

				return true, v133, Name, Name2
			end

			local v136, v137, v138 = pairs(Tool:GetAttributes())
			local v139

			for _, v in v136, v137, v138 do
				local v142 = tostring(v):lower()
				local exitTo2

				for _, v2 in ipairs(t1) do
					if v142 == v2 then
						v139 = v2
						exitTo2 = 1

						break
					elseif v142 ~= "none" then
						if string.find(v142, v2, 1, true) then
							v139 = v2
							exitTo2 = 1

							break
						end
					end
				end

				if exitTo2 == 1 then
					local v146 = v139
					local Name = Tool.Name
					local Name2 = s3 ~= "" and s3 or Tool.Name

					return true, v146, Name, Name2
				end
			end
		end

		if itemFromLink and itemFromLink.name then
			local v149 = tostring(itemFromLink.name):lower()
			local v150, v151, v152 = ipairs(t1)

			for _, v in v150, v151, v152 do
				if not string.find(v149, v, 1, true) then
					continue
				end

				local v155 = v
				local name = itemFromLink.name
				local name2 = s3 ~= "" and s3 or itemFromLink.name

				return true, v155, name, name2
			end
		end

		return false, nil, nil, s3
	end
	local function v158(p20)
		return v62(nil, p20)
	end
	local function v159(p21)
		p21 = p21 or v22()

		if not p21 then
			return nil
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
			return nil
		end

		local v161 = Inventory[p21]

		if not v161 then
			return nil
		end

		local t2 = {
			Mutation = v161.sub and v161.sub.Mutation,
			Weight = v161.sub and v161.sub.Weight,
			Shiny = v161.sub and v161.sub.Shiny,
			Sparkling = v161.sub and v161.sub.Sparkling
		}

		return t2
	end
	local function v163(p22)
		local t3 = {}

		if type(p22) == "table" then
			for k, v in pairs(p22) do
				if type(k) == "string" and v == true then
					table.insert(t3, k)
				elseif type(k) == "number" and type(v) == "string" then
					table.insert(t3, v)
				end
			end
		elseif type(p22) == "string" and p22 ~= "" then
			table.insert(t3, p22)
		end

		return t3
	end

	local t4 = {
		talkNode = 1,
		talkChoice = 1,
		confirmNode = 3,
		confirmChoice = 1
	}

	pcall(function()
		local events = ReplicatedStorage:WaitForChild("events", 5)

		local function v169(p23, p24, p25)
			if p25 then
				if p25.dialog then
					local npc = typeof(p23) == "table" and p23.npc

					if string.find((npc and p23.npc.Name or p24 and p24.Parent and p24.Parent.Name or ""):lower(), "appraise") then
						for i, v in ipairs(p25.dialog) do
							if v.choices then
								for i2, choice in ipairs(v.choices) do
									local v175 = (typeof(choice) == "table" and choice.text or tostring(choice)):lower()

									if string.find(v175, "appraise") then
										t4.talkNode = i
										t4.talkChoice = i2

										if typeof(choice) == "table" and choice.nextline then
											t4.confirmNode = choice.nextline
											t4.confirmChoice = 1
										end
									elseif v175 == "yes!" or string.find(v175, "yes") then
										t4.confirmNode = i
										t4.confirmChoice = i2
									end
								end
							end
						end
					end

					return
				end
			end
		end

		if events then
			if events:FindFirstChild("dialogstart") then
				events.dialogstart.OnClientEvent:Connect(v169)
			end
		end

		if events and events:FindFirstChild("clientdialog") then
			events.clientdialog.Event:Connect(v169)
		end
	end)

	local function v176(p26, p27)
		local confirmNode = t4.confirmNode or p27 or 3

		pcall(function()
			p26:InvokeServer(t4.talkNode, t4.talkChoice)
			p26:InvokeServer(confirmNode, t4.confirmChoice or 1)
		end)
	end

	local t5 = {}
	local t6 = {}
	local s4 = "Appraiser"
	local u181 = false

	p7:AddDropdown({
		Title = "Select Multi Appraise",
		Content = "Select a multi appraise",
		Options = {
			"Mourned",
			"Fallen",
			"Coral",
			"Sweet",
			"Spooky",
			"Frightful",
			"Vined",
			"Poisoned",
			"Shrouded",
			"Spirit",
			"Beachy",
			"Popsicle",
			"Summer",
			"Mythical",
			"Greedy",
			"Abyssal",
			"Fossilized",
			"Lunar",
			"Midas",
			"Sparkling",
			"Shiny",
			"Glossy",
			"Silver",
			"Mosaic",
			"Hexed",
			"Electric",
			"Crimson",
			"Festive",
			"Jolly",
			"Scorched",
			"Darkened",
			"Translucent",
			"Frozen",
			"Negative",
			"Albino",
			"Amber",
			"Big",
			"Giant"
		},
		Multi = true,
		Callback = function(p28)
			t5 = p28 or {}
		end
	})
	p7:AddDropdown({
		Title = "Select Appraiser Location",
		Content = "Choose which appraiser to use",
		Options = {
			"Appraiser",
			"Drowned Appraiser"
		},
		Multi = false,
		Default = "Appraiser",
		Callback = function(p29)
			s4 = p29
		end
	})

	local v182

	v182 = p7:AddToggle({
		Title = "Auto Appraise on held",
		Default = false,
		Callback = function(p30)
			u181 = p30

			if p30 then
				task.spawn(function()
					local RFDialogInteract = ReplicatedStorage:WaitForChild("packages"):WaitForChild("Net"):WaitForChild("RF/DialogInteract")
					local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
					local HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")
					local CFrame_ = HumanoidRootPart.CFrame
					local v187 = v163(t5)

					if #v187 == 0 then
						print("[AutoAppraise] Tidak ada keyword dipilih")
						u181 = false
						v182:SetValue(false)

						return
					end

					local Tool = Character:FindFirstChildOfClass("Tool")
					local v189 = v22()

					if v189 then
						if Tool then
							local v190, v191, v192 = v62(v189, v187)

							if v190 then
								print("[AutoAppraise] Item sudah match:", v192, "| keyword:", v191)
								u181 = false
								v182:SetValue(false)

								return
							end

							local clone = Character:Clone()

							clone.Name = "PlayerClone_BYPASS"

							for _, descendant in ipairs(clone:GetDescendants()) do
								if descendant:IsA("Script") or descendant:IsA("LocalScript") then
									descendant:Destroy()
								end
							end

							if clone:FindFirstChild("HumanoidRootPart") then
								clone.HumanoidRootPart.CFrame = CFrame_
								clone.HumanoidRootPart.Anchored = true
							end

							clone.Parent = workspace

							local CurrentCamera = workspace.CurrentCamera
							local CameraSubject = CurrentCamera.CameraSubject
							local CameraType = CurrentCamera.CameraType

							if clone:FindFirstChild("Humanoid") and s4 ~= "Drowned Appraiser" then
								CurrentCamera.CameraSubject = clone.Humanoid
								CurrentCamera.CameraType = Enum.CameraType.Custom
							end

							task.wait(0.2)

							local cFrame, s5

							if s4 == "Drowned Appraiser" then
								cFrame = CFrame.new(3170, -1099, 775)
								s5 = "DrownedAppraiser"
							else
								cFrame = CFrame.new(448.786102, 150.529297, 206.834045, -0.617013216, 6.03e-08, -0.786952794, 5.42e-08, 1, 3.4e-08, 0.786952794, -2.16e-08, -0.617013216)
								s5 = "Appraiser"
							end

							HumanoidRootPart.CFrame = cFrame
							task.wait(3)

							local v201 = workspace.world.npcs:WaitForChild(s5, 10)

							if not v201 then
								print("[AutoAppraise] Appraiser tidak ditemukan")
								clone:Destroy()
								HumanoidRootPart.CFrame = CFrame_
								CurrentCamera.CameraSubject = CameraSubject
								CurrentCamera.CameraType = CameraType
								u181 = false
								v182:SetValue(false)

								return
							end

							local HumanoidRootPart2 = v201:WaitForChild("HumanoidRootPart", 3)
							local ProximityPrompt = v201:FindFirstChild("ProximityPrompt")

							if ProximityPrompt then
								ProximityPrompt.Enabled = true
							end

							if s4 == "Drowned Appraiser" then
								local Appraiser = workspace.world.npcs:FindFirstChild("Appraiser")

								if Appraiser and Appraiser:FindFirstChild("ProximityPrompt") then
									Appraiser.ProximityPrompt.Enabled = false
								end
							else
								local DrownedAppraiser = workspace.world.npcs:FindFirstChild("DrownedAppraiser")

								if DrownedAppraiser and DrownedAppraiser:FindFirstChild("ProximityPrompt") then
									DrownedAppraiser.ProximityPrompt.Enabled = false
								end
							end

							if not HumanoidRootPart2 or not ProximityPrompt then
								print("[AutoAppraise] HRP / ProximityPrompt tidak ada")
								clone:Destroy()
								HumanoidRootPart.CFrame = CFrame_
								CurrentCamera.CameraSubject = CameraSubject
								CurrentCamera.CameraType = CameraType
								u181 = false
								v182:SetValue(false)

								return
							end

							local Parent = ProximityPrompt.Parent
							local Position

							if Parent then
								if Parent:IsA("Model") then
									Position = Parent:GetPivot().Position
								elseif Parent:IsA("BasePart") then
									Position = Parent.Position
								elseif Parent:IsA("Attachment") then
									Position = Parent.WorldPosition
								end
							end

							if Position and s4 ~= "Drowned Appraiser" then
								CurrentCamera.CameraType = Enum.CameraType.Scriptable
								pcall(function()
									CurrentCamera.CFrame = CFrame.new(CurrentCamera.CFrame.Position, Position)
								end)
								task.wait(1)
							end

							v20(ProximityPrompt)
							task.wait(3)
							v176(RFDialogInteract, s4 == "Drowned Appraiser" and 6 or 3)
							task.wait(0.5)

							local clone2 = v201:Clone()

							clone2.Name = "BYPASS_APPRAISER"

							if clone2:FindFirstChild("HumanoidRootPart") then
								clone2.HumanoidRootPart.CFrame = HumanoidRootPart2.CFrame
								clone2.HumanoidRootPart.Anchored = true
							end

							clone2.Parent = workspace.world.npcs
							task.wait(0.3)

							if s4 ~= "Drowned Appraiser" then
								HumanoidRootPart.CFrame = CFrame_
								task.wait(0.3)
								CurrentCamera.CameraSubject = Character.Humanoid
								CurrentCamera.CameraType = Enum.CameraType.Custom
								task.wait(0.2)
							end

							if clone and clone.Parent then
								clone:Destroy()
							end

							local Name = Tool.Name or "Item"

							local function v210(p31, p32, p33)
								local Inventory

								pcall(function()
									if DataController.InventoryReplicator then
										Inventory = DataController.InventoryReplicator:Index({ "Inventory" })
									else
										Inventory = DataController.fetch("Inventory")
									end
								end)

								if Inventory then
									for k, v in pairs(Inventory) do
										if type(v) ~= "table" or v.name ~= p31 or p33[k] then
											continue
										end

										local v214 = v62(k, p32)

										if v214 then
											p33[k] = true

											continue
										end

										return k
									end
								end

								local Backpack = LocalPlayer:FindFirstChild("Backpack")

								if Backpack then
									for _, child in ipairs(Backpack:GetChildren()) do
										if not child:IsA("Tool") or child.Name ~= p31 then
											continue
										end

										local link = child:FindFirstChild("link")
										local Value = link and link.Value ~= "" and link.Value or child.Name

										if p33[Value] then
											continue
										end

										local v222 = v62(Value, p32)

										if v222 then
											p33[Value] = true

											continue
										end

										return Value
									end
								end

								return nil
							end

							v61("Auto Appraise", "Target: " .. table.concat(v187, ", "), 2)

							local v225, v226, _, v228 = v62(v189, v187)

							if v225 then
								v61("Auto Appraise", "Item already has: " .. tostring(v226) .. " (" .. tostring(v228) .. ")", 4)
							else
								local v229 = s4 == "Drowned Appraiser" and 6 or 3
								local n2 = 0

								while u181 do
									n2 += 1
									s2 = ""
									v176(RFDialogInteract, v229)
									task.wait(0.12)

									local v231, v232, v233, v234 = v62(v189, v187)

									if n2 % 3 == 0 or v231 then
										v61("Roll #" .. n2, string.format("%s (%s)", tostring(v233 or Name), tostring(v234)), 1.5)
									end

									if v231 then
										v61("🎉 SUCCESS!", string.format("Got %s on %s! (%s)", tostring(v232), tostring(v233), tostring(v234)), 5)

										break
									end
								end
							end

							if clone2 and clone2.Parent then
								clone2:Destroy()
							end

							pcall(function()
								if s4 == "Drowned Appraiser" then
									HumanoidRootPart.CFrame = CFrame_
								end

								CurrentCamera.CameraSubject = CameraSubject
								CurrentCamera.CameraType = CameraType
							end)
							u181 = false
							v182:SetValue(false)

							return
						end
					end

					print("[AutoAppraise] Silakan lengkapi item terlebih dahulu!")
					u181 = false
					v182:SetValue(false)
				end)

				return
			end
		end
	})

	local function v235()
		local t7 = {}
		local Inventory

		pcall(function()
			if DataController.InventoryReplicator then
				Inventory = DataController.InventoryReplicator:Index({ "Inventory" })
			else
				Inventory = DataController.fetch("Inventory")
			end
		end)

		if not Inventory then
			return t7
		end

		for k, v in pairs(Inventory) do
			if type(v) == "table" and v.name then
				table.insert(t7, {
					Display = v.name .. " (" .. tostring(k):sub(1, 5) .. ")",
					Value = k
				})
			end
		end

		return t7
	end
	local function v240(p34)
		local v241 = v235()
		local t8 = {}

		for _, v in ipairs(v241) do
			table.insert(t8, v.Display)
		end

		pcall(function()
			if p34.SetValues then
				p34:SetValues(t8)
			elseif p34.SetOptions then
				p34:SetOptions(t8)
			elseif p34.Refresh then
				p34:Refresh(t8)
			end
		end)
		p34.ItemMap = {}

		for _, v in ipairs(v241) do
			p34.ItemMap[v.Display] = v.Value
		end
	end

	local v247

	v247 = p7:AddDropdown({
		Title = "Select Fisch Appraise",
		Multi = true,
		Options = {},
		Callback = function(p35)
			if type(p35) == "table" then
				t6 = {}

				for _, v in ipairs(p35) do
					table.insert(t6, v247.ItemMap[v] or v)
				end
			else
				t6 = v247.ItemMap[p35] or p35
			end
		end
	})
	v240(v247)
	p7:AddSeperator({
		Title = "Auto Appraise All Selected"
	})

	local v250

	v250 = p7:AddToggle({
		Title = "Auto Appraise All Selected Fisch",
		Default = false,
		Callback = function(p36)
			u181 = p36

			if not p36 then
				return
			end

			task.spawn(function()
				local RFDialogInteract = ReplicatedStorage:WaitForChild("packages"):WaitForChild("Net"):WaitForChild("RF/DialogInteract")
				local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
				local HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")
				local CFrame_ = HumanoidRootPart.CFrame
				local Backpack = LocalPlayer:WaitForChild("Backpack")
				local v256 = v163(t5)

				if #v256 == 0 then
					print("[AutoAppraise All] Tidak ada mutation terpilih")
					u181 = false
					v250:SetValue(false)

					return
				end

				if not t6 or #t6 == 0 then
					print("[AutoAppraise All] Tidak ada ikan target terpilih")
					u181 = false
					v250:SetValue(false)

					return
				end

				local clone = Character:Clone()

				clone.Name = "PlayerClone_BYPASS_ALL"

				for _, descendant in ipairs(clone:GetDescendants()) do
					if descendant:IsA("Script") or descendant:IsA("LocalScript") then
						descendant:Destroy()
					end
				end

				if clone:FindFirstChild("HumanoidRootPart") then
					clone.HumanoidRootPart.CFrame = CFrame_
					clone.HumanoidRootPart.Anchored = true
				end

				clone.Parent = workspace

				local CameraSubject = workspace.CurrentCamera.CameraSubject
				local CameraType = workspace.CurrentCamera.CameraType

				if clone:FindFirstChild("Humanoid") then
					if s4 ~= "Drowned Appraiser" then
						workspace.CurrentCamera.CameraSubject = clone.Humanoid
						workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
					end
				end

				task.wait(0.2)

				local cFrame, s6

				if s4 == "Drowned Appraiser" then
					cFrame = CFrame.new(3170, -1099, 775)
					s6 = "DrownedAppraiser"
				else
					cFrame = CFrame.new(448.786102, 150.529297, 206.834045, -0.617013216, 6.03e-08, -0.786952794, 5.42e-08, 1, 3.4e-08, 0.786952794, -2.16e-08, -0.617013216)
					s6 = "Appraiser"
				end

				HumanoidRootPart.CFrame = cFrame
				task.wait(3)

				local v264 = workspace.world.npcs:WaitForChild(s6, 10)

				if not v264 then
					clone:Destroy()
					HumanoidRootPart.CFrame = CFrame_
					workspace.CurrentCamera.CameraSubject = CameraSubject
					workspace.CurrentCamera.CameraType = CameraType
					u181 = false
					v250:SetValue(false)

					return
				end

				local HumanoidRootPart2 = v264:WaitForChild("HumanoidRootPart", 3)
				local ProximityPrompt = v264:FindFirstChild("ProximityPrompt")

				if ProximityPrompt then
					ProximityPrompt.Enabled = true
				end

				if s4 == "Drowned Appraiser" then
					local Appraiser = workspace.world.npcs:FindFirstChild("Appraiser")

					if Appraiser and Appraiser:FindFirstChild("ProximityPrompt") then
						Appraiser.ProximityPrompt.Enabled = false
					end
				else
					local DrownedAppraiser = workspace.world.npcs:FindFirstChild("DrownedAppraiser")

					if DrownedAppraiser and DrownedAppraiser:FindFirstChild("ProximityPrompt") then
						DrownedAppraiser.ProximityPrompt.Enabled = false
					end
				end

				if not HumanoidRootPart2 or not ProximityPrompt then
					clone:Destroy()
					HumanoidRootPart.CFrame = CFrame_
					workspace.CurrentCamera.CameraSubject = CameraSubject
					workspace.CurrentCamera.CameraType = CameraType
					u181 = false
					v250:SetValue(false)

					return
				end

				local Parent = ProximityPrompt.Parent
				local Position

				if Parent then
					if Parent:IsA("Model") then
						Position = Parent:GetPivot().Position
					elseif Parent:IsA("BasePart") then
						Position = Parent.Position
					elseif Parent:IsA("Attachment") then
						Position = Parent.WorldPosition
					end
				end

				if Position and s4 ~= "Drowned Appraiser" then
					workspace.CurrentCamera.CameraType = Enum.CameraType.Scriptable
					workspace.CurrentCamera.CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position, Position)
					task.wait(1)
				end

				v20(ProximityPrompt)
				task.wait(3)
				v176(RFDialogInteract, s4 == "Drowned Appraiser" and 6 or 3)
				task.wait(0.5)

				local clone2 = v264:Clone()

				clone2.Name = "BYPASS_APPRAISER_ALL"

				if clone2:FindFirstChild("HumanoidRootPart") then
					clone2.HumanoidRootPart.CFrame = HumanoidRootPart2.CFrame
					clone2.HumanoidRootPart.Anchored = true
				end

				clone2.Parent = workspace.world.npcs
				task.wait(0.3)

				if s4 ~= "Drowned Appraiser" then
					HumanoidRootPart.CFrame = CFrame_
					task.wait(0.3)
					workspace.CurrentCamera.CameraSubject = Character.Humanoid
					workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
					task.wait(0.2)
				end

				if clone and clone.Parent then
					clone:Destroy()
				end

				local t9 = {}

				for _, child in ipairs(Backpack:GetChildren()) do
					if child:IsA("Tool") then
						local v275 = false

						for _, v in ipairs(t6) do
							if string.find(string.lower(child.Name), string.lower(v), 1, true) then
								v275 = true

								break
							end
						end

						if v275 then
							table.insert(t9, child)
						end
					end
				end

				for _, v in ipairs(t9) do
					if not u181 then
						break
					end

					local Value = v:FindFirstChild("link") and v.link.Value

					if Value then
						v26(Value)
						task.wait(0.5)

						local v281, v282, v283 = v62(Value, v256)

						if v281 then
							print("[AutoAppraise All] Item", v283, "sudah memiliki mutation:", v282)
						else
							local v284 = s4 == "Drowned Appraiser" and 6 or 3
							local n3 = 0

							while u181 do
								n3 += 1
								s2 = ""
								v176(RFDialogInteract, v284)
								task.wait(0.12)

								local v286, v287, v288, v289 = v62(Value, v256)

								if n3 % 3 == 0 or v286 then
									v61("Roll #" .. n3, string.format("%s (%s)", tostring(v288 or v283), tostring(v289)), 1.5)
								end

								if v286 then
									v61("🎉 SUCCESS!", string.format("Got %s on %s! (%s)", tostring(v287), tostring(v288), tostring(v289)), 5)

									break
								end
							end

							task.wait(0.3)
						end
					end
				end

				if clone2 and clone2.Parent then
					clone2:Destroy()
				end

				pcall(function()
					if s4 == "Drowned Appraiser" then
						HumanoidRootPart.CFrame = CFrame_
					end

					workspace.CurrentCamera.CameraSubject = CameraSubject
					workspace.CurrentCamera.CameraType = CameraType
				end)
				u181 = false
				v250:SetValue(false)
			end)
		end
	})
	p7:AddButton({
		Title = "Refresh Appraise Dropdown",
		Description = "Refresh the appraise dropdown list.",
		Callback = function()
			v240(v247)
		end
	})

	local u290 = false
	local t10 = {}
	local s7 = "Auto (Any Relic)"
	local t11 = {
		"Abyssal",
		"Anomalous",
		"Blessed",
		"Blessed Song",
		"Blood Reckoning",
		"Breezed",
		"Chaotic",
		"Chronos",
		"Clever",
		"Controlled",
		"Cryogenic",
		"Divine",
		"Empowered",
		"Flashline",
		"Frightful",
		"Ghastly",
		"Glittered",
		"Hasty",
		"Herculean",
		"Immortal",
		"Insight",
		"Invincible",
		"Keeperbound",
		"Long",
		"Lucky",
		"Lunar",
		"Momentum",
		"Mutated",
		"Mystical",
		"Noir",
		"Overclocked",
		"Piercing",
		"Quality",
		"Quantum",
		"Resilient",
		"Scavenger",
		"Scrapper",
		"Sea King",
		"Sea Overlord",
		"Sea Prince",
		"Solar",
		"Song of the Deep",
		"Spectral",
		"Starlight",
		"Steady",
		"Storming",
		"Swift",
		"Tenacity",
		"Tryhard",
		"Unbreakable",
		"Unforgiving",
		"Wise",
		"Wormhole",
		"Zeus"
	}

	pcall(function()
		local enchants = require(ReplicatedStorage.shared.modules.library.rods.enchants)

		if enchants and enchants.Enchants then
			local t12 = {}

			for k in pairs(enchants.Enchants) do
				table.insert(t12, tostring(k))
			end

			table.sort(t12)

			if #t12 > 0 then
				t11 = t12
			end
		end
	end)

	local function v297()
		local Value

		pcall(function()
			Value = require(ReplicatedStorage.shared.modules.SharedDataHelper).readLegacyPathValue(LocalPlayer, {
				"Stats",
				"rod"
			})
		end)

		if not Value or Value == "" then
			pcall(function()
				local PlayerStats = workspace:FindFirstChild("PlayerStats")

				PlayerStats = PlayerStats and workspace.PlayerStats:FindFirstChild(LocalPlayer.Name)

				if PlayerStats and PlayerStats:FindFirstChild("T") then
					if PlayerStats.T:FindFirstChild(LocalPlayer.Name) then
						Value = PlayerStats.T[LocalPlayer.Name].Stats.rod.Value
					end
				end
			end)
		end

		return Value
	end
	local function v300()
		local t13 = {}
		local v302 = v297()

		if v302 and v302 ~= "" then
			pcall(function()
				local t14 = {
					"Rods",
					v302
				}
				local v304 = require(ReplicatedStorage.shared.modules.SharedDataHelper).indexNewFormat(LocalPlayer, t14)

				if v304 then
					if v304.enchant and v304.enchant ~= "none" and v304.enchant ~= "" then
						table.insert(t13, tostring(v304.enchant))
					end

					if v304.secondaryEnchant and v304.secondaryEnchant ~= "none" and v304.secondaryEnchant ~= "" then
						table.insert(t13, tostring(v304.secondaryEnchant))
					end

					if v304.keeperboundEnchant and v304.keeperboundEnchant ~= "" then
						table.insert(t13, tostring(v304.keeperboundEnchant))
					end
				end
			end)
		end

		if #t13 == 0 and v302 then
			pcall(function()
				local hud = LocalPlayer:FindFirstChild("PlayerGui") and LocalPlayer.PlayerGui:FindFirstChild("hud")
				local enchants = hud and hud.safezone.equipment.rods.scroll.safezone[v302].rod.enchants

				if enchants then
					for _, child in pairs(enchants:GetChildren()) do
						if (child:IsA("TextLabel") or child:IsA("TextButton")) and child.Text ~= "" then
							table.insert(t13, child.Text)
						end
					end
				end
			end)
		end

		return t13
	end
	local function v309()
		if not t10 or #t10 == 0 or t10[1] == "None" and #t10 == 1 then
			return false
		end

		local v310 = v300()

		for _, v in ipairs(t10) do
			local v313 = string.lower(string.gsub(tostring(v), "%s+", ""))

			for _, v2 in ipairs(v310) do
				local v316 = string.lower(string.gsub(tostring(v2), "%s+", ""))

				if v316 == v313 or string.find(v316, v313) or string.find(v313, v316) then
					return true
				end
			end
		end

		return false
	end
	local function v317()
		local Character = LocalPlayer.Character
		local Backpack = LocalPlayer:FindFirstChild("Backpack")
		local t15 = {}

		local function v321(p37)
			if p37 and p37:IsA("Tool") then
				local Name = p37.Name

				if s7 ~= "Auto (Any Relic)" then
					if Name == s7 or string.find(Name, s7) then
						table.insert(t15, p37)
					end
				elseif string.find(Name, "Relic") then
					table.insert(t15, p37)
				end
			end
		end

		if Character then
			for _, child in ipairs(Character:GetChildren()) do
				v321(child)
			end
		end

		if Backpack then
			for _, child in ipairs(Backpack:GetChildren()) do
				v321(child)
			end
		end

		return t15[1]
	end
	local function v327()
		pcall(function()
			local ConfirmTarget = require(ReplicatedStorage.packages.Net):RemoteFunction("Enchant/ConfirmTarget")

			if ConfirmTarget then
				ConfirmTarget.OnClientInvoke = function()
					return true
				end
			end
		end)
		pcall(function()
			local events = ReplicatedStorage:FindFirstChild("events")
			local enchant = events and events:FindFirstChild("enchant")

			if enchant and enchant:IsA("RemoteFunction") then
				enchant.OnClientInvoke = function()
					return true
				end
			end
		end)
	end

	p8:AddDropdown({
		Title = "Select Multi Enchant",
		Content = "Select target enchants",
		Options = t11,
		Default = { "None" },
		Multi = true,
		Callback = function(p38)
			t10 = p38
		end
	})
	p8:AddDropdown({
		Title = "Select Relic",
		Content = "Select which relic to use",
		Options = {
			"Auto (Any Relic)",
			"Enchant Relic",
			"Sovereign Relic",
			"Abyssal Relic",
			"Cosmic Relic"
		},
		Default = "Auto (Any Relic)",
		Callback = function(p39)
			s7 = p39
		end
	})
	p8:AddToggle({
		Title = "Auto Enchant",
		Default = false,
		Callback = function(p40)
			u290 = p40

			if p40 then
				task.spawn(function()
					v327()

					local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
					local HumanoidRootPart = Character:WaitForChild("HumanoidRootPart", 5)
					local cFrame = CFrame.new(1310.5, -799.4, -82.7)

					if HumanoidRootPart then
						HumanoidRootPart.CFrame = cFrame * CFrame.new(0, 0, -5)
					end

					while u290 do
						task.wait(0.5)

						if not u290 then
							break
						end

						if v309() then
							warn("[AutoEnchant] Target enchant achieved! Stopping.")

							break
						end

						local v334 = v317()

						if v334 then
							if HumanoidRootPart and (HumanoidRootPart.Position - cFrame.Position).Magnitude > 25 then
								HumanoidRootPart.CFrame = cFrame * CFrame.new(0, 0, -5)
								task.wait(0.3)
							end

							local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

							if Humanoid and v334.Parent ~= Character then
								Humanoid:EquipTool(v334)
								task.wait(0.2)
							end

							local u336 = false

							pcall(function()
								local Interact = require(ReplicatedStorage.packages.Net):RemoteFunction("EnchantAltar/Interact")

								if Interact then
									Interact:InvokeServer(v334.Name)
									u336 = true
								end
							end)

							if not u336 then
								pcall(function()
									local EnchantAltar = workspace:FindFirstChild("world") and workspace.world:FindFirstChild("interactables") and workspace.world.interactables:FindFirstChild("Enchant Altar")
									local ProximityPrompt = EnchantAltar and EnchantAltar:FindFirstChildWhichIsA("ProximityPrompt", true)

									if ProximityPrompt then
										fireproximityprompt(ProximityPrompt)
									end
								end)
							end

							pcall(function()
								local hud = LocalPlayer.PlayerGui:FindFirstChild("hud")
								local safezone = hud and hud:FindFirstChild("safezone")
								local EnchantConfirm = safezone and safezone:FindFirstChild("EnchantConfirm")

								if EnchantConfirm and EnchantConfirm.Visible then
									local enchantButton = EnchantConfirm:FindFirstChild("enchantButton")

									if enchantButton then
										if getconnections then
											for _, v in ipairs(getconnections(enchantButton.Activated)) do
												v:Fire()
											end

											for _, v in ipairs(getconnections(enchantButton.MouseButton1Click)) do
												v:Fire()
											end
										end

										if firesignal then
											firesignal(enchantButton.Activated)
											firesignal(enchantButton.MouseButton1Click)
										end
									end
								end
							end)
							task.wait(1.5)
						else
							task.wait(1.5)
						end
					end
				end)
			end
		end
	})
	p4:AddButton({
		Title = "Teleport to Jack Marrow",
		Callback = function()
			if LocalPlayer.Character then
				if LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
					LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-2826, 215, 1518)
				end
			end
		end
	})
    local repairBusy=false
    p4:AddButton({
        Title = "Repair Map",
        Callback = function()
            if repairBusy then return end
            local function report(message)
                warn("[PLY Map Repair] "..message)
            end
            local character=LocalPlayer.Character
            local humanoid=character and character:FindFirstChildOfClass("Humanoid")
            local backpack=LocalPlayer:FindFirstChild("Backpack")
            local map=character and character:FindFirstChild("Treasure Map")
            if not map and backpack then map=backpack:FindFirstChild("Treasure Map")end
            if not humanoid or not map or not map:IsA("Tool") then
                report("A living character and Treasure Map tool are required.")
                return
            end
            local world=workspace:FindFirstChild("world")
            local npcs=world and world:FindFirstChild("npcs")
            local jack=npcs and npcs:FindFirstChild("Jack Marrow")
            local treasure=jack and jack:FindFirstChild("treasure")
            local remote=treasure and treasure:FindFirstChild("repairmap")
            if not remote or not remote:IsA("RemoteFunction") then
                report("Jack Marrow's repair endpoint is not loaded. Visit the NPC and try again.")
                return
            end
            repairBusy=true
            local token={}
            repairBusy=token
            task.delay(15,function()
                if repairBusy==token then
                    repairBusy=false
                    report("Repair request timed out; outcome is unknown.")
                end
            end)
            local ok,result=pcall(function()
                if map.Parent~=character then humanoid:EquipTool(map)end
                local deadline=os.clock()+2
                while map.Parent~=character and os.clock()<deadline do task.wait(.05)end
                if LocalPlayer.Character~=character or map.Parent~=character then
                    error("Map could not be equipped.")
                end
                return remote:InvokeServer()
            end)
            if repairBusy~=token then return end
            repairBusy=false
            if not ok then report("Repair failed: "..tostring(result))
            elseif result==false then report("The game rejected this repair request.")
            else report("Repair request completed. Check the map; server confirmation is required.")end
        end
    })

	-- Removed unsolicited staff monitoring, reporting and forced shutdown.
	p4:AddButton({
		Title = "Collect Treasure",
		Callback = function()
			for _, descendant in ipairs(workspace:GetDescendants()) do
				if descendant.ClassName == "ProximityPrompt" then
					descendant.HoldDuration = 0
				end
			end

			for _, descendant in pairs(workspace.world.chests:GetDescendants()) do
				if descendant:IsA("Part") then
					if descendant:FindFirstChild("ChestSetup") then
						LocalPlayer.Character.HumanoidRootPart.CFrame = descendant.CFrame

						for _, descendant2 in pairs(workspace.world.chests:GetDescendants()) do
							if descendant2.Name == "ProximityPrompt" then
								fireproximityprompt(descendant2)
							end
						end

						task.wait(1)
					end
				end
			end
		end
	})

	local Net = ReplicatedStorage:WaitForChild("packages"):WaitForChild("Net")
	local EventAppraise = LocalPlayer.PlayerGui:WaitForChild("EventAppraise").EventAppraise
	local REEventAppraiseServiceStartAppraise = Net:WaitForChild("RE/EventAppraiseService/StartAppraise")
	local REEventAppraiseServiceRequestAppraiseUI = Net:WaitForChild("RE/EventAppraiseService/RequestAppraiseUI")
	local REEventAppraiseServiceTakeNow = Net:WaitForChild("RE/EventAppraiseService/TakeNow")
	local RFEventAppraiseServiceSelectIndex = Net:WaitForChild("RF/EventAppraiseService/SelectIndex")
	local s8 = "Big"
	local u394 = false

	local function v395(p47)
		local v396 = (p47 - 1) * 3 + 1

		for i = v396, v396 + 2 do
			local ok, result = pcall(function()
				return RFEventAppraiseServiceSelectIndex:InvokeServer(i)
			end)

			if ok and result then
				break
			end
		end
	end
	local function v400(p48)
		local v401 = p48 or 5
		local n6 = 0

		while true do
			local v403 = true

			for _, child in ipairs(EventAppraise.List:GetChildren()) do
				local ItemName = child:FindFirstChild("ItemName")

				if not ItemName or ItemName.Text == "" then
					v403 = false

					break
				end
			end

			if v403 then
				if #EventAppraise.List:GetChildren() > 0 then
					break
				end

				task.wait(0.1)
				n6 += 0.1

				if v401 <= n6 then
					break
				end
			else
				task.wait(0.1)
				n6 += 0.1

				if not (v401 <= n6) then
					continue
				end
			end

			break
		end
	end
	local function v407()
		local hotbar = LocalPlayer.PlayerGui:WaitForChild("backpack"):WaitForChild("hotbar")
		local itemContainer = LocalPlayer.PlayerGui.backpack:WaitForChild("inventory"):WaitForChild("itemContainer")

		local function v410(p49)
			for _, child in ipairs(p49:GetChildren()) do
				local UIStroke = child:FindFirstChildOfClass("UIStroke")

				if not UIStroke or not (UIStroke.Color == Color3.fromRGB(255, 255, 255) and child:FindFirstChild("ItemName")) then
					continue
				end

				if not string.find(string.lower(child.ItemName.Text), string.lower(s8)) then
					continue
				end

				u394 = false

				return true
			end

			return false
		end

		local v414 = v410(hotbar) or v410(itemContainer)

		return v414
	end
	local function v415(p50)
		v400(1)

		for _, child in ipairs(EventAppraise.List:GetChildren()) do
			local ItemName = child:FindFirstChild("ItemName")

			if not ItemName or ItemName.Text == "" then
				continue
			end

			if not string.find(string.lower(ItemName.Text), string.lower(p50)) then
				continue
			end

			u394 = false

			return true
		end

		return false
	end
	local function v419(p51)
		if v407() then
			return
		end

		REEventAppraiseServiceRequestAppraiseUI:FireServer()
		task.wait(0.3)
		REEventAppraiseServiceStartAppraise:FireServer()
		task.wait(0.5)

		for i = 1, 7 do
			if not u394 then
				break
			end

			v395(i)
			task.wait(0.1)

			if v407() then
				return
			end
		end

		if not u394 then
			return
		end

		if v415(p51) then
			return
		end

		REEventAppraiseServiceTakeNow:FireServer()
	end

	p6:AddDropdown({
		Title = "Select Appraise Treasure",
		Multi = false,
		Options = {
			"Big",
			"Giant"
		},
		Default = "Big",
		Callback = function(p52)
			s8 = p52
		end
	})
	p6:AddToggle({
		Title = "Auto Treasure Appraise",
		Default = false,
		Callback = function(p53)
			u394 = p53

			if p53 then
				task.spawn(function()
					while u394 do
						v419(s8)
						task.wait(1)
					end
				end)
			end
		end
	})

	local t21 = {}
	local ok, result = pcall(function()
		return v7("TeleportZone")
	end)

	if ok and result and result.GetZoneList then
		t21 = result.GetZoneList()
	else
		local zones = workspace:FindFirstChild("zones")
		local fishing = zones and zones:FindFirstChild("fishing")

		if fishing then
			for _, child in pairs(fishing:GetChildren()) do
				table.insert(t21, child.Name)
			end

			table.sort(t21)
		end
	end

	local function v428(p54)
		local TeleportArea = v7("TeleportArea")

		if TeleportArea then
			if TeleportArea.TeleportToZone then
				TeleportArea.TeleportToZone(p54)
			elseif TeleportArea.teleportToFishingZone then
				TeleportArea.teleportToFishingZone(p54)
			end
		end
	end

	local t22 = {
		["Moosewood Village"] = CFrame.new(481, 151, 299),
		["Roslit Hamlet"] = CFrame.new(-1512, 140, 688),
		["Sunstone Island"] = CFrame.new(-885, 135, -1115),
		["Terrapin Island"] = CFrame.new(-153, 144, 1954),
		["The Depths"] = CFrame.new(980, -700, 1230),
		["Ancient Isles"] = CFrame.new(5737, 177, -57),
		["Forsaken Shores"] = CFrame.new(-2702, 169, 1798),
		["Crimson Cavern"] = CFrame.new(-1069, -361, -4811),
		["Luminescent Cavern"] = CFrame.new(-1050, -337, -4078),
		["Lost Jungle"] = CFrame.new(-2726, 226, -2186)
	}

	local function v431(p55)
		if not p55 then
			return nil
		end

		local v432 = tostring(p55):lower()

		for k in pairs(t22) do
			local match = k:lower():match("^(%S+)")

			if match and v432:find(match, 1, true) then
				return k
			end
		end

		return nil
	end

	local t23 = { "None" }

	for k in pairs(t22) do
		table.insert(t23, k)
	end

	local selectedZone = "None"
	local u438 = false

	local function v439(p56)
		if type(p56) == "table" then
			p56 = p56[1]
		end

		local v440 = t22[p56]

		if not v440 then
			return
		end

		local Character = LocalPlayer.Character
		local HumanoidRootPart = Character
		local Humanoid

		if HumanoidRootPart then
			HumanoidRootPart = Character:WaitForChild("HumanoidRootPart", 2)
			Humanoid = Character

			if Humanoid then
				Humanoid = Character:FindFirstChildOfClass("Humanoid")

				if HumanoidRootPart then
					pcall(function()
						HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
						HumanoidRootPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0)

						if Humanoid then
							Humanoid:ChangeState(Enum.HumanoidStateType.Running)
						end

						Character:PivotTo(v440 + Vector3.new(0, 2, 0))
						task.wait(0.02)
						HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
					end)

					return
				end
			elseif HumanoidRootPart then
				pcall(function()
					HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
					HumanoidRootPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0)

					if Humanoid then
						Humanoid:ChangeState(Enum.HumanoidStateType.Running)
					end

					Character:PivotTo(v440 + Vector3.new(0, 2, 0))
					task.wait(0.02)
					HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
				end)

				return
			end
		else
			if Character then
				Humanoid = Character:FindFirstChildOfClass("Humanoid")

				if HumanoidRootPart then
					pcall(function()
						HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
						HumanoidRootPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0)

						if Humanoid then
							Humanoid:ChangeState(Enum.HumanoidStateType.Running)
						end

						Character:PivotTo(v440 + Vector3.new(0, 2, 0))
						task.wait(0.02)
						HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
					end)

					return
				end
			end
		end
	end

	p3:AddSeperator({
		Title = "Quest Angler"
	})
	p3:AddDropdown({
		Title = "Select Quest Angler Location",
		Content = "Select Quest Angler",
		Options = t23,
		Default = { "None" },
		Multi = false,
		Callback = function(p57)
			if type(p57) == "table" then
				selectedZone = p57[1] or "None"
			else
				selectedZone = p57 or "None"
			end
		end
	})
	_G.QuestData = {
		Name = "None",
		Target = "None",
		Cooldown = "Ready",
		Status = "Idle",
		HaveFish = false
	}

	local function v444(p58)
		local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
		local QuestStatusWidget = PlayerGui:FindFirstChild("QuestStatusWidget")

		if not p58 then
			if QuestStatusWidget then
				QuestStatusWidget:Destroy()
			end

			return
		end

		if QuestStatusWidget then
			return
		end

		local ScreenGui = Instance.new("ScreenGui")

		ScreenGui.Name = "QuestStatusWidget"
		ScreenGui.Parent = PlayerGui
		ScreenGui.DisplayOrder = 99999999
		ScreenGui.IgnoreGuiInset = true
		ScreenGui.ResetOnSpawn = false

		local Frame = Instance.new("Frame")

		Frame.Name = "MainFrame"
		Frame.Size = UDim2.new(0, 180, 0, 100)
		Frame.Position = UDim2.new(0, 10, 1, -130)
		Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
		Frame.BackgroundTransparency = 0.25
		Frame.BorderSizePixel = 0
		Frame.Parent = ScreenGui

		local UICorner = Instance.new("UICorner")

		UICorner.CornerRadius = UDim.new(0, 18)
		UICorner.Parent = Frame

		local UIStroke = Instance.new("UIStroke")

		UIStroke.Color = Color3.fromRGB(255, 255, 255)
		UIStroke.Thickness = 1.2
		UIStroke.Transparency = 0.85
		UIStroke.Parent = Frame

		local UIGradient = Instance.new("UIGradient")

		UIGradient.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(45, 45, 45)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(15, 15, 15))
		})
		UIGradient.Rotation = 45
		UIGradient.Parent = Frame

		local Frame2 = Instance.new("Frame")

		Frame2.BackgroundTransparency = 1
		Frame2.Size = UDim2.new(1, 0, 0, 20)
		Frame2.Parent = Frame

		local function v453(p59, p60)
			local Frame3 = Instance.new("Frame")

			Frame3.Size = UDim2.new(0, 8, 0, 8)
			Frame3.Position = UDim2.new(0, p60, 0, 10)
			Frame3.BackgroundColor3 = p59
			Frame3.BorderSizePixel = 0
			Instance.new("UICorner", Frame3).CornerRadius = UDim.new(1, 0)
			Frame3.Parent = Frame2
		end

		v453(Color3.fromRGB(255, 95, 87), 12)
		v453(Color3.fromRGB(255, 189, 46), 26)
		v453(Color3.fromRGB(40, 201, 64), 40)

		local Frame3 = Instance.new("Frame")

		Frame3.BackgroundTransparency = 1
		Frame3.Size = UDim2.new(1, 0, 1, -28)
		Frame3.Position = UDim2.new(0, 0, 0, 28)
		Frame3.Parent = Frame

		local UIListLayout = Instance.new("UIListLayout")

		UIListLayout.Parent = Frame3
		UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
		UIListLayout.Padding = UDim.new(0, 2)

		local UIPadding = Instance.new("UIPadding")

		UIPadding.PaddingLeft = UDim.new(0, 15)
		UIPadding.Parent = Frame3

		local function createTextLabel(p61, p62, p63, p64)
			local TextLabel = Instance.new("TextLabel")

			TextLabel.Name = p61
			TextLabel.Size = UDim2.new(1, -15, 0, 14)
			TextLabel.BackgroundTransparency = 1
			TextLabel.TextColor3 = p63
			TextLabel.TextSize = 11
			TextLabel.Font = Enum.Font.GothamBold
			TextLabel.TextXAlignment = Enum.TextXAlignment.Left
			TextLabel.Text = p62
			TextLabel.LayoutOrder = p64
			TextLabel.Parent = Frame3

			return TextLabel
		end

		local color3 = Color3.fromRGB(180, 80, 255)
		local QuestLabel = createTextLabel("QuestLabel", "Quest: ...", color3, 1)
		local TargetLabel = createTextLabel("TargetLabel", "Target: ...", color3, 2)
		local BackpackLabel = createTextLabel("BackpackLabel", "Have: false", color3, 3)
		local StatusLabel = createTextLabel("StatusLabel", "Status: Idle", color3, 4)

		task.spawn(function()
			local s9 = ""
			local s10 = ""
			local s11 = ""
			local s12 = ""

			while ScreenGui and ScreenGui.Parent do
				local text = "Quest: " .. (_G.QuestData.Name or "None")
				local Target = _G.QuestData.Target
				local text2 = "Target: " .. (Target or "None")
				local text3 = "Have Fish: " .. tostring(_G.QuestData.HaveFish or "false")
				local text4 = "Status: " .. (_G.QuestData.Status or "Idle")

				if text ~= s9 then
					s9 = text
					QuestLabel.Text = text
				end

				if text2 ~= s10 then
					s10 = text2
					TargetLabel.Text = text2
				end

				if text3 ~= s11 then
					s11 = text3
					BackpackLabel.Text = text3
				end

				if text4 ~= s12 then
					s12 = text4
					StatusLabel.Text = text4
				end

				task.wait(1)
			end
		end)
	end

	p3:AddToggle({
		Title = "Auto Angler",
		Default = false,
		Callback = function(p65)
			u438 = p65
			v444(p65)

			if not u438 then
				task.spawn(function()
					_G.Config.selectedZoneADS = false
					v428("None")
				end)

				return
			end

			task.spawn(function()
				local v474, v475

				while true do
					if not u438 then
						return
					end

					local v476
					local module

					local function v478()
						local _ = pcall(function()
							if _G.PLYDebug == true then warn("[NewFish5 DEBUG] getQuest: starting check") end
						end)
						local PlayerStats = workspace:FindFirstChild("PlayerStats")
						local LocalPlayerName = PlayerStats and PlayerStats:FindFirstChild(LocalPlayer.Name)
						local T = LocalPlayerName and LocalPlayerName:FindFirstChild("T")
						local LocalPlayerName2 = T and T:FindFirstChild(LocalPlayer.Name)
						local Quests = LocalPlayerName2 and LocalPlayerName2:FindFirstChild("Quests")

						if Quests then
							for _, child in ipairs(Quests:GetChildren()) do
								if not child.Name:find("Angler Quest") then
									continue
								end

								local Name

								for _, child2 in ipairs(child:GetChildren()) do
									if child2.Name ~= "AutoComplete" and child2.Name ~= "Icon" and child2.Name ~= "Tracking" then
										if not child2.Name:find("_Goal") then
											Name = child2.Name

											break
										end
									end
								end

								pcall(function()
									if _G.PLYDebug == true then warn("[NewFish5 DEBUG] getQuest: found legacy quest") end
								end)

								return {
									Name = child.Name,
									Value = child.Value,
									TargetFish = Name,
									Legacy = true,
									Object = child
								}
							end
						end

						pcall(function()
							if _G.PLYDebug == true then warn("[NewFish5 DEBUG] getQuest: legacy check done, loading DataController") end
						end)

						if not module then
							pcall(function()
								local client = game:GetService("ReplicatedStorage"):WaitForChild("client", 1)
								local controllers = client and client:WaitForChild("controllers", 1)
								local DataController2 = controllers and controllers:WaitForChild("DataController", 1)

								if DataController2 then
									module = require(DataController2)
								end
							end)

							if not module then
								pcall(function()
									local client = game:GetService("ReplicatedStorage"):WaitForChild("client", 1)

									if client then
										local legacyControllers = client:WaitForChild("legacyControllers", 1)

										if legacyControllers then
											local DataController2 = legacyControllers:WaitForChild("DataController", 1)

											if DataController2 then
												module = require(DataController2)
											end
										end
									end
								end)
							end
						end

						pcall(function()
							if _G.PLYDebug == true then warn("[NewFish5 DEBUG] getQuest: DataController resolved: " .. tostring(module ~= nil)) end
						end)

						if module then
							local quests

							if module.PlayerDataReplicator and module.PlayerDataReplicator.Index then
								pcall(function()
									if _G.PLYDebug == true then warn("[NewFish5 DEBUG] getQuest: trying PlayerDataReplicator:Index") end
									quests = module.PlayerDataReplicator:Index({ "quests" })
								end)
								pcall(function()
									if _G.PLYDebug == true then warn("[NewFish5 DEBUG] getQuest: Index call finished. data exists: " .. tostring(quests ~= nil)) end
								end)
							else
								pcall(function()
									if _G.PLYDebug == true then warn("[NewFish5 DEBUG] getQuest: falling back to Get/fetch") end
									quests = module.Get and module:Get("quests") or module.fetch and module.fetch("quests")
								end)
								pcall(function()
									if _G.PLYDebug == true then warn("[NewFish5 DEBUG] getQuest: Get/fetch call finished. data exists: " .. tostring(quests ~= nil)) end
								end)
							end

							if quests then
								for k, quest in pairs(quests) do
									if not tostring(k):lower():find("angler") then
										continue
									end

									local Description = quest.Description or quest.Text or quest.Value or ""
									local Fish = quest.Fish or quest.Target or quest.FishName

									if not Fish then
										local v502 = Description:lower()

										for _, v in ipairs(namefish) do
											if v502:find(v:lower(), 1, true) then
												Fish = v

												break
											end
										end
									end

									pcall(function()
										if _G.PLYDebug == true then warn("[NewFish5 DEBUG] getQuest: found DataController quest: " .. tostring(k)) end
									end)

									return {
										Name = tostring(k),
										Value = Description,
										TargetFish = Fish,
										Legacy = false,
										Data = quest
									}
								end
							end
						end

						pcall(function()
							if _G.PLYDebug == true then warn("[NewFish5 DEBUG] getQuest: finished checking, returning nil") end
						end)

						return nil
					end
					local function v505()
						local Character = LocalPlayer.Character
						local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

						if not HumanoidRootPart then
							return false
						end

						for _, v in ipairs(game:GetService("CollectionService"):GetTagged("NewNpc")) do
							if not v:IsA("Model") then
								continue
							end

							if v:GetAttribute("NpcType") ~= "Angler" then
								continue
							end

							local HumanoidRootPart2 = v:FindFirstChild("HumanoidRootPart")

							if not HumanoidRootPart2 then
								continue
							end

							if (HumanoidRootPart2.Position - HumanoidRootPart.Position).Magnitude < 50 then
								local ProximityPrompt = v:FindFirstChildWhichIsA("ProximityPrompt", true)

								if not ProximityPrompt then
									continue
								end

								pcall(function()
									if workspace.CurrentCamera then
										workspace.CurrentCamera.CFrame = CFrame.lookAt(workspace.CurrentCamera.CFrame.Position, HumanoidRootPart2.Position)
									end
								end)
								task.wait(0.15)
								v20(ProximityPrompt)

								return true
							end
						end

						for _, child in pairs(workspace.world.npcs:GetChildren()) do
							local pos = child.Name:lower():find("angler") or child:GetAttribute("NpcType") == "Angler"

							if not child:IsA("Model") or not pos then
								continue
							end

							local HumanoidRootPart2 = child:FindFirstChild("HumanoidRootPart")

							if not HumanoidRootPart2 then
								continue
							end

							if (HumanoidRootPart2.Position - HumanoidRootPart.Position).Magnitude < 50 then
								local ProximityPrompt = child:FindFirstChildWhichIsA("ProximityPrompt", true)

								if not ProximityPrompt then
									continue
								end

								pcall(function()
									if workspace.CurrentCamera then
										workspace.CurrentCamera.CFrame = CFrame.lookAt(workspace.CurrentCamera.CFrame.Position, HumanoidRootPart2.Position)
									end
								end)
								task.wait(0.15)
								v20(ProximityPrompt)

								return true
							end
						end

						return false
					end

					_G.QuestData.Status = "Searching..."
					_G.QuestData.Name = "None"

					while u438 do
						pcall(function()
							if _G.PLYDebug == true then warn("[NewFish5 DEBUG] Loop tick. lastSelectedAngler = " .. tostring(selectedZone) .. " | quest = " .. tostring(v476 and v476.Name or "None")) end
						end)
						v476 = v478()

						if v476 then
							_G.QuestData.Status = "Quest Active!"
							_G.QuestData.Name = v476.Name or "Angler Quest"

							break
						end

						if selectedZone ~= "None" then
							_G.QuestData.Status = "Going to Angler..."
							v439(selectedZone)
							task.wait(1.2)

							local now = tick()

							_G.QuestData.Status = "Interacting..."

							local exitTo

							while tick() - now < 6 do
								if v505() then
									exitTo = 1

									break
								else
									task.wait(0.4)
								end
							end

							if exitTo == 1 then
								task.wait(0.3)
								pcall(function()
									local RFDialogInteract = ReplicatedStorage:WaitForChild("packages"):WaitForChild("Net"):WaitForChild("RF/DialogInteract")

									RFDialogInteract:InvokeServer(1, 1)
									task.wait(0.2)
									RFDialogInteract:InvokeServer(2, 1)
								end)

								for i = 1, 10 do
									local v521 = false
									local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")

									if PlayerGui then
										local t24 = {}
										local options = PlayerGui:FindFirstChild("options")
										local options2 = PlayerGui:FindFirstChild("hud") and PlayerGui.hud:FindFirstChild("safezone") and PlayerGui.hud.safezone:FindFirstChild("options")
										local optionsnew = PlayerGui:FindFirstChild("hud") and PlayerGui.hud:FindFirstChild("safezone") and PlayerGui.hud.safezone:FindFirstChild("optionsnew")

										do
											local values = table.pack(options, options2, optionsnew, PlayerGui:FindFirstChild("dialogue"))

											table.move(values, 1, values.n, 1, t24)
										end

										local v528, v529, v530 = ipairs(t24)
										local v531 = geniter(v528, v529, v530)

										repeat
											local v532 = table.pack(v531())

											if not v532[1] then
												break
											end

											local v533 = v532[3]

											if v533 and v533.Parent then
												local v534, v535, v536 = ipairs(v533:GetDescendants())
												local v537 = geniter(v534, v535, v536)
												local exitTo2

												while true do
													local v539 = table.pack(v537())

													if not v539[1] then
														break
													end

													v474 = v539[3]

													if v474:IsA("GuiButton") and v474.Visible then
														local TextLabel = v474:FindFirstChildWhichIsA("TextLabel", true)
														local v541 = (TextLabel and TextLabel.Text or v474:IsA("TextButton") and v474.Text or ""):lower()

														if v541:find("yes") or v541:find("sure") or v541:find("job") or v541:find("accept") or v541:find("take") or v541:find("1") or v541:find("talk") then
															exitTo2 = 1

															break
														end
													end
												end

												if exitTo2 == 1 then
													if getconnections then
														for _, v in pairs(getconnections(v474.Activated)) do
															pcall(function()
																v:Fire()
															end)
														end

														for _, v in pairs(getconnections(v474.MouseButton1Click)) do
															pcall(function()
																v:Fire()
															end)
														end
													end

													v521 = true
												end
											end
										until v521
									end

									if v521 then
										task.wait(0.3)

										break
									else
										task.wait(0.2)
									end
								end
							end
						end

						task.wait(1)
					end

					if not u438 then
						break
					end

					local v546 = tostring(v476.Value or ""):gsub(":$", ""):lower()
					local v547 = false
					local v548, v549, v550 = ipairs(t23)
					local v551 = geniter(v548, v549, v550)

					repeat
						local v552 = table.pack(v551())

						if not v552[1] then
							break
						end

						local v553 = v552[3]
						local v554, v555, v556 = v553:lower():gmatch("%S+")
						local v557 = geniter(v554, v555, v556)

						while true do
							local v558 = table.pack(v557())

							if not v558[1] then
								break
							elseif v546:find(v558[2], 1, true) and v553 ~= "None" then
								v547 = true

								break
							end
						end
					until v547

					if not (v547 or selectedZone == "None") then
						v547 = true
					end

					local TargetFish = v476.TargetFish

					if TargetFish then
						_G.QuestData.Target = TargetFish
						_G.QuestData.Status = "Target Identified"
					end

					local v560 = false

					if TargetFish then
						local Backpack = LocalPlayer.Backpack
						local Character = LocalPlayer.Character
						local v563 = Backpack:FindFirstChild(TargetFish) or Character and Character:FindFirstChild(TargetFish)

						_G.QuestData.HaveFish = v563 ~= nil

						if v563 then
							v560 = true
							_G.QuestData.Status = "Fish Caught! Returning..."

							local AutoCast = v7("AutoCast")

							if AutoCast then
								AutoCast(false)
							end

							local AutoReel = v7("AutoReel")

							if AutoReel then
								AutoReel(false)
							end

							local MiscFishing = v7("MiscFishing")

							if MiscFishing and MiscFishing.AutoEquipRod then
								MiscFishing.AutoEquipRod(false)
							end

							local Humanoid = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid")
							local wait, n7

							if Humanoid then
								pcall(function()
									Humanoid:UnequipTools()
								end)
								wait = task.wait
								n7 = 0.2
							else
								wait = task.wait
								n7 = 0.2
							end

							wait(n7)
							_G.Config.selectedZoneADS = false
							v428("None")

							local v570 = v431(v476.Value) or selectedZone

							if v570 ~= "None" then
								_G.QuestData.Status = "Going to Angler..."
								v439(v570)
								task.wait(1.5)
							end

							_G.QuestData.Status = "Equipping Fish..."

							local Humanoid2 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid")

							if Humanoid2 and v563.Parent then
								Humanoid2:EquipTool(v563)
							end

							task.wait(0.5)
							_G.QuestData.Status = "Turning In Quest..."

							local now = tick()

							while tick() - now < 12 do
								if not v505() then
									task.wait(0.5)

									continue
								end

								task.wait(0.3)
								pcall(function()
									local RFDialogInteract = ReplicatedStorage:WaitForChild("packages"):WaitForChild("Net"):WaitForChild("RF/DialogInteract")

									RFDialogInteract:InvokeServer(1, 1)
									task.wait(0.2)
									RFDialogInteract:InvokeServer(2, 1)
									task.wait(0.2)
									RFDialogInteract:InvokeServer(3, 1)
								end)

								for i = 1, 15 do
									local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")
									local v576 = false

									if PlayerGui then
										local t25 = {}
										local options = PlayerGui:FindFirstChild("options")
										local options2 = PlayerGui:FindFirstChild("hud") and PlayerGui.hud:FindFirstChild("safezone") and PlayerGui.hud.safezone:FindFirstChild("options")
										local optionsnew = PlayerGui:FindFirstChild("hud") and PlayerGui.hud:FindFirstChild("safezone") and PlayerGui.hud.safezone:FindFirstChild("optionsnew")

										do
											local values = table.pack(options, options2, optionsnew, PlayerGui:FindFirstChild("dialogue"))

											table.move(values, 1, values.n, 1, t25)
										end

										local v582, v583, v584 = ipairs(t25)
										local v585 = geniter(v582, v583, v584)

										repeat
											local v586 = table.pack(v585())

											if not v586[1] then
												break
											end

											local v587 = v586[3]

											if v587 and v587.Parent then
												local v588, v589, v590 = ipairs(v587:GetDescendants())
												local v591 = geniter(v588, v589, v590)
												local exitTo3

												while true do
													local v593 = table.pack(v591())

													if not v593[1] then
														break
													end

													v475 = v593[3]

													if v475:IsA("GuiButton") and v475.Visible then
														local TextLabel = v475:FindFirstChildWhichIsA("TextLabel", true)
														local v595 = (TextLabel and TextLabel.Text or v475:IsA("TextButton") and v475.Text or ""):lower()

														if v595:find("here") or v595:find("turn") or v595:find("fish") or v595:find("yes") or v595:find("submit") or v595:find("complete") or v595:find("1") or v595:find("2") then
															exitTo3 = 1

															break
														end
													end
												end

												if exitTo3 == 1 then
													if getconnections then
														for _, v in pairs(getconnections(v475.Activated)) do
															pcall(function()
																v:Fire()
															end)
														end

														for _, v in pairs(getconnections(v475.MouseButton1Click)) do
															pcall(function()
																v:Fire()
															end)
														end
													end

													v576 = true
												end
											end
										until v576
									end

									task.wait(0.2)
								end

								if Backpack:FindFirstChild(TargetFish) or Character and Character:FindFirstChild(TargetFish) then
									task.wait(0.5)

									continue
								end

								break
							end

							_G.QuestData.Status = "Claimed!"
							_G.QuestData.HaveFish = false
							task.wait(2)
						end
					end

					if not v560 and v547 then
						local v600 = false
						local v601, v602, v603 = pairs(t21)
						local v604 = geniter(v601, v602, v603)

						while true do
							local v605 = table.pack(v604())

							if not v605[1] then
								break
							end

							local v606 = v605[3]

							if v546:find(v606:lower(), 1, true) then
								v600 = true
								_G.Config.selectedZone = v606

								break
							end
						end

						if not v600 then
							local v607, v608, v609 = pairs(t21)
							local v610 = geniter(v607, v608, v609)

							while true do
								local v611 = table.pack(v610())

								if not v611[1] then
									break
								end

								local v612 = v611[3]
								local v613 = v612:lower()
								local match = v613:match("^(%S+)")

								if match and #match > 3 and v546:find(match, 1, true) and (v613 ~= "terrapin olm" or v546:find("olm")) then
									v600 = true
									_G.Config.selectedZone = v612

									break
								end
							end
						end

						if not (v600 or selectedZone == "None") then
							local v615 = selectedZone:lower()
							local v616, v617, v618 = pairs(t21)
							local v619 = geniter(v616, v617, v618)

							while true do
								local v620 = table.pack(v619())

								if not v620[1] then
									break
								end

								local v621 = v620[3]

								if v621:lower():find(v615, 1, true) then
									v600 = true
									_G.Config.selectedZone = v621

									break
								end
							end

							if not v600 then
								v600 = true
								_G.Config.selectedZone = selectedZone
							end
						end

						if not v600 then
							if _G.Config.selectedZoneADS then
								_G.Config.selectedZoneADS = false
								v428("None")
							end
						elseif not _G.Config.selectedZoneADS then
							_G.Config.selectedZoneADS = true
							v428(_G.Config.selectedZone)
							task.spawn(function()
								local InstantBobber = v7("InstantBobber")

								if InstantBobber then
									InstantBobber(true)
								end

								local AutoShake = v7("AutoShake")

								if AutoShake then
									AutoShake(true)
								end

								local AutoReel = v7("AutoReel")

								if AutoReel then
									AutoReel(true)
								end

								local MiscFishing = v7("MiscFishing")

								if MiscFishing and MiscFishing.AutoEquipRod then
									MiscFishing.AutoEquipRod(true)
								end

								task.wait(0.8)

								local AutoCast = v7("AutoCast")

								if AutoCast then
									AutoCast(true)
								end
							end)
						end
					end

					task.wait(1.5)
				end
			end)
		end
	})

	local t26 = {}

	p5:AddDropdown({
		Title = "Select Fish to Favorite",
		Content = "Select a multi favorite fish",
		Options = {
			"Frank",
			"Mustard Hat",
			"Freezing Shroom",
			"Glacial Fragment",
			"Penguin",
			"White Sturgeon",
			"Charybdis",
			"Lusca",
			"Akkorokamui",
			"Beach Crate",
			"Sunsquid",
			"Surfboard Ray",
			"Beach Ball Pufferfish",
			"Sunglasses",
			"Sea Sponge",
			"Lifeguard Whistle",
			"Sand Castle",
			"Sunscreen Bottle",
			"Tidepopper",
			"Coconut",
			"Shellphone",
			"Popsicle",
			"Message in a Bottle",
			"Tiki Mask",
			"Sandslasher",
			"Mango Smoothie",
			"Mango",
			"Mango Whale",
			"Black Iron Bucket",
			"Flashlight",
			"Singularity",
			"Snowflake",
			"Snowman",
			"Fridge",
			"Ghost",
			"Ghoul",
			"Poltergeist",
			"Golden Nessie",
			"Golden Scylla",
			"Golden Coin",
			"Slenderfish",
			"String",
			"Opalescent Catfish",
			"Pufferflute",
			"Mutated Crystal Shrimp",
			"Crystal Lobster",
			"Stringed Grouper",
			"Crystal Frilled Shark",
			"Musical Crab",
			"DJ Spinopus",
			"Blobfish",
			"Manatee",
			"Doubloon",
			"Friend Fish",
			"Squirrelfish",
			"French Grunt",
			"Sergeant Major",
			"Coney Grouper",
			"Doctorfish Tang",
			"Bluehead Wrasse",
			"Islandhopper Butterflyfish",
			"Stoplight Parrotfish",
			"Scrawled Filefish",
			"Spadefish",
			"Ocean Triggerfish",
			"Rock Hind",
			"Rainbow Grouper",
			"Spotted Moray Eel",
			"Great Barracuda",
			"Tilefish",
			"Black Grouper",
			"Clowned Triggerfish",
			"Flamekissed Hawkfish",
			"Mandarinfish",
			"Cobalt Angelfish",
			"Trevally",
			"Warty Frogfish",
			"Hidden Pipefish",
			"Mirage Toadfish",
			"Scalloped Hammerhead",
			"Great Goldcursed Shark",
			"Bloop Fish",
			"Baby Bloop Fish",
			"Magician Narwhal",
			"Beluga",
			"Narwhal",
			"Apex Leviathan",
			"Mosslurker",
			"Carrot Goldfish",
			"Carrot Pufferfish",
			"Carrot Minnow",
			"Carrot Eel",
			"Carrot Salmon",
			"Carrot Turtle",
			"Carrot Snapper",
			"Carrot Shark",
			"Moon Idol Sea 1",
			"Moon Idol",
			"Moon Arctic Char",
			"Silver Scuttler",
			"Pale Ghost Lumpfish",
			"Frost Ray",
			"Blue Langanose",
			"Starbellied Wolf Fish",
			"Icy Daggerfish",
			"Lunar Monkfish",
			"Moon Idol Sea 2",
			"Moonveil Killifish",
			"Gloamfin Gar",
			"Lurking Crescent Pike",
			"Moonridge Catfish",
			"Crescent Madtom",
			"Bog Lantern Goby",
			"Tarnished Moongill",
			"Shell",
			"Shrimpanzee",
			"Royal Tigerfish",
			"Slurpfloth",
			"Flamangler",
			"Orcanda",
			"Octophant",
			"Wretched Guppy",
			"Hollow Gazer",
			"Eldritch Spineback",
			"Abyssal Maw",
			"Bloodscript Eel",
			"Veilborn Parasite",
			"Profane Ray",
			"The Whispering One",
			"Minnowse",
			"Kittyfish",
			"Parrotfish",
			"Pengwhal",
			"Racuda",
			"Crocokoi",
			"Krabbit",
			"Siren Sheep",
			"Capybass",
			"Cluckfin",
			"Zebrafishlet",
			"Piglet Pike",
			"Squirrelray",
			"Duckfin Tuna",
			"Porcufish",
			"Piranhamunk",
			"Salmoose",
			"Mained Lionfish",
			"Seacow",
			"Mama Poot",
			"Ken",
			"Grouchy Smurf",
			"No Name",
			"Hefty",
			"Vanity",
			"Brainy Smurf",
			"Clumsy Smurf",
			"Papa Smurf",
			"Moxie",
			"Sunny O'Coin",
			"Rowdy McCharm",
			"Plumrick O'Luck",
			"O'Mango Goldgrin",
			"Blarney McBreeze",
			"Magma Leviathan",
			"Anglers Lantern",
			"Crowned Anglerfish",
			"Crystallized Seadragon",
			"Scylla",
			"Ember Catfish",
			"Blistered Eel",
			"Lava Lamprey",
			"Molten Minnow",
			"Pyro Pike",
			"Cinder Carp",
			"Scooty Salmon",
			"Burnt Betta",
			"Ashcloud Archerfish",
			"Slain Maw",
			"Black Veil Ray",
			"Bone Lanternfish",
			"Harbinger Koi",
			"Hexeye Snapper",
			"Rotfin Eel",
			"Siren’s Guppy",
			"Wraithfin",
			"Lovestorm Eel",
			"Lovestorm Eel Supercharged",
			"Tempest Ray",
			"Abyss Snapper",
			"Whirlpool Marlin",
			"Vortex Barracuda",
			"Typhoon Tuna",
			"Cyclone Mako",
			"Maelstorm Shark",
			"Void Angler",
			"Reef Minnow",
			"Coral Chromis",
			"Reef Goby",
			"Coral Guard",
			"Crystal Wrasse",
			"Reef Parrotfish",
			"Coral Emperor",
			"Grand Reef Guardian",
			"Glacier Glowfish",
			"Frozen Fangfish",
			"Hollow Flake Catfish",
			"Crystal Carp",
			"Hollyscale Trout",
			"Red Energy Crystal",
			"Green Energy Crystal",
			"Yellow Energy Crystal",
			"Blue Energy Crystal",
			"Glass Diamond",
			"Ice Anchovy",
			"Icy Salmon",
			"Icy Carp",
			"Frigid Crab",
			"Icy Tuna",
			"Icy Goldfish",
			"Frigid Antlers",
			"Frozen Walnut",
			"Ice Eel",
			"Frigid Shrimp",
			"Ice Jellyfish",
			"Ice Octopus",
			"Frigid Taco",
			"Snowfish",
			"Polar Alligator",
			"Frigid Mammoth Tusk",
			"Frost Minnow",
			"Snowflake Smelt",
			"Iced Perch",
			"Snowback Char",
			"Chillfin Herring",
			"Frozen Pike",
			"Icebreaker Haddock",
			"Frostjaw Cod",
			"Aaurora Trout",
			"Glacial Sturgeon",
			"Snowgill Dace",
			"Frostling Goby",
			"Chillback Whitefish",
			"Icy Walleye",
			"Shiverfin Haddock",
			"Frostbite Flounder",
			"Glacier Swordfish",
			"Icefang Barracuda",
			"Borealis Snapper",
			"Icebeard Shark",
			"Meg's Spine",
			"Meg's Fang",
			"Moon Wood",
			"Inferno Wood",
			"Ancient Wood",
			"Void Wood",
			"Moonstone",
			"Lapis Lazuli",
			"Opal",
			"Ruby",
			"Amethyst",
			"Deep Sea Fragment",
			"Solar Fragment",
			"Earth Fragment",
			"Ancient Fragment",
			"Megalodon",
			"Phantom Megalodon",
			"Ancient Megalodon",
			"Forsaken Algae",
			"Ancient Algae",
			"Mushgrove Algae",
			"Snowcap Algae",
			"Barracuda's Spine",
			"Fossil Fan",
			"Claw Gill",
			"Spine Bone",
			"Spine Blade",
			"Shark Fang",
			"Nessie's Spine",
			"Spined Fin",
			"Ancient Serpent Spine",
			"Resin",
			"Ancient Serpent Skull",
			"Palaeoniscum",
			"Birgeria",
			"Phanerorhynchus",
			"Diplurus",
			"Lepidotes",
			"Amblypterus",
			"Boots",
			"RocketFuel",
			"Speed Core",
			"The Depths Key",
			"Destroyed Fossil",
			"Scrap Metal",
			"Deep-sea Hatchetfish",
			"Deep-sea Dragonfish",
			"Luminescent Minnow",
			"Frilled Shark",
			"Depth Octopus",
			"Three-eyed Fish",
			"Goblin Shark",
			"Black Dragon Fish",
			"Spider Crab",
			"Nautilus",
			"Small Spine Chimera",
			"Ancient Eel",
			"Mutated Shark",
			"Barreleye Fish",
			"Sea Snake",
			"Ancient Depth Serpent",
			"Corsair Grouper",
			"Shortfin Mako Shark",
			"Galleon Goliath",
			"Buccaneer Barracuda",
			"Scurvy Sailfish",
			"Cutlass Fish",
			"Reefrunner Snapper",
			"Cursed Eel",
			"Shipwreck Barracuda",
			"Golden Seahorse",
			"Captain's Goldfish",
			"Piranha",
			"Cladoselache",
			"Anomalocaris",
			"Starfish",
			"Onychodus",
			"Acanthodii",
			"Xiphactinus",
			"Hyneria",
			"Hallucigenia",
			"Cobia",
			"Floppy",
			"Leedsichthys",
			"Ginsu Shark",
			"Dunkleosteus",
			"Helicoprion",
			"Mosasaurus",
			"Banana",
			"Tire",
			"Boot",
			"Driftwood",
			"Seaweed",
			"Log",
			"Rock",
			"Common Crate",
			"Bloop Cosmetic Crate",
			"Carbon Crate",
			"Fish Barrel",
			"Bait Crate",
			"Quality Bait Crate",
			"Enchant Relic",
			"Exalted Relic",
			"Song of the Deep",
			"Cosmic Relic",
			"Bone",
			"Gazerfish",
			"Brine Shrimp",
			"Globe Jellyfish",
			"Dweller Catfish",
			"Eyefestation",
			"Brine Phantom",
			"Spectral Serpent",
			"Stalactite",
			"Coral Geode",
			"Horseshoe Crab",
			"Slate Tuna",
			"Phantom Ray",
			"Rockstar Hermit Crab",
			"Cockatoo Squid",
			"Banditfish",
			"Midnight Axolotl",
			"Barbed Shark",
			"Emperor Jellyfish",
			"Sea Mine",
			"Pale Tang",
			"Bluefish",
			"Lapisjack",
			"Keepers Guardian",
			"Umbral Shark",
			"Red Snapper",
			"Anchovy",
			"Largemouth Bass",
			"Trout",
			"Bream",
			"Sockeye Salmon",
			"Carp",
			"Yellowfin Tuna",
			"Goldfish",
			"Snook",
			"Flounder",
			"Eel",
			"Pike",
			"Whiptail Catfish",
			"Whisker Bill",
			"Treble Bass",
			"Fungal Cluster",
			"White Perch",
			"Swamp Bass",
			"Bowfin",
			"Grey Carp",
			"Swamp Scallop",
			"Mushgrove Crab",
			"Marsh Gar",
			"Catfish",
			"Alligator",
			"Handfish",
			"Sea Bass",
			"Porgy",
			"Mullet",
			"Sardine",
			"Mackerel",
			"Haddock",
			"Shrimp",
			"Sand Dollar",
			"Mussel",
			"Barracuda",
			"Cod",
			"Salmon",
			"Amberjack",
			"Crab",
			"Scallop",
			"Prawn",
			"Oyster",
			"Nurse Shark",
			"Lobster",
			"Ancient Lobster",
			"Studster",
			"Slipper Lobster",
			"Scalloped Spiny Lobster",
			"Rock Lobster",
			"Lagoon Lobster",
			"Snowcap Lobster",
			"Langoustine",
			"Second Sea Lobster",
			"Spiny Sunstone Lobster",
			"Terrapin Lobster",
			"Western Rock Lobster",
			"Roslit Ray Lobster",
			"Lobster King",
			"Azureback Haddock School",
			"Blobfish School",
			"Bluefin Tuna School",
			"Coralwing Guppy School",
			"Duskwave Herring School",
			"Infernal Halibut School",
			"Moonveil Salmon School",
			"Pufferling School",
			"Sardines School",
			"Seaspawn Shrimp School",
			"Shiver Swarmfish School",
			"Veinfin Tetra School",
			"Coelacath",
			"Bluefin Tuna",
			"Halibut",
			"Stingray",
			"Sea Urchin",
			"Anglerfish",
			"Pufferfish",
			"Swordfish",
			"Sailfish",
			"Cookiecutter Shark",
			"Bull Shark",
			"Moonfish",
			"Crown Bass",
			"Flying Fish",
			"Rabbitfish",
			"Dolphin",
			"Sawfish",
			"Oarfish",
			"Great White Shark",
			"Great Hammerhead Shark",
			"Mythic Fish",
			"Sea Pickle",
			"Colossal Squid",
			"Whale Shark",
			"Long Pike",
			"Mustard",
			"Chub",
			"Perch",
			"Minnow",
			"Pearl",
			"Pumpkinseed",
			"Clownfish",
			"Blue Tang",
			"Butterflyfish",
			"Gilded Pearl",
			"Angelfish",
			"Squid",
			"Ribbon Eel",
			"Yellow Boxfish",
			"Clam",
			"Rose Pearl",
			"Arapaima",
			"Alligator Gar",
			"Suckermouth Catfish",
			"Mauve Pearl",
			"Dumbo Octopus",
			"Axolotl",
			"Deep Pearl",
			"Manta Ray",
			"Aurora Pearl",
			"Golden Sea Pearl",
			"Basalt",
			"Volcanic Geode",
			"Magma Tang",
			"Ember Snapper",
			"Ember Perch",
			"Pyrogrub",
			"Obsidian Salmon",
			"Obsidian Swordfish",
			"Molten Banshee",
			"Ice",
			"Bluegill",
			"Grayling",
			"Red Drum",
			"Herring",
			"Pollock",
			"Arctic Char",
			"Burbot",
			"Blackfish",
			"Skipjack Tuna",
			"Glacier Pike",
			"Lingcod",
			"Sturgeon",
			"Pond Emperor",
			"Ringle",
			"Glacierfish",
			"Sweetfish",
			"Glassfish",
			"Longtail Bass",
			"Red Tang",
			"Chinfish",
			"Trumpetfish",
			"Mahi Mahi",
			"Napoleonfish",
			"Sunfish",
			"Wiifish",
			"Voltfish",
			"Smallmouth Bass",
			"Gudgeon",
			"White Bass",
			"Walleye",
			"Redeye Bass",
			"Chinook Salmon",
			"King Oyster",
			"Golden Smallmouth Bass",
			"Olm",
			"Sea Turtle",
			"Spiderfish",
			"Night Shrimp",
			"Twilight Eel",
			"Fangborn Gar",
			"Abyssacuda",
			"Voidfin Mahi",
			"Rubber Ducky",
			"Isonade",
			"Ghoulfish",
			"Lurkerfish",
			"Candy Fish",
			"Zombiefish",
			"Skelefish",
			"Nessie",
			"Turkey",
			"Icicle",
			"Basic Present",
			"Unique Present",
			"Supreme Present",
			"Festive Bait Crate",
			"Cookie",
			"Glass of Milk",
			"Candy Cane Carp",
			"Santa Salmon",
			"Gingerbread Fish",
			"Ornament Fish",
			"Snowflake Flounder",
			"Olmdeer",
			"Santa Pufferfish",
			"Northstar Serpent",
			"Confetti Shark",
			"Tidal Pike",
			"Countdown Perch",
			"Hourglass Bass",
			"Eternal Frostwhale",
			"Cryoskin",
			"Frostscale Fangtooth",
			"Subzero Stargazer",
			"Chillshadow Chub",
			"Deep Freeze Devilfish",
			"Iceberg Isopod",
			"Cryo Coelacanth",
			"Polar Prowler",
			"Chillfin Chimaera",
			"Frozen Leviathan",
			"Lightning Minnow",
			"Thunder Bass",
			"Static Ray",
			"Storm Eel",
			"Voltfin Carp",
			"Thunder Serpet",
			"Lightning Pike",
			"Sparkfin Tetra",
			"Stormcloud Angelfish",
			"Zeus' Herald",
			"Colossal Carp",
			"Titan Tuna",
			"Giant Manta",
			"Leviathan Bass",
			"Massive Marlin",
			"Titanic Sturgeon",
			"Titanfang Grouper",
			"Deep Emperor",
			"Deep Behemoth",
			"Abyssal Goliath",
			"Sunken Silverscale",
			"Atlantean Anchovy",
			"Oracle Minnow",
			"Poseidon's Perch",
			"Marble Maiden",
			"Crystal Chorus",
			"Helios Ray",
			"Philosopher's Fish",
			"Atlantean Guardian",
			"Triton's Herald",
			"Twilight Glowfish",
			"Atlantean Alchemist",
			"Deep Crownfish",
			"Celestial Koi",
			"Column Crawler",
			"Atlantean Sardine",
			"Neptune's Nibbler",
			"Aqua Scribe",
			"Temple Drifter",
			"Mosaic Swimmer",
			"Echo Fisher",
			"Oracle's Eye",
			"Siren Singer",
			"Chronos Deep Swimmer",
			"Voidscale Guppy",
			"Starlit Weaver",
			"Mage Marlin",
			"King Jellyfish",
			"Shadowfang Snapper",
			"Tentacled Horror",
			"Tentacle Eel",
			"Deep One",
			"Eldritch Horror",
			"Kraken's Herald",
			"Abyssal King",
			"Void Emperor",
			"Abyssal Devourer",
			"The Kraken",
			"Ancient Kraken",
			"Orca",
			"Ancient Orca",
			"Blue Whale",
			"Moby",
			"Titanic Black Seadevil",
			"Leviathan Humpback Anglerfish",
			"Abyssal Bearded Seadevil",
			"Colossal Saccopharynx",
			"Radiant Triplewart Seadevil",
			"Deeplight Footballfish",
			"Voidglow Ghostfish",
			"Infant Giant Seadevil",
			"Giant Seadevil",
			"Quartzfin Queenfish",
			"Diamond Discus",
			"Emerald Elephantnose",
			"Sapphire Stargazer",
			"Ruby Rasbora",
			"Prismatic Parrotfish",
			"Crystal Corydoras",
			"Shimmering Silverside",
			"Inferno Hide",
			"Hellfire Haddock",
			"Embertail Eel",
			"Infernal Iguanafish",
			"Smoldering Stingray",
			"Pyrite Pufferfish",
			"Molten Moray",
			"Scalding Swordfish",
			"Blisterback Blenny",
			"Hydra Haddock",
			"Serpent Surgeonfish",
			"Kraken Koi",
			"Gorgon Grouper",
			"Cyclone Scorpionfish",
			"Siren Sculpin",
			"Typhoon Tailfin",
			"Twilight Tentaclefish",
			"Baby Pond Emperor",
			"Sea Leviathan",
			"Gale Snapper",
			"Drift Claw",
			"Foamrunner",
			"Sprayfin",
			"Ripple Spine",
			"Depth Lurker",
			"Surge Pike",
			"Abyss Dart",
			"Breaker Moth",
			"Tide Fang",
			"Wave Piercer",
			"Gust Tail",
			"Vortex Ray",
			"Storm Skipper",
			"Watching Glowfin",
			"Drifting Gildfin",
			"Blue Foamtail",
			"Redwood Duskray",
			"Oak Stripetail",
			"Pine Zephyrfish",
			"Parktail Spinesnapper",
			"Sunray Sunscale",
			"Thornfish",
			"Bogscale",
			"Murkdrifter",
			"Vinefish",
			"Canopy Tetra",
			"Hollow Snapper",
			"Fogstripe",
			"Temple Perch",
			"Relic Dart",
			"Eecho Koi",
			"Glade Lurker",
			"Jungle Phantom",
			"Idolfish",
			"Primordial Levi",
			"Ashscale Minnow",
			"Glowfin Skipper",
			"Pyre Fang",
			"Firecrest",
			"Lava Bream",
			"Moltenstripe",
			"Magma Pike",
			"Hellmaw Eel",
			"Sulfur Snapper",
			"Smogfish",
			"Sunflare Tetra",
			"Searfin",
			"Basalt Pike",
			"Furnace Leaper",
			"Smolderfang",
			"Blazebelly",
			"Cragscale",
			"Volcanic Prowler",
			"Inferno Chaser",
			"Cinder Dart",
			"Emberwing",
			"Scorchray",
			"Brimstone Angler",
			"Obsidian Koi",
			"Tropicspike",
			"Molten Ripple",
			"Tidallow",
			"Reefdart",
			"Crestscale",
			"Horizon Tetra",
			"Driftfin",
			"Lantern Snapper",
			"Abyss Flicker",
			"Whisper Eel",
			"Phantom Koi",
			"Blisterfish",
			"Gloombiter",
			"Rotjaw",
			"Murkslither",
			"Split Eye Snapper",
			"Tumor Pike",
			"Hollowfin",
			"Crawling Angler",
			"Veinspawn",
			"Screaming Fluke",
			"Chasm Leech",
			"Dreaming Aberration",
			"Abyssborn Monstrosity",
			"Cursed Thread",
			"Hogchoker",
			"Rock Gunnel",
			"Pupfish",
			"Four Eyes Fish",
			"Black Swallower",
			"Warty Angler",
			"Lumpclinger",
			"Snipefish",
			"Boarfish",
			"Telescopefish",
			"Fangtooth",
			"Velvet Belly Lanternshark",
			"Snakehead",
			"Sarcastic Fringehead",
			"Knifefish",
			"Tripod Fish",
			"Pelican Eel",
			"Bigfin Squid",
			"X-ray Tetra",
			"Psychedelic Frogfish",
			"Murkfin",
			"Brackscale",
			"Lagoon Dart",
			"Glimmer Guppy",
			"Swampjaw",
			"Algae Lurker",
			"Reed Striker",
			"Azure Prowler",
			"Phantom Brine",
			"Bloomtail",
			"Depth Drifter",
			"Verdant Mirage",
			"Toilet Fish",
			"Dogefin",
			"Tartaruga",
			"Tropical Bait Crate",
			"Jurassic Mosasaurus",
			"Gillicus",
			"Ooreochima",
			"Diplomystus",
			"Giant Lamprey",
			"Edestus",
			"Jurassic Helicoprion",
			"Dasyatis",
			"Rhizodus",
			"Azure Studfish",
			"Clown Brickfish",
			"Goldbrick",
			"Yellow Studfish",
			"Stud Turtle",
			"Brickhorse",
			"Cardinal Studfish",
			"Crab Stud",
			"Glow Brick",
			"Jellystud",
			"Stud Koi",
			"Stud Shark",
			"Studling Crab",
			"Studphin",
			"Tentabrick",
			"Studolodon",
			"Gem Salmon",
			"Bluegem Angelfish",
			"Coin Triggerfish",
			"Crowned Royal Gramma",
			"Emerald Angelfish",
			"Gem Anchovy",
			"Gemscale Mandarinfish",
			"Goldband Butterflyfish",
			"Gem Eel",
			"Golden Dorado",
			"Hidden Filefish",
			"Coin Squid",
			"Coin Piranha",
			"Net Wolffish",
			"Queen Angelfish",
			"Gem Dolphin",
			"Ruby Lionfish",
			"Gemstone Whale Shark",
			"Gem Marlin",
			"Goldfin Octopus",
			"Gem Blobfish",
			"Gulf Toadfish",
			"Oyster toadfish",
			"Smooth toadfish",
			"Splendid toadfish",
			"Bearded Toadfish",
			"Giant Moray"
		},
		Default = { "None" },
		Multi = true,
		Callback = function(p66)
			t26 = p66
		end
	})
	p5:AddToggle({
		Title = "Auto Favorite",
		Default = _G.Config.AutoFavorite or false,
		Callback = function(p67)
			_G.Config.AutoFavorite = p67

			if p67 then
				task.spawn(function()
					while _G.Config.AutoFavorite do
						local Backpack = LocalPlayer.Backpack

						for _, v in pairs(t26) do
							if not _G.Config.AutoFavorite then
								break
							end

							for _, child in pairs(Backpack:GetChildren()) do
								if child.Name == v and child:FindFirstChild("link") then
									pcall(function()
										ReplicatedStorage:WaitForChild("packages"):WaitForChild("Net"):WaitForChild("RE/Backpack/Favourite"):FireServer(child.link.Value, true)
									end)
									task.wait(0.1)
								end
							end
						end

						task.wait(1)
					end
				end)
			end
		end
	})
	p10:AddToggle({
		Title = "Auto Sell On Held",
		Default = _G.Config.AutoSellOnHeld,
		Callback = function(p68)
			_G.Config.AutoSellOnHeld = p68

			if p68 then
				task.spawn(function()
					while _G.Config.AutoSellOnHeld do
						local u633 = false

						pcall(function()
							local Character = game.Players.LocalPlayer.Character
							local Tool = Character and Character:FindFirstChildOfClass("Tool")

							if Tool and Tool:FindFirstChild("link") then
								local Value = Tool.link.Value
								local Inventory

								if DataController.InventoryReplicator then
									Inventory = DataController.InventoryReplicator:Index({ "Inventory" })
								else
									Inventory = DataController.fetch("Inventory")
								end

								if Inventory and Inventory[Value] then
									local v638 = Inventory[Value]
									local Mutation = v638.sub and v638.sub.Mutation

									if Mutation then
										local v640 = string.lower(tostring(Mutation))

										if string.find(v640, "shady", 1, true) then
											u633 = true
										elseif string.find(v640, "sludge", 1, true) then
											u633 = true

											return
										end
									end
								end
							end
						end)

						if u633 then
							pcall(function()
								local npcs = workspace:FindFirstChild("world") and workspace.world:FindFirstChild("npcs")
								local ShadyMerchant = npcs and npcs:FindFirstChild("Shady Merchant")

								ShadyMerchant = ShadyMerchant or workspace:FindFirstChild("Shady Merchant")

								local description = ShadyMerchant and ShadyMerchant:FindFirstChild("description")

								description = description and ShadyMerchant.description:FindFirstChild("idle")

								if ShadyMerchant and description then
									local t27 = { {
										voice = 12,
										uid = "Shady Merchant",
										npc = ShadyMerchant,
										idle = description
									} }
									local events = game:GetService("ReplicatedStorage"):FindFirstChild("events")

									if events and events:FindFirstChild("ShadySellAll") then
										events.ShadySellAll:InvokeServer(unpack(t27))
									end
								end
							end)
						else
							pcall(function()
								local npcs = workspace:FindFirstChild("world") and workspace.world:FindFirstChild("npcs")
								local MarcMerchant = npcs and npcs:FindFirstChild("Marc Merchant")

								MarcMerchant = MarcMerchant or workspace:FindFirstChild("Marc Merchant")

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
									Model.Parent = workspace
									MarcMerchant = Model
								end

								local t28 = { {
									voice = 12,
									idle = idle,
									npc = MarcMerchant
								} }
								local events = game:GetService("ReplicatedStorage"):FindFirstChild("events")

								if events and events:FindFirstChild("Sell") then
									events.Sell:InvokeServer(unpack(t28))
								end
							end)
						end

						task.wait(1)
					end
				end)
			end
		end
	})

	local u653 = false

	local function v654(p69)
		if p69 then
			if p69:IsA("Tool") then
				local v655 = p69.Name:lower()

				return v655:find("crate") or v655:find("geode") or v655:find("present") or v655:find("barrel") or v655:find("bait")
			end
		end

		return false
	end
	local function v656()
		pcall(function()
			local events = game:GetService("ReplicatedStorage"):WaitForChild("events", 5)
			local PromptAmount = events and events:WaitForChild("PromptAmount", 5)

			if PromptAmount then
				PromptAmount.OnClientInvoke = function(p70, p71)
					local u659 = p71 or 1

					pcall(function()
						local DataController2 = require(game:GetService("ReplicatedStorage").client.legacyControllers.DataController)

						if DataController2 and DataController2.InventoryReplicator then
							local n8 = 0

							for _, v in DataController2.InventoryReplicator:TryIndex({ "Inventory" }) do
								if v.name == p70 and (not v.sub or not v.sub.Favourited) then
									n8 += v.sub and v.sub.Stack or 1
								end
							end

							if n8 > 0 then
								u659 = n8
							end
						end
					end)

					return math.clamp(u659, 1, 1000), true
				end
			end
		end)
	end

	v656()
	p10:AddToggle({
		Title = "Auto Open Bait",
		Default = _G.Config.AutoOpenBait or false,
		Content = "Automatically opens bait crates & geodes in inventory",
		Callback = function(p72)
			_G.Config.AutoOpenBait = p72
			u653 = p72

			if not p72 then
				return
			end

			v656()
			task.spawn(function()
				local Character, Backpack

				while true do
					if not u653 or not _G.Config or not _G.Config.AutoOpenBait then
						return
					end

					Character = game.Players.LocalPlayer.Character
					Backpack = game.Players.LocalPlayer:FindFirstChild("Backpack")

					if not Character or not Backpack then
						task.wait(1)

						continue
					end

					break
				end

				local exitTo

				repeat
					local Tool = Character:FindFirstChildOfClass("Tool")

					if Tool and not v654(Tool) then
						Tool.Parent = Backpack
						task.wait(0.2)
					end

					local v668
					local v669, v670, v671 = ipairs(Character:GetChildren())
					local v672 = geniter(v669, v670, v671)

					while true do
						local v673 = table.pack(v672())

						if not v673[1] then
							break
						end

						local v674 = v673[3]

						if v654(v674) then
							v668 = v674

							break
						end
					end

					if v668 then
						if v668.Parent ~= Character then
							v668.Parent = Character
							task.wait(0.25)
						end

						if v668.Parent == Character then
							v668.Enabled = true
							v668:Activate()
							task.wait(0.65)
						end
					else
						local v675, v676, v677 = ipairs(Backpack:GetChildren())
						local v678 = geniter(v675, v676, v677)

						while true do
							local v679 = table.pack(v678())

							if not v679[1] then
								break
							end

							local v680 = v679[3]

							if v654(v680) then
								v668 = v680

								break
							end
						end

						if v668 then
							if v668.Parent ~= Character then
								v668.Parent = Character
								task.wait(0.25)
							end

							if v668.Parent == Character then
								v668.Enabled = true
								v668:Activate()
								task.wait(0.65)
							end
						else
							task.wait(1.5)
						end
					end

					exitTo = nil

					while u653 and _G.Config and _G.Config.AutoOpenBait do
						Character = game.Players.LocalPlayer.Character
						Backpack = game.Players.LocalPlayer:FindFirstChild("Backpack")

						if Character and Backpack then
							exitTo = 1

							break
						else
							task.wait(1)
						end
					end
				until exitTo ~= 1
			end)
		end
	})

	local function v681(p73)
		if not p73 or p73 == "" then
			return 0
		end

		local u682

		pcall(function()
			u682 = DataController.InventoryReplicator:Index({ "Inventory" })
		end)

		if not u682 then
			return 0
		end

		local n9 = 0

		for _, v in pairs(u682) do
			if type(v) == "table" and v.name == p73 then
				n9 += v.sub and v.sub.Stack or 1
			end
		end

		return n9
	end
	local function v686(p74, p75)
		local t29 = {}
		local t30 = {}

		for _, v in ipairs(p74) do
			local v691 = LocalPlayer.Backpack:FindFirstChild(v)
			local v692 = v681(v)

			if v691 and v692 > 0 then
				table.insert(t29, {
					name = v,
					item = v691,
					state = p75[v]
				})
				t30[v] = v692
				p75[v].lock = true
			end
		end

		if #t29 == 0 then
			return false
		end

		for _, v in ipairs(t29) do
			pcall(function()
				v.item.Parent = LocalPlayer.Character
			end)
		end

		task.wait(0.2)

		local v695 = false

		for i = 1, 3 do
			local v697 = true

			for _, v in ipairs(t29) do
				if not v.state.summoned then
					local VName = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild(v.name)

					if VName then
						pcall(function()
							VName:Activate()
						end)
					end
				end
			end

			task.wait(4)

			for _, v in ipairs(t29) do
				if not v.state.summoned then
					local v703 = v681(v.name)

					if v703 < t30[v.name] then
						v.state.lastStack = v703
						v.state.summoned = true
						v695 = true
					else
						v697 = false
					end
				end
			end

			if v697 then
				break
			end
		end

		for _, v in ipairs(t29) do
			local VName = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild(v.name)

			if VName then
				pcall(function()
					VName.Parent = LocalPlayer.Backpack
				end)
			end

			if not v.state.summoned then
				v.state.lastStack = v681(v.name)
			end

			v.state.lock = false
		end

		return v695
	end
	local function v707(p76)
		local t31 = {}

		if type(p76) == "table" then
			for k, v in pairs(p76) do
				if type(k) == "string" and v == true then
					table.insert(t31, k)
				elseif type(k) == "number" and type(v) == "string" then
					table.insert(t31, v)
				end
			end
		elseif type(p76) == "string" then
			if p76 ~= "" then
				table.insert(t31, p76)
			end
		end

		return t31
	end

	local t32 = {
		"Sundial Totem",
		"Clearcast Totem",
		"Tempest Totem",
		"Windset Totem",
		"Smokescreen Totem",
		"Meteor Totem",
		"Avalanche Totem",
		"Eclipse Totem",
		"Blizzard Totem",
		"Aurora Totem",
		"Zeus Storm Totem",
		"Poseidon Wrath Totem",
		"Blue Moon Totem",
		"Shiny Totem",
		"Sparkling Totem",
		"Mutation Totem",
		"Starfall Totem",
		"Rainbow Totem",
		"Megalodon Hunt Totem",
		"Kraken Hunt Totem",
		"Colossal Dragon Hunt Totem",
		"Scylla Hunt Totem",
		"Dripstone Collapse Totem"
	}

	p11:AddDropdown({
		Title = "Select Multi Day Totem",
		Options = t32,
		Default = _G.Config.SelectedDayTotems or {},
		PlaceHolder = "Select Totem - Day",
		Multi = true,
		Callback = function(p77)
			_G.Config.SelectedDayTotems = p77 or {}
		end
	})
	p11:AddDropdown({
		Title = "Select Multi Night Totem",
		Options = t32,
		Default = _G.Config.SelectedNightTotems or {},
		PlaceHolder = "Select Totem - Night",
		Multi = true,
		Callback = function(p78)
			_G.Config.SelectedNightTotems = p78 or {}
		end
	})
	_G.Config.AutoTotemRunning = false
	_G.Config.InfSundialRunning = false
	p11:AddToggle({
		Title = "Auto Multi Totem",
		Default = _G.Config.AutoTotemToggle or false,
		Callback = function(p79)
			_G.Config.AutoTotemToggle = p79

			if p79 then
				if _G.Config.AutoTotemRunning then
					return
				end

				_G.Config.AutoTotemRunning = true
				_G.Config.TotemState = {}
				_G.Config.LastCycle = ""
				task.spawn(function()
					while _G.Config.AutoTotemToggle do
						pcall(function()
							task.wait(0.3)

							local Value = ReplicatedStorage.world.cycle.Value

							if _G.Config.LastCycle ~= Value then
								_G.Config.TotemState = {}
								_G.Config.LastCycle = Value
								task.wait(0.5)
							end

							local v713 = v707(Value == "Day" and _G.Config.SelectedDayTotems or _G.Config.SelectedNightTotems)

							if #v713 == 0 then
								task.wait(2)

								return
							end

							local t33 = {}
							local t34 = {}

							for _, v in ipairs(v713) do
								if not _G.Config.AutoTotemToggle then
									break
								end

								local v718 = _G.Config.TotemState[v]

								if not v718 then
									v718 = {
										lastStack = v681(v),
										summoned = false,
										lock = false
									}
									_G.Config.TotemState[v] = v718
								end

								if not (v718.summoned or v718.lock) then
									local v719 = v681(v)

									if v719 < v718.lastStack then
										v718.summoned = true
										v718.lastStack = v719
									elseif workspace:FindFirstChild(LocalPlayer.Name) and workspace[LocalPlayer.Name]:FindFirstChild(v) then
										v718.summoned = true
									elseif v719 <= 0 then
										if _G.Config.AutoPurchaseIfNone then
											pcall(function()
												ReplicatedStorage.events.purchase:FireServer(v, "Item", nil, 1)
											end)
											task.wait(2)
											v718.lastStack = v681(v)
										end
									else
										table.insert(t33, v)
										t34[v] = v718
									end
								end

								table.insert(t33, v)
								t34[v] = v718
							end

							if #t33 > 0 then
								v686(t33, t34)
								task.wait(0.5)
							end
						end)
					end

					_G.Config.AutoTotemRunning = false
					_G.Config.TotemState = {}
				end)
			else
				_G.Config.AutoTotemToggle = false
				_G.Config.AutoTotemRunning = false
				_G.Config.TotemState = {}
			end
		end
	})

	local t35 = {
		Vector3.new(-1813, -137, -3281),
		Vector3.new(-1836, -103, -3321),
		Vector3.new(-1716, -100, -3392),
		Vector3.new(-950, -232, -2751),
		Vector3.new(-1155, -329, -4366),
		Vector3.new(-1161, -345, -4922),
		Vector3.new(-934, -361, -4771),
		Vector3.new(-5120, 158, -1629),
		Vector3.new(-5502, 153, -1962),
		Vector3.new(-5219, 158, -1511),
		Vector3.new(-4508, -699, -2027),
		Vector3.new(15, 136, 1933),
		Vector3.new(4376, -2009, -4728),
		Vector3.new(4453, -2710, -4600),
		Vector3.new(4376, -2706, -4749),
		Vector3.new(-4061, -561, 1529),
		Vector3.new(-3552, -550, 924),
		Vector3.new(-4231, -627, 2664),
		Vector3.new(-3952, -673, 2421),
		Vector3.new(-5018, -589, 1762),
		Vector3.new(-9068, -2346, 1050),
		Vector3.new(-8972, -2272, 150),
		Vector3.new(-8560, -2881, 847),
		Vector3.new(-8700, -2838, 786),
		Vector3.new(-9084, -2799, 860),
		Vector3.new(-8635, -3091, 504),
		Vector3.new(-8905, -3171, 464),
		Vector3.new(-7638, -4242, 426),
		Vector3.new(-8406, -4250, 148),
		Vector3.new(-8279, -4252, 596),
		Vector3.new(-8699, -4196, -521),
		Vector3.new(-8685, -4243, -313),
		Vector3.new(-8862, -4303, -892),
		Vector3.new(-8904, -4300, -8784),
		Vector3.new(-2885, 142, -2258),
		Vector3.new(-2584, -309, -3109),
		Vector3.new(-2570, -310, -2928),
		Vector3.new(-1934, -302, -3349),
		Vector3.new(-1885, 354, 198),
		Vector3.new(-3393, -1974, 3887),
		Vector3.new(-2941, -1954, 4252),
		Vector3.new(-4418, -11167, 1595),
		Vector3.new(-106, -566, 1578),
		Vector3.new(-87, -724, 1154),
		Vector3.new(908, -620, 616),
		Vector3.new(1007, -596, 1212),
		Vector3.new(1357, -614, 2357),
		Vector3.new(6026, 258, 589),
		Vector3.new(5944, 154, 453),
		Vector3.new(-3105, -756, 1667),
		Vector3.new(-3222, -768, 1866),
		Vector3.new(3038, -1102, 431),
		Vector3.new(4630, -1083, 835),
		Vector3.new(4311, -1086, 1045),
		Vector3.new(2999, -1126, 2046),
		Vector3.new(2383, -1011, 747),
		Vector3.new(20260, 273, 5596),
		Vector3.new(19862, 424, 5390),
		Vector3.new(20016, 900, 5675),
		Vector3.new(20067, 1226, 5413),
		Vector3.new(21236, 617, 3561),
		Vector3.new(21779.2, 133, 3909.5),
		Vector3.new(-711, -864, -9),
		Vector3.new(-790, -812, -316),
		Vector3.new(-265, -897, -99),
		Vector3.new(1523, -802, -238),
		Vector3.new(790, -716, -14),
		Vector3.new(567, 281, -2121),
		Vector3.new(285, 211, -2233),
		Vector3.new(-2796, 208, 1542),
		Vector3.new(2884, 136, 2705),
		Vector3.new(2794, 89, 2498),
		Vector3.new(1821, -324, -2440)
	}
	local v721

	v721 = p11:AddToggle({
		Title = "Auto Buy Aurora",
		Default = false,
		Callback = function(p80)
			_G.Config.AutoBuyAurora = p80

			if p80 then
				task.spawn(function()
					local Character = LocalPlayer.Character
					local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

					if not HumanoidRootPart then
						warn("[ShielD] Character or HumanoidRootPart not found!")
						v721:SetValue(false)

						return
					end

					local function v724()
						local ok2, result2 = pcall(function()
							local PlayerStats = workspace:FindFirstChild("PlayerStats")
							local LocalPlayerName = PlayerStats and PlayerStats:FindFirstChild(LocalPlayer.Name)
							local T = LocalPlayerName and LocalPlayerName:FindFirstChild("T")
							local LocalPlayerName2 = T

							LocalPlayerName2 = LocalPlayerName2 and T:FindFirstChild(LocalPlayer.Name)

							local Stats = LocalPlayerName2 and LocalPlayerName2:FindFirstChild("Stats")
							local coins = Stats and Stats:FindFirstChild("coins")

							return coins and coins.Value
						end)

						if ok2 and result2 then
							return result2
						end

						local leaderstats = LocalPlayer:FindFirstChild("leaderstats")
						local C = leaderstats and (leaderstats:FindFirstChild("C$") or leaderstats:FindFirstChild("E$"))
						local Value = C and C.Value or 0

						return Value
					end

					if v724() < 500000 then
						warn("[ShielD] Not enough cash to purchase Aurora Totem (needs 500k)!")
						v721:SetValue(false)

						return
					end

					local CFrame_ = HumanoidRootPart.CFrame

					while _G.Config.AutoBuyAurora do
						if v724() < 500000 then
							break
						end

						for _, v in ipairs(t35) do
							if not _G.Config.AutoBuyAurora or v724() < 500000 then
								break
							end

							HumanoidRootPart.CFrame = CFrame.new(v)
							task.wait(1)

							local v739
							local interactables = workspace:WaitForChild("world"):WaitForChild("interactables")

							for _, child in ipairs(interactables:GetChildren()) do
								if child.Name == "Aurora Totem" then
									if (child:GetPivot().Position - HumanoidRootPart.Position).Magnitude < 100 then
										v739 = child

										break
									end
								end
							end

							if v739 then
								v724()
								pcall(function()
									ReplicatedStorage:WaitForChild("packages"):WaitForChild("Net"):WaitForChild("RF/AuroraTotem/Purchase"):InvokeServer(v739)
								end)
								task.wait(1)
							end
						end

						if CFrame_ then
							HumanoidRootPart.CFrame = CFrame_
						end

						if _G.Config.AutoBuyAurora then
							task.wait(10)
						end
					end
				end)
			end
		end
	})
end

return v17
