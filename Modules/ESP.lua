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

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local u6 = false
local u7 = false
local u8 = false
local u9 = false
local u10 = false
local u11 = false
local t1 = {
	Players = {},
	Hunts = {},
	Zones = {},
	ZonesAll = {},
	NPCs = {},
	Roaming = {}
}

local function v13(p1)
	if not p1 or not p1.Parent then
		return nil
	end

	local ok, result = pcall(function()
		if p1:IsA("BasePart") then
			return p1.Position
		end

		if p1:IsA("Model") then
			return p1:GetPivot().Position
		end

		return nil
	end)
	local v16 = ok and result or nil

	return v16
end
local function v17(p2)
	if not t1[p2] then
		return
	end

	for k, v in pairs(t1[p2]) do
		pcall(function()
			if v.bill and v.bill.Parent then
				v.bill:Destroy()
			end

			if v.highlight and v.highlight.Parent then
				v.highlight:Destroy()
			end
		end)

		if k and k.Parent then
			pcall(function()
				for _, child in ipairs(k:GetChildren()) do
					if child.Name == "BF_ESP" or child.Name == "BF_Highlight" then
						child:Destroy()
					end
				end
			end)
		end
	end

	t1[p2] = {}
end
local function v22()
	local v23, v24, v25 = pairs(t1)
	local v26 = geniter(v23, v24, v25)
	local v27 = table.pack(v26())

	if v27[1] then
		local v28 = v27[2]

		while true do
			v17(v28)

			local v29 = table.pack(v26())

			if not v29[1] then
				break
			end

			v28 = v29[2]
		end
	end

	pcall(function()
		for _, descendant in ipairs(workspace:GetDescendants()) do
			if descendant.Name == "BF_ESP" or descendant.Name == "BF_Highlight" then
				pcall(function()
					descendant:Destroy()
				end)
			end
		end
	end)
	pcall(function()
		local CoreGui = game:GetService("CoreGui")

		for _, child in ipairs(CoreGui:GetChildren()) do
			if child.Name == "BF_ESP" then
				pcall(function()
					child:Destroy()
				end)
			end
		end
	end)
end
local function v35(p3, p4, p5, p6, p7, p8)
	if p3 then
		if p3.Parent then
			pcall(function()
				local v36, v37, v38 = ipairs(p3:GetChildren())
				local v39 = geniter(v36, v37, v38)
				local v40

				repeat
					local v41 = table.pack(v39())

					if not v41[1] then
						return
					end

					v40 = v41[3]
				until v40.Name == "BF_ESP" or v40.Name == "BF_Highlight"

				local exitTo

				repeat
					v40:Destroy()
					exitTo = nil

					while true do
						local v43 = table.pack(v39())

						if not v43[1] then
							break
						end

						v40 = v43[3]

						if v40.Name == "BF_ESP" or v40.Name == "BF_Highlight" then
							exitTo = 1

							break
						end
					end
				until exitTo ~= 1
			end)

			local ok, result = pcall(function()
				local BillboardGui = Instance.new("BillboardGui")

				BillboardGui.Name = "BF_ESP"
				BillboardGui.AlwaysOnTop = true
				BillboardGui.Size = UDim2.new(0, 180, 0, 30)
				BillboardGui.Adornee = p3
				BillboardGui.StudsOffset = p8 or Vector3.new(0, 2.5, 0)
				BillboardGui.MaxDistance = p7 or 3500
				BillboardGui.ResetOnSpawn = false

				local TextLabel = Instance.new("TextLabel")

				TextLabel.Name = "TextLabel"
				TextLabel.Size = UDim2.new(1, 0, 1, 0)
				TextLabel.BackgroundTransparency = 1
				TextLabel.TextColor3 = p5 or Color3.fromRGB(255, 255, 255)
				TextLabel.TextStrokeTransparency = 0.1
				TextLabel.TextStrokeColor3 = Color3.new(0, 0, 0)
				TextLabel.Font = Enum.Font.GothamBold
				TextLabel.TextSize = 12
				TextLabel.Text = p4 or "ESP"
				TextLabel.Parent = BillboardGui
				BillboardGui.Parent = p3

				return BillboardGui
			end)

			if not ok or not result then
				return
			end

			local Highlight

			if p6 == "Players" or p6 == "Hunts" then
				pcall(function()
					local isModel = p3:IsA("Model") and p3 or p3.Parent and p3.Parent:IsA("Model") and p3.Parent.Parent ~= workspace and not p3.Parent:IsA("Folder") and p3.Parent

					if isModel then
						if not p3:FindFirstChild("BF_Highlight") then
							Highlight = Instance.new("Highlight")
							Highlight.Name = "BF_Highlight"
							Highlight.FillColor = p5 or Color3.fromRGB(255, 255, 255)
							Highlight.OutlineColor = p5 or Color3.fromRGB(255, 255, 255)
							Highlight.FillTransparency = 0.85
							Highlight.OutlineTransparency = 0.3
							Highlight.Adornee = isModel
							Highlight.Parent = p3
						end
					end
				end)
			end

			local TextLabel = result:FindFirstChildWhichIsA("TextLabel")

			if p6 and t1[p6] then
				t1[p6][p3] = {
					bill = result,
					highlight = Highlight,
					label = TextLabel
				}
			end

			return
		end
	end
end

local t2 = {
	Orca = true,
	["Orcas Pool"] = true,
	["Baby Bloop Fish"] = true,
	["Bloop Fish"] = true,
	Moby = true,
	["Whales Pool"] = true,
	Megalodon = true,
	Mossjaw = true,
	["Megalodon Ancient"] = true,
	["Megalodon Phantom"] = true,
	["Great White Shark"] = true,
	["Hammerhead Shark"] = true,
	["Whale Shark"] = true,
	["The Depths - Serpent"] = true,
	Isonade = true,
	["Forsaken Veil - Scylla"] = true,
	["Blarney McBreeze"] = true,
	["Sea Leviathan Pool"] = true,
	["Animal Pool"] = true,
	["Octophant Pool Without Elephant"] = true,
	["Kraken Pool"] = true,
	["Blue Moon - Second Sea"] = true,
	["Blue Moon - First Sea"] = true,
	LEGO = true,
	["LEGO - Studolodon"] = true,
	Mosslurker = true,
	Narwhal = true,
	["Megalodon Default"] = true,
	Kraken = true,
	["Meteor Shower"] = true,
	["Sunken Treasure"] = true,
	["Coral Geyser"] = true,
	Atlantis = true,
	["Cursed Storm"] = true,
	["Strange Whirlpool"] = true,
	["Grand Reef"] = true,
	["Forsaken Veil"] = true,
	["Sovereign Beam"] = true
}

pcall(v22)
task.spawn(function()
	local _
	local state = 1
	local v105, Character, Position, forIter, forState, forControl, v111, forIter2, forState2, forControl2, v115, v116, active, events, hunts, t3, forIter3, forState3, forControl3, v124, zones, fishing, t4, forIter4, forState4, forControl4, v131, forIter5, forState5, forControl5, v135, v136, v137, zones2, fishing2, t5, forIter6, forState6, forControl6, v144, forIter7, forState7, forControl7, v148, v149, isBasePart, v151, Position2, v153, world, forIter8, forState8, forControl8, v158, forIter9, forState9, forControl9, v162, v163, active2, roamingFish, forIter10, forState10, forControl10, v169, forIter11, forState11, forControl11, v173, v174, forIter12, forState12, forControl12, v178, Hitbox, attribute, Name, color3, v183, v184, HumanoidRootPart, v186, v187, isBasePart2, v189, Position3, v191, forIter13, forState13, forControl13, v195, isBasePart3, v197, Position4, v199, HumanoidRootPart2, v201, v202

	while true do
		if state <= 4 then
			if state == 1 then
				state = 2
			elseif state == 2 then
				v105 = u6

				if v105 then
					state = 4
				else
					state = 3
				end
			elseif state == 3 then
				v105 = u7
				state = 4
			elseif state == 4 then
				if v105 then
					state = 6
				else
					state = 5
				end
			end
		elseif state <= 8 then
			if state == 5 then
				v105 = u8
				state = 6
			elseif state == 6 then
				if v105 then
					state = 8
				else
					state = 7
				end
			elseif state == 7 then
				v105 = u9
				state = 8
			elseif state == 8 then
				if v105 then
					state = 10
				else
					state = 9
				end
			end
		elseif state <= 12 then
			if state == 9 then
				v105 = u10
				state = 10
			elseif state == 10 then
				if v105 then
					state = 12
				else
					state = 11
				end
			elseif state == 11 then
				v105 = u11
				state = 12
			elseif state == 12 then
				if v105 then
					state = 13
				else
					state = 202
				end
			end
		elseif state <= 16 then
			if state == 13 then
				task.wait(0.8)
				Character = LocalPlayer.Character

				if Character then
					state = 14
				else
					state = 15
				end
			elseif state == 14 then
				Character = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
				state = 15
			elseif state == 15 then
				Position = Character

				if Position then
					state = 16
				else
					state = 17
				end
			elseif state == 16 then
				Position = Character.Position
				state = 17
			end
		elseif state <= 20 then
			if state == 17 then
				if u6 then
					state = 18
				else
					state = 24
				end
			elseif state == 18 then
				state = 19
			elseif state == 19 then
				forIter, forState, forControl = pairs(Players:GetPlayers())

				if type(forIter) == 'table' then
					local forMeta = getmetatable(forIter)

					if type(forMeta) == 'table' and forMeta['__iter'] then
						forIter, forState, forControl = (forMeta['__iter'](forIter))
					else
						forIter, forState, forControl = next, forIter, nil
					end
				end

				state = 20
			elseif state == 20 then
				local v204

				v204, v111 = (forIter(forState, forControl))

				if v204 == nil then
					state = 21
				else
					forControl = v204
					state = 192
				end
			end
		elseif state <= 24 then
			if state == 21 then
				state = 22
			elseif state == 22 then
				forIter2, forState2, forControl2 = pairs(t1.Players)

				if type(forIter2) == 'table' then
					local forMeta2 = getmetatable(forIter2)

					if type(forMeta2) == 'table' and forMeta2['__iter'] then
						forIter2, forState2, forControl2 = (forMeta2['__iter'](forIter2))
					else
						forIter2, forState2, forControl2 = next, forIter2, nil
					end
				end

				state = 23
			elseif state == 23 then
				v115, v116 = (forIter2(forState2, forControl2))

				if v115 == nil then
					state = 24
				else
					forControl2 = v115
					state = 190
				end
			elseif state == 24 then
				if u11 then
					state = 25
				else
					state = 46
				end
			end
		elseif state <= 28 then
			if state == 25 then
				active = workspace:FindFirstChild("active")
				events = active

				if events then
					state = 26
				else
					state = 28
				end
			elseif state == 26 then
				events = active:FindFirstChild("events")

				if events then
					state = 28
				else
					state = 27
				end
			elseif state == 27 then
				events = active:FindFirstChild("hunts")
				state = 28
			elseif state == 28 then
				hunts = active

				if hunts then
					state = 29
				else
					state = 30
				end
			end
		elseif state <= 32 then
			if state == 29 then
				hunts = active:FindFirstChild("hunts")
				state = 30
			elseif state == 30 then
				t3 = {}

				if events then
					state = 31
				else
					state = 32
				end
			elseif state == 31 then
				table.insert(t3, events)
				state = 32
			elseif state == 32 then
				if hunts and hunts ~= events then
					state = 33
				else
					state = 34
				end
			end
		elseif state <= 36 then
			if state == 33 then
				table.insert(t3, hunts)
				state = 34
			elseif state == 34 then
				state = 35
			elseif state == 35 then
				forIter3, forState3, forControl3 = ipairs(t3)

				if type(forIter3) == 'table' then
					local forMeta3 = getmetatable(forIter3)

					if type(forMeta3) == 'table' and forMeta3['__iter'] then
						forIter3, forState3, forControl3 = (forMeta3['__iter'](forIter3))
					else
						forIter3, forState3, forControl3 = next, forIter3, nil
					end
				end

				state = 36
			elseif state == 36 then
				local v207

				v207, v124 = (forIter3(forState3, forControl3))

				if v207 == nil then
					state = 37
				else
					forControl3 = v207
					state = 170
				end
			end
		elseif state <= 40 then
			if state == 37 then
				zones = workspace:FindFirstChild("zones")
				fishing = zones

				if fishing then
					state = 38
				else
					state = 39
				end
			elseif state == 38 then
				fishing = zones:FindFirstChild("fishing")
				state = 39
			elseif state == 39 then
				if fishing then
					state = 40
				else
					state = 43
				end
			elseif state == 40 then
				t4 = {}
				state = 41
			end
		elseif state <= 44 then
			if state == 41 then
				forIter4, forState4, forControl4 = ipairs(fishing:GetChildren())

				if type(forIter4) == 'table' then
					local forMeta4 = getmetatable(forIter4)

					if type(forMeta4) == 'table' and forMeta4['__iter'] then
						forIter4, forState4, forControl4 = (forMeta4['__iter'](forIter4))
					else
						forIter4, forState4, forControl4 = next, forIter4, nil
					end
				end

				state = 42
			elseif state == 42 then
				local v209

				v209, v131 = (forIter4(forState4, forControl4))

				if v209 == nil then
					state = 43
				else
					forControl4 = v209
					state = 152
				end
			elseif state == 43 then
				state = 44
			elseif state == 44 then
				forIter5, forState5, forControl5 = pairs(t1.Hunts)

				if type(forIter5) == 'table' then
					local forMeta5 = getmetatable(forIter5)

					if type(forMeta5) == 'table' and forMeta5['__iter'] then
						forIter5, forState5, forControl5 = (forMeta5['__iter'](forIter5))
					else
						forIter5, forState5, forControl5 = next, forIter5, nil
					end
				end

				state = 45
			end
		elseif state <= 48 then
			if state == 45 then
				v135, v136 = (forIter5(forState5, forControl5))

				if v135 == nil then
					state = 46
				else
					forControl5 = v135
					state = 150
				end
			elseif state == 46 then
				if u7 or u8 then
					state = 47
				else
					state = 80
				end
			elseif state == 47 then
				v137 = u7

				if v137 then
					state = 48
				else
					state = 49
				end
			elseif state == 48 then
				v137 = "Zones"
				state = 49
			end
		elseif state <= 52 then
			if state == 49 then
				if v137 then
					state = 51
				else
					state = 50
				end
			elseif state == 50 then
				v137 = "ZonesAll"
				state = 51
			elseif state == 51 then
				zones2 = workspace:FindFirstChild("zones")
				fishing2 = zones2

				if fishing2 then
					state = 52
				else
					state = 53
				end
			elseif state == 52 then
				fishing2 = zones2:FindFirstChild("fishing")
				state = 53
			end
		elseif state <= 56 then
			if state == 53 then
				if fishing2 then
					state = 54
				else
					state = 57
				end
			elseif state == 54 then
				t5 = {}
				state = 55
			elseif state == 55 then
				forIter6, forState6, forControl6 = ipairs(fishing2:GetChildren())

				if type(forIter6) == 'table' then
					local forMeta6 = getmetatable(forIter6)

					if type(forMeta6) == 'table' and forMeta6['__iter'] then
						forIter6, forState6, forControl6 = (forMeta6['__iter'](forIter6))
					else
						forIter6, forState6, forControl6 = next, forIter6, nil
					end
				end

				state = 56
			elseif state == 56 then
				local v212

				v212, v144 = (forIter6(forState6, forControl6))

				if v212 == nil then
					state = 57
				else
					forControl6 = v212
					state = 62
				end
			end
		elseif state <= 60 then
			if state == 57 then
				state = 58
			elseif state == 58 then
				forIter7, forState7, forControl7 = pairs(t1[v137])

				if type(forIter7) == 'table' then
					local forMeta7 = getmetatable(forIter7)

					if type(forMeta7) == 'table' and forMeta7['__iter'] then
						forIter7, forState7, forControl7 = (forMeta7['__iter'](forIter7))
					else
						forIter7, forState7, forControl7 = next, forIter7, nil
					end
				end

				state = 59
			elseif state == 59 then
				v148, v149 = (forIter7(forState7, forControl7))

				if v148 == nil then
					state = 80
				else
					forControl7 = v148
					state = 60
				end
			elseif state == 60 then
				if v148 and v148.Parent then
					state = 59
				else
					state = 61
				end
			end
		elseif state <= 64 then
			if state == 61 then
				pcall(function()
					if v149.bill then
						v149.bill:Destroy()
					end
				end)
				t1[v137][v148] = nil
				state = 59
			elseif state == 62 then
				if not v144 or not v144.Parent or t5[v144.Name] then
					state = 56
				else
					state = 63
				end
			elseif state == 63 then
				t5[v144.Name] = true
				isBasePart = v144:IsA("BasePart")

				if isBasePart then
					state = 64
				else
					state = 65
				end
			elseif state == 64 then
				isBasePart = v144
				state = 65
			end
		elseif state <= 68 then
			if state == 65 then
				if isBasePart then
					state = 69
				else
					state = 66
				end
			elseif state == 66 then
				isBasePart = v144:IsA("Model")

				if isBasePart then
					state = 67
				else
					state = 69
				end
			elseif state == 67 then
				isBasePart = v144.PrimaryPart

				if isBasePart then
					state = 69
				else
					state = 68
				end
			elseif state == 68 then
				isBasePart = v144:FindFirstChildWhichIsA("BasePart")
				state = 69
			end
		elseif state <= 72 then
			if state == 69 then
				if isBasePart and isBasePart.Parent then
					state = 70
				else
					state = 56
				end
			elseif state == 70 then
				v151 = t1[v137][isBasePart]
				Position2 = v13(isBasePart)

				if Position2 then
					state = 72
				else
					state = 71
				end
			elseif state == 71 then
				Position2 = isBasePart.Position
				state = 72
			elseif state == 72 then
				v153 = Position

				if v153 then
					state = 73
				else
					state = 74
				end
			end
		elseif state <= 76 then
			if state == 73 then
				v153 = math.floor((Position - Position2).Magnitude)
				state = 74
			elseif state == 74 then
				if v153 then
					state = 76
				else
					state = 75
				end
			elseif state == 75 then
				v153 = 0
				state = 76
			elseif state == 76 then
				if v151 and v151.bill and v151.bill.Parent then
					state = 78
				else
					state = 77
				end
			end
		elseif state <= 80 then
			if state == 77 then
				v35(isBasePart, "🎣 " .. v144.Name .. " [" .. v153 .. "m]", Color3.fromRGB(80, 200, 255), v137, 3500)
				state = 56
			elseif state == 78 then
				if v151.label then
					state = 79
				else
					state = 56
				end
			elseif state == 79 then
				v151.label.Text = "🎣 " .. v144.Name .. " [" .. v153 .. "m]"
				state = 56
			elseif state == 80 then
				if u9 then
					state = 81
				else
					state = 90
				end
			end
		elseif state <= 84 then
			if state == 81 then
				world = workspace:FindFirstChild("world")

				if world then
					state = 82
				else
					state = 83
				end
			elseif state == 82 then
				world = workspace.world:FindFirstChild("npcs")
				state = 83
			elseif state == 83 then
				if world then
					state = 84
				else
					state = 87
				end
			elseif state == 84 then
				state = 85
			end
		elseif state <= 88 then
			if state == 85 then
				forIter8, forState8, forControl8 = ipairs(world:GetChildren())

				if type(forIter8) == 'table' then
					local forMeta8 = getmetatable(forIter8)

					if type(forMeta8) == 'table' and forMeta8['__iter'] then
						forIter8, forState8, forControl8 = (forMeta8['__iter'](forIter8))
					else
						forIter8, forState8, forControl8 = next, forIter8, nil
					end
				end

				state = 86
			elseif state == 86 then
				local v215

				v215, v158 = (forIter8(forState8, forControl8))

				if v215 == nil then
					state = 87
				else
					forControl8 = v215
					state = 137
				end
			elseif state == 87 then
				state = 88
			elseif state == 88 then
				forIter9, forState9, forControl9 = pairs(t1.NPCs)

				if type(forIter9) == 'table' then
					local forMeta9 = getmetatable(forIter9)

					if type(forMeta9) == 'table' and forMeta9['__iter'] then
						forIter9, forState9, forControl9 = (forMeta9['__iter'](forIter9))
					else
						forIter9, forState9, forControl9 = next, forIter9, nil
					end
				end

				state = 89
			end
		elseif state <= 92 then
			if state == 89 then
				v162, v163 = (forIter9(forState9, forControl9))

				if v162 == nil then
					state = 90
				else
					forControl9 = v162
					state = 135
				end
			elseif state == 90 then
				if u10 then
					state = 91
				else
					state = 2
				end
			elseif state == 91 then
				active2 = workspace:FindFirstChild("active")
				roamingFish = active2

				if roamingFish then
					state = 92
				else
					state = 93
				end
			elseif state == 92 then
				roamingFish = active2:FindFirstChild("roamingFish")
				state = 93
			end
		elseif state <= 96 then
			if state == 93 then
				if roamingFish then
					state = 94
				else
					state = 97
				end
			elseif state == 94 then
				state = 95
			elseif state == 95 then
				forIter10, forState10, forControl10 = ipairs(roamingFish:GetChildren())

				if type(forIter10) == 'table' then
					local forMeta10 = getmetatable(forIter10)

					if type(forMeta10) == 'table' and forMeta10['__iter'] then
						forIter10, forState10, forControl10 = (forMeta10['__iter'](forIter10))
					else
						forIter10, forState10, forControl10 = next, forIter10, nil
					end
				end

				state = 96
			elseif state == 96 then
				local v218

				v218, v169 = (forIter10(forState10, forControl10))

				if v218 == nil then
					state = 97
				else
					forControl10 = v218
					state = 102
				end
			end
		elseif state <= 100 then
			if state == 97 then
				state = 98
			elseif state == 98 then
				forIter11, forState11, forControl11 = pairs(t1.Roaming)

				if type(forIter11) == 'table' then
					local forMeta11 = getmetatable(forIter11)

					if type(forMeta11) == 'table' and forMeta11['__iter'] then
						forIter11, forState11, forControl11 = (forMeta11['__iter'](forIter11))
					else
						forIter11, forState11, forControl11 = next, forIter11, nil
					end
				end

				state = 99
			elseif state == 99 then
				v173, v174 = (forIter11(forState11, forControl11))

				if v173 == nil then
					state = 2
				else
					forControl11 = v173
					state = 100
				end
			elseif state == 100 then
				if v173 and v173.Parent then
					state = 99
				else
					state = 101
				end
			end
		elseif state <= 104 then
			if state == 101 then
				pcall(function()
					if v174.bill then
						v174.bill:Destroy()
					end
				end)
				t1.Roaming[v173] = nil
				state = 99
			elseif state == 102 then
				if v169:IsA("Model") or v169:IsA("Folder") then
					state = 103
				else
					state = 96
				end
			elseif state == 103 then
				state = 104
			elseif state == 104 then
				forIter12, forState12, forControl12 = ipairs(v169:GetChildren())

				if type(forIter12) == 'table' then
					local forMeta12 = getmetatable(forIter12)

					if type(forMeta12) == 'table' and forMeta12['__iter'] then
						forIter12, forState12, forControl12 = (forMeta12['__iter'](forIter12))
					else
						forIter12, forState12, forControl12 = next, forIter12, nil
					end
				end

				state = 105
			end
		elseif state <= 108 then
			if state == 105 then
				local v221

				v221, v178 = (forIter12(forState12, forControl12))

				if v221 == nil then
					state = 96
				else
					forControl12 = v221
					state = 106
				end
			elseif state == 106 then
				if v178:IsA("Model") then
					state = 107
				else
					state = 105
				end
			elseif state == 107 then
				Hitbox = v178:FindFirstChild("Hitbox")

				if Hitbox then
					state = 109
				else
					state = 108
				end
			elseif state == 108 then
				Hitbox = v178.PrimaryPart
				state = 109
			end
		elseif state <= 112 then
			if state == 109 then
				if Hitbox and Hitbox.Parent then
					state = 110
				else
					state = 105
				end
			elseif state == 110 then
				attribute = v178:GetAttribute("FishName")

				if attribute then
					state = 115
				else
					state = 111
				end
			elseif state == 111 then
				attribute = v178.Name:find("_")

				if attribute then
					state = 112
				else
					state = 113
				end
			elseif state == 112 then
				attribute = v178.Name:match("^([^_]+)")
				state = 113
			end
		elseif state <= 116 then
			if state == 113 then
				if attribute then
					state = 115
				else
					state = 114
				end
			elseif state == 114 then
				attribute = v178.Name
				state = 115
			elseif state == 115 then
				Name = v169.Name
				color3 = Color3.fromRGB(255, 255, 255)

				if Name == "Common" then
					state = 126
				else
					state = 116
				end
			elseif state == 116 then
				if Name == "Uncommon" then
					state = 125
				else
					state = 117
				end
			end
		elseif state <= 120 then
			if state == 117 then
				if Name == "Rare" then
					state = 124
				else
					state = 118
				end
			elseif state == 118 then
				if Name == "Legendary" then
					state = 123
				else
					state = 119
				end
			elseif state == 119 then
				if Name == "Exotic" then
					state = 122
				else
					state = 120
				end
			elseif state == 120 then
				if Name == "Mythical" then
					state = 121
				else
					state = 127
				end
			end
		elseif state <= 124 then
			if state == 121 then
				color3 = Color3.fromRGB(255, 0, 100)
				state = 127
			elseif state == 122 then
				color3 = Color3.fromRGB(255, 50, 255)
				state = 127
			elseif state == 123 then
				color3 = Color3.fromRGB(255, 200, 50)
				state = 127
			elseif state == 124 then
				color3 = Color3.fromRGB(50, 150, 255)
				state = 127
			end
		elseif state <= 128 then
			if state == 125 then
				color3 = Color3.fromRGB(100, 255, 100)
				state = 127
			elseif state == 126 then
				color3 = Color3.fromRGB(200, 200, 200)
				state = 127
			elseif state == 127 then
				v183 = t1.Roaming[Hitbox]
				v184 = Position

				if v184 then
					state = 128
				else
					state = 129
				end
			elseif state == 128 then
				v184 = math.floor((Position - Hitbox.Position).Magnitude)
				state = 129
			end
		elseif state <= 132 then
			if state == 129 then
				if v184 then
					state = 131
				else
					state = 130
				end
			elseif state == 130 then
				v184 = 0
				state = 131
			elseif state == 131 then
				if v183 and v183.bill and v183.bill.Parent then
					state = 133
				else
					state = 132
				end
			elseif state == 132 then
				v35(Hitbox, "🐟 " .. attribute .. " [" .. v184 .. "m]", color3, "Roaming", 2500, Vector3.new(0, 2, 0))
				state = 105
			end
		elseif state <= 136 then
			if state == 133 then
				if v183.label then
					state = 134
				else
					state = 105
				end
			elseif state == 134 then
				v183.label.Text = "🐟 " .. attribute .. " [" .. v184 .. "m]"
				state = 105
			elseif state == 135 then
				if v162 and v162.Parent then
					state = 89
				else
					state = 136
				end
			elseif state == 136 then
				pcall(function()
					if v163.bill then
						v163.bill:Destroy()
					end
				end)
				t1.NPCs[v162] = nil
				state = 89
			end
		elseif state <= 140 then
			if state == 137 then
				HumanoidRootPart = v158:FindFirstChild("HumanoidRootPart")

				if HumanoidRootPart then
					state = 139
				else
					state = 138
				end
			elseif state == 138 then
				HumanoidRootPart = v158:FindFirstChild("Head")
				state = 139
			elseif state == 139 then
				if HumanoidRootPart then
					state = 141
				else
					state = 140
				end
			elseif state == 140 then
				HumanoidRootPart = v158.PrimaryPart
				state = 141
			end
		elseif state <= 144 then
			if state == 141 then
				if HumanoidRootPart and HumanoidRootPart.Parent then
					state = 142
				else
					state = 86
				end
			elseif state == 142 then
				v186 = t1.NPCs[HumanoidRootPart]
				v187 = Position

				if v187 then
					state = 143
				else
					state = 144
				end
			elseif state == 143 then
				v187 = math.floor((Position - HumanoidRootPart.Position).Magnitude)
				state = 144
			elseif state == 144 then
				if v187 then
					state = 146
				else
					state = 145
				end
			end
		elseif state <= 148 then
			if state == 145 then
				v187 = 0
				state = 146
			elseif state == 146 then
				if v186 and v186.bill and v186.bill.Parent then
					state = 148
				else
					state = 147
				end
			elseif state == 147 then
				v35(HumanoidRootPart, "💬 " .. v158.Name .. " [" .. v187 .. "m]", Color3.fromRGB(100, 255, 100), "NPCs", 3000)
				state = 86
			elseif state == 148 then
				if v186.label then
					state = 149
				else
					state = 86
				end
			end
		elseif state <= 152 then
			if state == 149 then
				v186.label.Text = "💬 " .. v158.Name .. " [" .. v187 .. "m]"
				state = 86
			elseif state == 150 then
				if v135 and v135.Parent then
					state = 45
				else
					state = 151
				end
			elseif state == 151 then
				pcall(function()
					if v136.bill then
						v136.bill:Destroy()
					end

					if v136.highlight then
						v136.highlight:Destroy()
					end
				end)
				t1.Hunts[v135] = nil
				state = 45
			elseif state == 152 then
				if t2[v131.Name] and not t4[v131.Name] then
					state = 153
				else
					state = 42
				end
			end
		elseif state <= 156 then
			if state == 153 then
				t4[v131.Name] = true
				isBasePart2 = v131:IsA("BasePart")

				if isBasePart2 then
					state = 154
				else
					state = 155
				end
			elseif state == 154 then
				isBasePart2 = v131
				state = 155
			elseif state == 155 then
				if isBasePart2 then
					state = 159
				else
					state = 156
				end
			elseif state == 156 then
				isBasePart2 = v131:IsA("Model")

				if isBasePart2 then
					state = 157
				else
					state = 159
				end
			end
		elseif state <= 160 then
			if state == 157 then
				isBasePart2 = v131.PrimaryPart

				if isBasePart2 then
					state = 159
				else
					state = 158
				end
			elseif state == 158 then
				isBasePart2 = v131:FindFirstChildWhichIsA("BasePart")
				state = 159
			elseif state == 159 then
				if isBasePart2 and isBasePart2.Parent then
					state = 160
				else
					state = 42
				end
			elseif state == 160 then
				v189 = t1.Hunts[isBasePart2]
				Position3 = v13(isBasePart2)

				if Position3 then
					state = 162
				else
					state = 161
				end
			end
		elseif state <= 164 then
			if state == 161 then
				Position3 = isBasePart2.Position
				state = 162
			elseif state == 162 then
				v191 = Position

				if v191 then
					state = 163
				else
					state = 164
				end
			elseif state == 163 then
				v191 = math.floor((Position - Position3).Magnitude)
				state = 164
			elseif state == 164 then
				if v191 then
					state = 166
				else
					state = 165
				end
			end
		elseif state <= 168 then
			if state == 165 then
				v191 = 0
				state = 166
			elseif state == 166 then
				if v189 and v189.bill and v189.bill.Parent then
					state = 168
				else
					state = 167
				end
			elseif state == 167 then
				v35(isBasePart2, "🌊 " .. v131.Name .. " [" .. v191 .. "m]", Color3.fromRGB(0, 230, 255), "Hunts", 15000)
				state = 42
			elseif state == 168 then
				if v189.label then
					state = 169
				else
					state = 42
				end
			end
		elseif state <= 172 then
			if state == 169 then
				v189.label.Text = "🌊 " .. v131.Name .. " [" .. v191 .. "m]"
				state = 42
			elseif state == 170 then
				state = 171
			elseif state == 171 then
				forIter13, forState13, forControl13 = ipairs(v124:GetChildren())

				if type(forIter13) == 'table' then
					local forMeta13 = getmetatable(forIter13)

					if type(forMeta13) == 'table' and forMeta13['__iter'] then
						forIter13, forState13, forControl13 = (forMeta13['__iter'](forIter13))
					else
						forIter13, forState13, forControl13 = next, forIter13, nil
					end
				end

				state = 172
			elseif state == 172 then
				local v223

				v223, v195 = (forIter13(forState13, forControl13))

				if v223 == nil then
					state = 36
				else
					forControl13 = v223
					state = 173
				end
			end
		elseif state <= 176 then
			if state == 173 then
				isBasePart3 = v195:IsA("BasePart")

				if isBasePart3 then
					state = 174
				else
					state = 175
				end
			elseif state == 174 then
				isBasePart3 = v195
				state = 175
			elseif state == 175 then
				if isBasePart3 then
					state = 179
				else
					state = 176
				end
			elseif state == 176 then
				isBasePart3 = v195:IsA("Model")

				if isBasePart3 then
					state = 177
				else
					state = 179
				end
			end
		elseif state <= 180 then
			if state == 177 then
				isBasePart3 = v195.PrimaryPart

				if isBasePart3 then
					state = 179
				else
					state = 178
				end
			elseif state == 178 then
				isBasePart3 = v195:FindFirstChildWhichIsA("BasePart")
				state = 179
			elseif state == 179 then
				if isBasePart3 and isBasePart3.Parent then
					state = 180
				else
					state = 172
				end
			elseif state == 180 then
				v197 = t1.Hunts[isBasePart3]
				Position4 = v13(isBasePart3)

				if Position4 then
					state = 182
				else
					state = 181
				end
			end
		elseif state <= 184 then
			if state == 181 then
				Position4 = isBasePart3.Position
				state = 182
			elseif state == 182 then
				v199 = Position

				if v199 then
					state = 183
				else
					state = 184
				end
			elseif state == 183 then
				v199 = math.floor((Position - Position4).Magnitude)
				state = 184
			elseif state == 184 then
				if v199 then
					state = 186
				else
					state = 185
				end
			end
		elseif state <= 188 then
			if state == 185 then
				v199 = 0
				state = 186
			elseif state == 186 then
				if v197 and v197.bill and v197.bill.Parent then
					state = 188
				else
					state = 187
				end
			elseif state == 187 then
				v35(isBasePart3, "⚔️ " .. v195.Name .. " [" .. v199 .. "m]", Color3.fromRGB(255, 170, 0), "Hunts", 20000)
				state = 172
			elseif state == 188 then
				if v197.label then
					state = 189
				else
					state = 172
				end
			end
		elseif state <= 192 then
			if state == 189 then
				v197.label.Text = "⚔️ " .. v195.Name .. " [" .. v199 .. "m]"
				state = 172
			elseif state == 190 then
				if v115 and v115.Parent and v115.Parent.Parent then
					state = 23
				else
					state = 191
				end
			elseif state == 191 then
				pcall(function()
					if v116.bill then
						v116.bill:Destroy()
					end

					if v116.highlight then
						v116.highlight:Destroy()
					end
				end)
				t1.Players[v115] = nil
				state = 23
			elseif state == 192 then
				if v111 == LocalPlayer or not v111.Character then
					state = 20
				else
					state = 193
				end
			end
		elseif state <= 196 then
			if state == 193 then
				HumanoidRootPart2 = v111.Character:FindFirstChild("HumanoidRootPart")

				if HumanoidRootPart2 and HumanoidRootPart2.Parent then
					state = 194
				else
					state = 20
				end
			elseif state == 194 then
				v201 = t1.Players[HumanoidRootPart2]
				v202 = Position

				if v202 then
					state = 195
				else
					state = 196
				end
			elseif state == 195 then
				v202 = math.floor((Position - HumanoidRootPart2.Position).Magnitude)
				state = 196
			elseif state == 196 then
				if v202 then
					state = 198
				else
					state = 197
				end
			end
		elseif state <= 200 then
			if state == 197 then
				v202 = 0
				state = 198
			elseif state == 198 then
				if v201 and v201.bill and v201.bill.Parent then
					state = 200
				else
					state = 199
				end
			elseif state == 199 then
				v35(HumanoidRootPart2, "👤 " .. v111.Name .. " [" .. v202 .. "m]", Color3.fromRGB(255, 80, 80), "Players", 5000)
				state = 20
			elseif state == 200 then
				if v201.label then
					state = 201
				else
					state = 20
				end
			end
		elseif state == 201 then
			v201.label.Text = "👤 " .. v111.Name .. " [" .. v202 .. "m]"
			state = 20
		elseif state == 202 then
			task.wait(1.5)
			state = 2
		end
	end
end)

local function v224(p9)
	u6 = p9

	if not p9 then
		v17("Players")
	end
end

local t6 = {
	SetEspPlayers = v224,
	SetEspZone = function(p10)
		u7 = p10

		if not p10 then
			v17("Zones")
		end
	end,
	SetEspZoneAll = function(p11)
		u8 = p11

		if not p11 then
			v17("ZonesAll")
		end
	end,
	SetEspNpc = function(p12)
		u9 = p12

		if not p12 then
			v17("NPCs")
		end
	end,
	SetEspRoaming = function(p13)
		u10 = p13

		if not p13 then
			v17("Roaming")
		end
	end,
	SetEspHunts = function(p14)
		u11 = p14

		if not p14 then
			v17("Hunts")
		end
	end,
	PurgeAll = v22,
	ClearAll = v22,
	AddEsp = v35,
	RemoveEsp = function(p15)
		for _, v in pairs(t1) do
			if v[p15] then
				pcall(function()
					if v[p15].bill then
						v[p15].bill:Destroy()
					end

					if v[p15].highlight then
						v[p15].highlight:Destroy()
					end
				end)
				v[p15] = nil
			end
		end

		if p15 and p15.Parent then
			pcall(function()
				for _, child in ipairs(p15:GetChildren()) do
					if child.Name == "BF_ESP" or child.Name == "BF_Highlight" then
						child:Destroy()
					end
				end
			end)
		end
	end
}

setmetatable(t6, {
	__call = function(p16, p17, p18)
		if p17 == "Players" then
			p16.SetEspPlayers(p18)
		elseif p17 == "Zone" or p17 == "Zones" then
			p16.SetEspZone(p18)
		elseif p17 == "ZoneAll" or p17 == "ZonesAll" then
			p16.SetEspZoneAll(p18)
		elseif p17 == "NPC" or p17 == "NPCs" then
			p16.SetEspNpc(p18)
		elseif p17 == "Roaming" or p17 == "RoamingFish" then
			p16.SetEspRoaming(p18)
		elseif p17 == "Hunts" or p17 == "Events" then
			p16.SetEspHunts(p18)
		elseif p17 == "Clear" or p17 == "Purge" then
			p16.PurgeAll()
		end
	end
})

return t6
