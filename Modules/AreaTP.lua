local getgenv = getgenv or function() return _G end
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

game:GetService("ReplicatedStorage")

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local HttpService = game:GetService("HttpService")

local function v7(p1)
	return _G.getMod and _G.getMod(p1) or nil
end
local function v17(p2, p3, p4, p5)
	local t1 = {}

	for k, v in pairs({
		["Angler (Moosewood)"] = CFrame.new(481, 151, 299),
		["Angler (Roslit)"] = CFrame.new(-1512, 140, 688),
		["Angler (Sunstone)"] = CFrame.new(-885, 135, -1115),
		["Angler (Terrapin)"] = CFrame.new(-153, 144, 1954),
		["Angler (Depths)"] = CFrame.new(980, -700, 1230),
		["Angler (Ancient)"] = CFrame.new(5737, 177, -57),
		["Angler (Forsaken)"] = CFrame.new(-2702, 169, 1798),
		["Angler (Crimson)"] = CFrame.new(-1069, -361, -4811),
		["Angler (Luminescent)"] = CFrame.new(-1050, -337, -4078),
		["Angler (Jungle)"] = CFrame.new(-2726, 226, -2186),
		Merlin = CFrame.new(-929, 224, -996),
		Pierre = CFrame.new(387, 133, 258),
		Halt = CFrame.new(-1319, 133, 412),
		["Appraiser (Roslit)"] = CFrame.new(-1644, 137, 727),
		["Appraiser (Moosewood)"] = CFrame.new(446, 150, 230),
		["Appraiser (Terrapin)"] = CFrame.new(-109, 157, 1956)
	}) do
		t1[k] = v
	end

	local function v21()
		local world = workspace:FindFirstChild("world")
		local npcs = world and world:FindFirstChild("npcs")

		if npcs then
			for _, child in pairs(npcs:GetChildren()) do
				if child:IsA("Model") then
					local HumanoidRootPart = child:FindFirstChild("HumanoidRootPart") or child:FindFirstChild("Head") or child.PrimaryPart

					if HumanoidRootPart then
						t1[child.Name] = HumanoidRootPart.CFrame
					end
				end
			end
		end
	end

	local t2 = {}

	local function v28()
		v21()
		t2 = {}

		for k in pairs(t1) do
			table.insert(t2, k)
		end

		table.sort(t2)
	end

	v28()

	local u30
	local v31 = p4:AddDropdown({
		Title = "Select NPC",
		Options = t2,
		Default = "None",
		Callback = function(p6)
			u30 = p6
		end
	})

	p4:AddButton({
		Title = "Teleport",
		Callback = function()
			if not u30 then
				return
			end

			local CFrame_ = t1[u30]
			local npcs = workspace:FindFirstChild("world") and workspace.world:FindFirstChild("npcs")
			local v34 = npcs and npcs:FindFirstChild(u30)

			if v34 then
				local HumanoidRootPart = v34:FindFirstChild("HumanoidRootPart") or v34:FindFirstChild("Head") or v34.PrimaryPart

				if HumanoidRootPart then
					CFrame_ = HumanoidRootPart.CFrame
				end
			end

			if CFrame_ and LocalPlayer.Character then
				if LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
					LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame_ + Vector3.new(0, 3, 0)
				else
					print("NPC location unknown or character not ready.")
				end
			else
				print("NPC location unknown or character not ready.")

				return
			end
		end
	})
	p4:AddButton({
		Title = "Refresh NPC List",
		Callback = function()
			v28()
			pcall(function()
				if v31.SetValues then
					v31:SetValues(t2)
				elseif v31.SetOptions then
					v31:SetOptions(t2)
				elseif v31.Refresh then
					v31:Refresh(t2)
				end
			end)
		end
	})

	local CFrame_
	local t3 = {}
	local t4 = {
		abaia = CFrame.new(3407.02, 1570.99, 954.06),
		["Abaia's chamber"] = CFrame.new(3369.32, 1560.19, 929.4),
		["above the clouds"] = CFrame.new(1501.94, 2594.98, -1755.2),
		["above the clouds roaming"] = CFrame.new(1492.58, 2600.98, -1725.95),
		abovetheclouds = CFrame.new(1488.96, 2605.99, -1720.06),
		["Abyssal zenith"] = CFrame.new(-97, -646.01, 962.99),
		["Abyssal Zenith-Astral Cavern"] = CFrame.new(-13810, -11541, 106.92),
		abyssalzenith = CFrame.new(-13548.1, -11040, 123),
		abyssalzenithastral = CFrame.new(-13806.1, -11544, 140),
		Aether = CFrame.new(-97, -646.01, 962.99),
		altar = CFrame.new(1296.06, -802.01, -299.01),
		ancient = CFrame.new(6055.77, 198.77, 277.83),
		["Ancient Archive"] = CFrame.new(-3163.59, -753.32, 1860.06),
		["Ancient Archives"] = CFrame.new(5740, 135, 420),
		["Ancient Isle"] = CFrame.new(5850, 135, 320),
		["Ancient isle"] = CFrame.new(5965.37, 258.97, 223.25),
		["Ancient isle Pond"] = CFrame.new(6013.55, 225.6, 328.48),
		["Ancient isle Waterfall"] = CFrame.new(5938.43, 266.03, 515.68),
		ancientarchives = CFrame.new(-3156, -744.01, 2193.02),
		["Anglerfish Abyss"] = CFrame.new(-10673.1, -9314.01, 260.99),
		apollo = CFrame.new(-8828.01, -2898.01, 659.93),
		["Apollo's Song of Light"] = CFrame.new(-8846.62, -2876.13, 612.63),
		arch = CFrame.new(997.98, 133.94, -1237.84),
		["Ashbrook Town"] = CFrame.new(-5160, 137.99, -1452.02),
		["Astral Observatory - Abyssal Zenith"] = CFrame.new(-13812.8, -11537.2, 116.06),
		["Astral Observatory - Boreal Pines"] = CFrame.new(21879.2, -116.19, 4275.96),
		["Astral Observatory - Everturn Forest"] = CFrame.new(2532.35, -94.21, -2486.47),
		["Astral Observatory - Northern Expedition"] = CFrame.new(-1865.75, -228.91, 3944.43),
		["Astral Observatory - Snowcap Island"] = CFrame.new(2658.75, -377.11, 2465.93),
		["Atlantean Storm"] = CFrame.new(-3665.97, 163.61, 739.04),
		Atlantis = CFrame.new(-4319.76, -603.71, 1716.2),
		["Atlantis Ocean"] = CFrame.new(-4373.66, -573.79, 1855.99),
		["Azure Lagoon"] = CFrame.new(1310, 80, 2113),
		bellona = CFrame.new(997.98, 133.94, -1237.84),
		["Bellona's Frenzy of War"] = CFrame.new(-8822.93, -2333.1, 927.94),
		["Birch Cay"] = CFrame.new(1740, 145.24, -2419),
		["Blue Moon"] = CFrame.new(2723.81, 160.92, 2530.07),
		boreal = CFrame.new(21822, 164.99, 4301),
		["Boreal Hollow"] = CFrame.new(849.78, -2580.61, 1602.86),
		["Boreal Pines"] = CFrame.new(21634.3, 161.87, 4130.44),
		["Boreal Pines - Cave"] = CFrame.new(21720, 162.87, 3979.72),
		["Boreal Pines - Ice Fishing"] = CFrame.new(21894.5, 162.87, 4236.98),
		["Boreal Pines - Peak"] = CFrame.new(21370.7, 280.06, 3827.5),
		["Boreal Pines-Astral Cavern"] = CFrame.new(21871.1, -124.06, 4284.05),
		borealastral = CFrame.new(21884.1, -139.01, 4215.96),
		["Brine Pool"] = CFrame.new(-1788.16, -114.06, -3385.05),
		["Brine Pool Water"] = CFrame.new(-1788.51, -119.55, -3417.49),
		["Calm Zone"] = CFrame.new(-4345.04, -11153, 3750.44),
		["Carrot Garden"] = CFrame.new(3709.98, -1124.78, -1077.4),
		["carrot garden"] = CFrame.new(3718.65, -1128.05, -1099.93),
		["Castaway Cliffs"] = CFrame.new(690, 135, -1693),
		["Castway Cliffs"] = CFrame.new(600.61, 191.04, -1859.15),
		["Challanger's Deep"] = CFrame.new(775.03, -3331.04, -1641.02),
		["Challenger's Deep"] = CFrame.new(732.13, -3363.06, -1628.91),
		["Collapsed Ruins"] = CFrame.new(3141.63, -1068.53, 1644.13),
		["Coral Bastion"] = CFrame.new(2512.75, -1076.03, 839),
		["Crimson Cavern"] = CFrame.new(-998.65, -335.17, -4886.02),
		["Crowned Ruins"] = CFrame.new(3125.87, -1107.03, 2153.71),
		["Cryogenic Canal"] = CFrame.new(20068.4, 539.72, 5421.1),
		["Cryogenic Canal-Astral Cavern"] = CFrame.new(-1850.07, -250.06, 3985.14),
		["Crystal Cove"] = CFrame.new(1375.44, -576.03, 2337.07),
		["Crystal Fissure"] = CFrame.new(21728, 142.92, 4002.83),
		["Cultist Lair"] = CFrame.new(4320.59, -1981.93, -4676.62),
		["Cultist Lair - Entrance"] = CFrame.new(49.99, -277, 1891.99),
		["Cults Curse"] = CFrame.new(655, 2130, 16984),
		["Cursed Isle"] = CFrame.new(1860, 135, 1210),
		["Deep Ocean"] = CFrame.new(7665.12, 161.7, 552.53),
		["Desolate Deep"] = CFrame.new(-1575.01, -200.17, -2904.31),
		["Desolate Pocket"] = CFrame.new(-1650, -215, -2850),
		["Desolete Deep Buoy"] = CFrame.new(-789.87, 64.77, -3102.24),
		["Detonator's Rest"] = CFrame.new(-1404.19, -839.08, -3482.95),
		["Dryland sand"] = CFrame.new(-6255.95, 215.15, -1376.75),
		Drylands = CFrame.new(-6305.26, 584.77, -1201.91),
		DuneHaven = CFrame.new(-6544.15, 233.97, -1835.28),
		["Earmark Island"] = CFrame.new(1232.22, 208.77, 534.14),
		Emberreach = CFrame.new(2390, 83, -490),
		enchantarchive = CFrame.new(736.93, -750.01, -538.02),
		["Enchanted Crevice"] = CFrame.new(774.81, -735.05, -437.26),
		["Ethereal Abyys"] = CFrame.new(-3754.2, -536.75, 1832.01),
		["Ethereal Trial"] = CFrame.new(-3804.16, -660.22, 1830.06),
		everturn = CFrame.new(2397, 146.36, -2435),
		["Everturn Forest"] = CFrame.new(2499.76, 162.64, -2560.83),
		["everturn forest (night)"] = CFrame.new(2542.15, 138.39, -2563.26),
		["Everturn Forest-Astral Cavern"] = CFrame.new(2521.25, -113.19, -2476.05),
		["Executive Headquarter"] = CFrame.new(-38.44, -243.31, 206.45),
		["Forgotten Temple"] = CFrame.new(-5126.56, -1749.63, -9845.25),
		["Forsaken Shores"] = CFrame.new(-2419.74, 161.91, 1440.13),
		["Forsaken Shores ocean"] = CFrame.new(-3046.64, 161.66, 1451.26),
		["Forsaken Shores Pond"] = CFrame.new(-2700.93, 195.26, 1748.89),
		["Forsaken Veil"] = CFrame.new(-2383.57, -11193, 6865.13),
		forsakenveil = CFrame.new(-2356.05, -11185.2, 7098),
		["Frigid Cavern"] = CFrame.new(19890.5, 464.62, 5607.77),
		["Ghosts Tavern"] = CFrame.new(312.81, 801.56, -6890.95),
		["Gilded Arch"] = CFrame.new(450, 90, 2850),
		["Glacial Grotto"] = CFrame.new(20054.4, 909.54, 5639.11),
		["Gloomy Crevice"] = CFrame.new(-127.87, -2498.21, -11490.8),
		["Grand Reef"] = CFrame.new(-3576.44, 163.5, 541.85),
		["Haddock Rock"] = CFrame.new(-551.18, 154.48, -464.37),
		Hades = CFrame.new(-8963.74, -4216.27, 357.21),
		hades = CFrame.new(-8650, -4243.18, 433.99),
		["Hall of Whispers"] = CFrame.new(4372.35, -2203.13, -4678.92),
		["Harvesters Spike"] = CFrame.new(-1260, 134, 1570),
		Hawaii = CFrame.new(-1354.25, 135.14, -39953),
		Heaven = CFrame.new(1466.99, 9005, -1687.01),
		["Inner Tidefall Castle"] = CFrame.new(4536.99, -1087.01, 922.99),
		["Isle of New Beginnings"] = CFrame.new(-300, 83, -380),
		Isonade = CFrame.new(88.86, 231.95, -888.06),
		["Keepers Altar"] = CFrame.new(1330.08, -806.82, -122.73),
		["Kraken Lair"] = CFrame.new(-4292.13, -944.05, 2076.08),
		["Kraken Pool"] = CFrame.new(-4289.72, -971.06, 2077.97),
		Lava = CFrame.new(-1966.38, 201.96, 274.74),
		["Living Garden"] = CFrame.new(-2385.1, -289.98, -2907.18),
		["Lost Jungle"] = CFrame.new(-2869.57, 165.2, -2181.57),
		["Lower deep"] = CFrame.new(1592.8, -2796.73, -11735),
		["Luminescent Cavern"] = CFrame.new(-1018.35, -310.09, -4285.75),
		Lushgrove = CFrame.new(1133, 105, -560),
		["Mariana's Veil"] = CFrame.new(-5692.73, -7309.23, 590.01),
		["Merlin's Hut"] = CFrame.new(-931, 225.72, -992.22),
		["Mermaid Cove"] = CFrame.new(-3846.95, -1287.89, 499.85),
		Mineshaft = CFrame.new(-685.41, -833.97, -110.32),
		["Monty's Lab"] = CFrame.new(-10260.7, -494.02, 993.96),
		Moosewood = CFrame.new(482.25, 164.67, 385.08),
		["Moosewood Pond"] = CFrame.new(525.99, 181.37, 285.76),
		["Moosewood Village"] = CFrame.new(467, 150.93, 257),
		Mossjaw = CFrame.new(-4853.76, -1761.14, -10164.5),
		Mushgrove = CFrame.new(2670.82, 164.73, -716.37),
		["Mushgrove Alligator"] = CFrame.new(2688.05, 125.99, -694.04),
		["Mushgrove Swamp"] = CFrame.new(2450, 131, -730),
		NectarDen = CFrame.new(-2028.5, -271.98, -3290.16),
		["Netter's Haven"] = CFrame.new(-640, 85, 1030),
		northern = CFrame.new(19526, 132.67, 5292),
		["Northern Expedition"] = CFrame.new(20000, 133, 5300),
		["obsidian pocket"] = CFrame.new(128.62, -6516.19, 66.84),
		["Obsidian Trench"] = CFrame.new(-1681.06, -12328, -17.1),
		Ocean = CFrame.new(2092.97, 171.92, 962.88),
		["Oil Rig"] = CFrame.new(-2450, 135, -1450),
		oilrig = CFrame.new(-1902.04, 234.99, -487.01),
		["Olympian Fissure"] = CFrame.new(-8810.97, -4228.05, -361.6),
		olympianfissure = CFrame.new(-8819.01, -4239.01, -241.98),
		["oscar's locker"] = CFrame.new(193, -389.23, 3556),
		["Outer Deep"] = CFrame.new(1034, -2392.11, -12849),
		["Overgrowth Cave"] = CFrame.new(20307, 287.55, 5519.7),
		["overgrowth caves"] = CFrame.new(20307, 287.55, 5519.7),
		["Passage of Oath"] = CFrame.new(4250.24, -2451.14, -4678.43),
		["Personal Aquarium"] = CFrame.new(3699, 4252, 2999),
		["Pine Shoals"] = CFrame.new(1165, 80, 480),
		["Poseidon Pool"] = CFrame.new(-3984.79, -532.97, 935.67),
		["Poseidon's Storm"] = CFrame.new(-8820, -3165.18, 738.61),
		Roslit = CFrame.new(-1493.45, 160.93, 593.55),
		["Roslit Bay"] = CFrame.new(-1475, 133, 680),
		["Roslit Clam"] = CFrame.new(-1999.2, 161.72, 440.52),
		["Roslit Pond"] = CFrame.new(-1807.58, 177.31, 596.82),
		["Roslit Volcano"] = CFrame.new(-1984.22, 183.21, 278.15),
		RoslitBayVolcano = CFrame.new(-1969.48, 182.43, 275.43),
		["Scoria Reach"] = CFrame.new(-4781, 138, -1378),
		["Scoria Reach mining"] = CFrame.new(-4564.49, -678.42, -2074.49),
		["Scoria Reach Volcano"] = CFrame.new(-5472.91, 201.31, -1546.8),
		scoriamines = CFrame.new(-4721.51, -682.24, -2025.07),
		shady = CFrame.new(-3037, -1029.41, 6041),
		["Shady Bazaar"] = CFrame.new(990, -710, 1240),
		["shady Bazaar"] = CFrame.new(-2768, -1024.55, 6198),
		Skycrest = CFrame.new(3371.8, 1552.6, 964.5),
		Snowburrow = CFrame.new(2759.4, 122.07, 2612.16),
		snowburrow = CFrame.new(2759.4, 122.07, 2612.16),
		snowcap = CFrame.new(2648, 142.28, 2521),
		Snowcap = CFrame.new(2815.53, 164.78, 2808.99),
		["Snowcap Cave"] = CFrame.new(2710, 140, 2480),
		["snowcap cave"] = CFrame.new(2860, 141.28, 2612),
		["Snowcap Island"] = CFrame.new(2625, 135, 2370),
		["Snowcap ocean"] = CFrame.new(2216.19, 161.78, 2823.2),
		["Snowcap Pond"] = CFrame.new(2796.6, 311.05, 2593.23),
		["Statue of Sovereignty"] = CFrame.new(45, 133, -1010),
		["statue of sovereignty"] = CFrame.new(72, 141.92, -1029),
		["Sunken Depth"] = CFrame.new(-4958.22, -566.32, 1824.81),
		["Sunken Reliquary"] = CFrame.new(2945.73, -1080.02, -189.23),
		sunkendepth = CFrame.new(-4958.22, -566.32, 1824.81),
		Sunstone = CFrame.new(-794.91, 151.05, -1334.59),
		["Sunstone Island"] = CFrame.new(-935, 132, -1125),
		["Sunstone Sundial"] = CFrame.new(-1143.6, 134.49, -1071.23),
		terappin = CFrame.new(-144, 145.08, 1909),
		terappinisland = CFrame.new(-144, 145.08, 1909),
		Terrapin = CFrame.new(152.29, 169.96, 2004.01),
		["Terrapin Island"] = CFrame.new(-185, 134, 1940),
		["Terrapin ocean"] = CFrame.new(464.07, 165.78, 2209.58),
		["The Arch"] = CFrame.new(1000, 125, -1250),
		["The arch"] = CFrame.new(1073.62, 161.72, -1203.49),
		["the bunker"] = CFrame.new(1844.74, -327.78, -2386.04),
		["The Cursed Shores"] = CFrame.new(-235, 85, 1930),
		["The Deep"] = CFrame.new(523.56, -2210.04, -11901.5),
		["The Depth"] = CFrame.new(958.15, -713.06, 1442.44),
		["The Depths"] = CFrame.new(990, -710, 1240),
		["the sanctum"] = CFrame.new(4368, -2710.14, -4674),
		["The Sanctum"] = CFrame.new(4413.11, -2679.92, -4672.15),
		["The Shady Bazaar"] = CFrame.new(-2921, -968.44, 6038),
		Tidefall = CFrame.new(3075.61, -1079.92, 833.18),
		["Tidefall Castle"] = CFrame.new(4469.46, -1074.65, 924.73),
		["Toxic Grove"] = CFrame.new(-2674.53, -287.92, -2206.12),
		["Trade Plaza"] = CFrame.new(535, 82, 775),
		["Treasure Island"] = CFrame.new(8274.78, 195, -17293),
		["Underground Music Venue"] = CFrame.new(2015, -645, 2460),
		["Veil of the Forsaken"] = CFrame.new(-2356.05, -11185.2, 7098),
		["Veil Research Platform"] = CFrame.new(-1950.03, 131.5, -330.02),
		Vertigo = CFrame.new(-161.66, -705.02, 1205.99),
		["vertigo dip"] = CFrame.new(-161.66, -705.02, 1205.99),
		["volcanic vent"] = CFrame.new(-3358, -2029.91, 4077),
		["Volcanic Vents"] = CFrame.new(-3136.28, -2010.89, 4056.85),
		Waveborne = CFrame.new(360, 90, 780),
		["Wrath of Olympus"] = CFrame.new(-4265, -1117, 1825),
		["Zeus Sanctuary"] = CFrame.new(-4298.74, -599.16, 2714.11),
		["Zeus Thunder of Chaos"] = CFrame.new(-8671.82, -3507.06, 481.25),
		["zeus trial"] = CFrame.new(-4297, -673.12, 2353)
	}

	local function v39(p7, p8)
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
				task.wait(0.02)
				HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			end
		end)
	end
	local function v42()
		local t5 = {}
		local t6 = {}

		local function v45(p9, p10)
			if not t6[p9] then
				t6[p9] = true
				table.insert(t5, p9)
				t3[p9] = p10
			end
		end

		for k, v in pairs(t4) do
			v45(k, v)
		end

		local zones = workspace:FindFirstChild("zones")
		local player = zones and zones:FindFirstChild("player")

		if player then
			for _, child in pairs(player:GetChildren()) do
				local CFrame_2 = child:IsA("BasePart") and child.CFrame or child:IsA("Model") and (child.PrimaryPart and child.PrimaryPart.CFrame or child:GetPivot())

				if CFrame_2 then
					v45(child.Name, CFrame_2)
				end
			end
		end

		local world = workspace:FindFirstChild("world")
		local spawns = world

		spawns = spawns and world:FindFirstChild("spawns")

		local TpSpots = spawns and spawns:FindFirstChild("TpSpots")

		if TpSpots then
			for _, child in pairs(TpSpots:GetChildren()) do
				if child:IsA("Part") then
					v45(child.Name, child.CFrame)
				elseif child:IsA("CFrameValue") then
					v45(child.Name, child.Value)
				end
			end
		end

		table.sort(t5)
		table.insert(t5, 1, "None")

		return t5
	end

	p2:AddDropdown({
		Title = "TP Area",
		Content = "Choose an area to teleport",
		Options = v42(),
		Default = "None",
		Callback = function(p11)
			local Character = LocalPlayer.Character

			if not Character then
				return
			end

			if p11 == "None" and CFrame_ then
				v39(Character, CFrame_)

				return
			end

			local v59 = t3[p11] or t4[p11]

			if not v59 then
				for k, v in pairs(t4) do
					if p11:lower():find(k:lower(), 1, true) then
						v59 = v

						break
					elseif k:lower():find(p11:lower(), 1, true) then
						v59 = v

						break
					end
				end
			end

			if v59 then
				CFrame_ = Character:FindFirstChild("HumanoidRootPart") and Character.HumanoidRootPart.CFrame
				v39(Character, v59)
				pcall(function()
					local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

					if HumanoidRootPart then
						HumanoidRootPart.AssemblyLinearVelocity = Vector3.zero
					end

					local Backpack = LocalPlayer:FindFirstChild("Backpack")

					if not Character:FindFirstChildOfClass("Tool") then
						if Backpack then
							for _, child in ipairs(Backpack:GetChildren()) do
								if child:IsA("Tool") then
									if child.Name:lower():find("rod") or child:GetAttribute("ToolType") == "Rod" then
										child.Parent = Character

										break
									end
								end
							end
						end
					end
				end)
			end
		end
	})

	local vector3

	p2:AddInput({
		Title = "Teleport Coordinate",
		Default = "",
		Callback = function(p12)
			if p12 then
				if p12 ~= "" then
					local t7 = {}

					for match in string.gmatch(p12, "[-%d%.]+") do
						table.insert(t7, tonumber(match))
					end

					if #t7 >= 3 then
						vector3 = Vector3.new(t7[1], t7[2], t7[3])
					end
				end
			end
		end
	})
	p2:AddButton({
		Title = "Teleport Coords",
		Callback = function()
			local Character = LocalPlayer.Character

			if Character and vector3 then
				v39(Character, CFrame.new(vector3))
			end
		end
	})

	local function v70()
		local zones = workspace:FindFirstChild("zones")

		if not zones then
			return { "None" }, {}
		end

		local t8 = {}
		local t9 = {}

		local function v74(p13)
			if not p13 then
				return
			end

			local Name = p13.Name

			if not t9[Name] then
				t9[Name] = {}
				table.insert(t8, Name)
			end

			if p13:IsA("BasePart") then
				table.insert(t9[Name], p13)
			elseif p13:IsA("Model") then
				if p13:IsA("Model") and p13.PrimaryPart then
					table.insert(t9[Name], p13.PrimaryPart)
				end

				for _, child in ipairs(p13:GetChildren()) do
					if child:IsA("BasePart") then
						table.insert(t9[Name], child)
					end
				end
			elseif p13:IsA("Folder") then
				if p13:IsA("Model") and p13.PrimaryPart then
					table.insert(t9[Name], p13.PrimaryPart)
				end

				for _, child in ipairs(p13:GetChildren()) do
					if child:IsA("BasePart") then
						table.insert(t9[Name], child)
					end
				end
			end
		end

		local player = zones:FindFirstChild("player")

		if player then
			local v81, v82, v83 = ipairs(player:GetChildren())

			for _, v in v81, v82, v83 do
				v74(v)
			end
		end

		local fishing = zones:FindFirstChild("fishing")

		if fishing then
			local v87, v88, v89 = ipairs(fishing:GetChildren())

			for _, v in v87, v88, v89 do
				v74(v)
			end
		end

		local v92, v93, v94 = ipairs(zones:GetChildren())
		local v95 = geniter(v92, v93, v94)

		while true do
			local v96 = table.pack(v95())

			if not v96[1] then
				break
			end

			local v97 = v96[3]

			if v97.Name ~= "player" and v97.Name ~= "fishing" then
				while true do
					if not v97:IsA("Folder") and not v97:IsA("Model") then
						if v97:IsA("BasePart") then
							v74(v97)
						end

						break
					end

					local v98, v99, v100 = ipairs(v97:GetChildren())
					local v101 = geniter(v98, v99, v100)
					local v102 = table.pack(v101())

					if not v102[1] then
						break
					end

					local v103 = v102[3]

					while true do
						v74(v103)

						local v104 = table.pack(v101())

						if v104[1] then
							v103 = v104[3]
						else
							break
						end
					end

					while true do
						local v105 = table.pack(v95())

						if v105[1] then
							v97 = v105[3]

							if v97.Name ~= "player" and v97.Name ~= "fishing" then
								break
							end
						else
							table.sort(t8)
							table.insert(t8, 1, "None")

							return t8, t9
						end
					end
				end
			end
		end

		table.sort(t8)
		table.insert(t8, 1, "None")

		return t8, t9
	end

	local v106 = v70()

	for k in pairs(t4) do
		if not table.find(v106, k) then
			table.insert(v106, k)
		end
	end

	table.sort(v106)

	if not table.find(v106, "None") then
		table.insert(v106, 1, "None")
	end

	local function v109(p14)
		local Character = LocalPlayer.Character

		if not Character then
			return
		end

		if p14 == "None" and CFrame_ then
			v39(Character, CFrame_)

			return
		end

		CFrame_ = Character:FindFirstChild("HumanoidRootPart") and Character.HumanoidRootPart.CFrame

		if t4[p14] then
			v39(Character, t4[p14])

			return
		end

		for k, v in pairs(t4) do
			if p14:lower():find(k:lower(), 1, true) then
				v39(Character, v)

				return
			end

			if k:lower():find(p14:lower(), 1, true) then
				v39(Character, v)

				return
			end
		end

		local _, v114 = v70()
		local v115 = v114[p14]

		if v115 and #v115 > 0 then
			local cFrame
			local v117 = v115[1]

			if v117 then
				local Position = v117.Position
				local raycastParams = RaycastParams.new()

				raycastParams.FilterType = Enum.RaycastFilterType.Exclude
				raycastParams.FilterDescendantsInstances = { Character }
				raycastParams.IgnoreWater = false

				local hit = workspace:Raycast(Vector3.new(Position.X, Position.Y + 500, Position.Z), Vector3.new(0, -1000, 0), raycastParams)

				if hit then
					cFrame = CFrame.new(Position.X, hit.Position.Y + 4, Position.Z)
				else
					cFrame = v117.CFrame + Vector3.new(0, 4, 0)
				end
			end

			if cFrame then
				v39(Character, cFrame)
			end
		end
	end

	local v121 = p2:AddDropdown({
		Title = "Teleport Zone",
		Content = "Teleport to selected zone",
		Options = v106,
		Default = _G.Config.selectedZone or "None",
		Callback = function(p15)
			_G.Config.selectedZone = p15
		end
	})

	if getgenv().regUIElement then
		getgenv().regUIElement(v121, "selectedZone", function(p16)
			_G.Config.selectedZone = p16
		end)
	end

	p2:AddButton({
		Title = "Teleport Zone",
		Content = "Teleport to selected zone",
		Callback = function()
			if _G.Config.selectedZone and _G.Config.selectedZone ~= "None" then
				task.spawn(function()
					v109(_G.Config.selectedZone)
				end)
			end
		end
	})

	local s2 = "None"

	local function v123()
		local t10 = { "None" }
		local v125, v126, v127 = ipairs(Players:GetPlayers())
		local v128 = geniter(v125, v126, v127)

		while true do
			local v129 = table.pack(v128())

			if not v129[1] then
				break
			end

			local v130 = v129[3]

			if v130 ~= LocalPlayer then
				local exitTo

				repeat
					table.insert(t10, v130.Name)
					exitTo = nil

					while true do
						local v132 = table.pack(v128())

						if v132[1] then
							v130 = v132[3]

							if v130 ~= LocalPlayer then
								exitTo = 1

								break
							end
						else
							break
						end
					end
				until exitTo ~= 1

				return t10
			end
		end

		return t10
	end

	p2:AddDropdown({
		Title = "Teleport Player",
		Options = v123(),
		Default = "None",
		Callback = function(p17)
			s2 = p17
		end
	})

	local function v133()
		local Character = LocalPlayer.Character
		local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

		if HumanoidRootPart then
			HumanoidRootPart.AssemblyLinearVelocity = Vector3.zero
			HumanoidRootPart.AssemblyAngularVelocity = Vector3.zero
		end
	end
	local function v136(p18)
		local Character = LocalPlayer.Character
		local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
		local v139 = Players:FindFirstChild(p18)

		if HumanoidRootPart then
			if v139 and v139.Character then
				local HumanoidRootPart2 = v139.Character:FindFirstChild("HumanoidRootPart")

				if not HumanoidRootPart2 then
					return
				end

				local cFrame = HumanoidRootPart2.CFrame + Vector3.new(3, 1, 0)

				HumanoidRootPart.Anchored = true
				task.wait(0.05)

				if (HumanoidRootPart.Position - HumanoidRootPart2.Position).Magnitude > 500 then
					HumanoidRootPart.CFrame = HumanoidRootPart.CFrame:Lerp(cFrame, 0.5)
					task.wait(0.1)
				end

				HumanoidRootPart.CFrame = cFrame
				task.wait(0.05)
				HumanoidRootPart.Anchored = false
				v133()

				return
			end
		end
	end

	p2:AddButton({
		Title = "Teleport to player",
		Callback = function()
			if s2 ~= "None" then
				v136(s2)
			end
		end
	})

	local t11 = {
		{
			name = "Balon 1",
			pos = Vector3.new(201.9, 162, -33.7)
		},
		{
			name = "Balon 2",
			pos = Vector3.new(1005, 131, -1234)
		},
		{
			name = "Balon 3",
			pos = Vector3.new(-2800, 260, 1550)
		},
		{
			name = "Balon 4",
			pos = Vector3.new(-1244, 131, 1594)
		},
		{
			name = "Balon 5",
			pos = Vector3.new(-2001, 190, 389)
		},
		{
			name = "Balon 6",
			pos = Vector3.new(-1129, 228, -1158)
		},
		{
			name = "Balon 7",
			pos = Vector3.new(1237, 140, 551)
		},
		{
			name = "Balon 8",
			pos = Vector3.new(2747, 142, -785)
		},
		{
			name = "Balon 9",
			pos = Vector3.new(-3881, 131, 326)
		},
		{
			name = "Balon 10",
			pos = Vector3.new(-1804, 188, 256)
		},
		{
			name = "Balon 11",
			pos = Vector3.new(-9.5, 157, -1079)
		},
		{
			name = "Balon 12",
			pos = Vector3.new(545, 295, -1887)
		},
		{
			name = "Balon 13",
			pos = Vector3.new(-2015, 224, -496)
		},
		{
			name = "Balon 14",
			pos = Vector3.new(506, 172, 220)
		},
		{
			name = "Balon 15",
			pos = Vector3.new(1742, 141, -2481)
		},
		{
			name = "Balon 16",
			pos = Vector3.new(1742, 141, -2481)
		},
		{
			name = "Balon 17",
			pos = Vector3.new(106, 184, 2074)
		},
		{
			name = "Balon 18",
			pos = Vector3.new(3019, -130, 2451)
		},
		{
			name = "Balon 19",
			pos = Vector3.new(5934, 259, 216)
		},
		{
			name = "Balon 20",
			pos = Vector3.new(-1520, 130, 2194)
		}
	}

	p5:AddSeperator({
		Title = "Balloon locations"
	})

	local function v143(p19)
		local Character = LocalPlayer.Character

		if Character then
			if Character:FindFirstChild("HumanoidRootPart") then
				Character.HumanoidRootPart.CFrame = CFrame.new(p19)
			end
		end
	end

	for _, v in ipairs(t11) do
		p5:AddButton({
			Title = "Visit " .. (v.name:gsub("^Balon ", "Balloon ")),
			Callback = function()
				v143(v.pos)
			end
		})
	end

	local t12 = {}
	local s3 = "SHIELD"
	local s4 = "None"

	local function v150()
		local ok, result = pcall(function()
			if isfile then
				if isfile("NewFishLocalPositions.json") then
					local json = readfile("NewFishLocalPositions.json")

					return HttpService:JSONDecode(json)
				end
			end

			return {}
		end)

		if ok and type(result) == "table" then
			return result
		end

		return {}
	end
	local function v154()
		pcall(function()
			if writefile then
				local json = HttpService:JSONEncode(t12)

				writefile("NewFishLocalPositions.json", json)
			end
		end)
	end

	t12 = v150()

	local function v156()
		local t13 = { "None" }

		for k in pairs(t12) do
			table.insert(t13, k)
		end

		return t13
	end

	p3:AddInput({
		Title = "Name Spot",
		Default = s3,
		Callback = function(p20)
			if p20 and p20 ~= "" then
				s3 = p20
			end
		end
	})

	local v159 = p3:AddDropdown({
		Title = "Saved Positions",
		Content = "Select a saved position to teleport",
		Multi = false,
		Options = v156(),
		Default = "None",
		Callback = function(p21)
			s4 = p21
		end
	})

	local function v160()
		local v161 = v156()

		pcall(function()
			if v159.SetValues then
				v159:SetValues(v161)
			elseif v159.SetOptions then
				v159:SetOptions(v161)
			elseif v159.Refresh then
				v159:Refresh(v161)
			end
		end)
	end

	p3:AddButton({
		Title = "Save Position",
		Callback = function()
			if s3 then
				if s3 ~= "" then
					local Character = LocalPlayer.Character
					local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

					if HumanoidRootPart then
						local Position = HumanoidRootPart.Position

						t12[s3] = {
							X = Position.X,
							Y = Position.Y,
							Z = Position.Z
						}
						v154()
						v160()
					end
				end
			end
		end
	})
	p3:AddButton({
		Title = "Teleport to position",
		Callback = function()
			if s4 ~= "None" then
				if t12[s4] then
					local Character = LocalPlayer.Character
					local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

					if HumanoidRootPart then
						local v167 = t12[s4]

						HumanoidRootPart.CFrame = CFrame.new(Vector3.new(v167.X, v167.Y, v167.Z))
					end
				end
			end
		end
	})
	p3:AddButton({
		Title = "Delete Selected Position",
		Callback = function()
			if s4 ~= "None" and t12[s4] then
				t12[s4] = nil
				v154()
				v160()
				s4 = "None"
			end
		end
	})
end

return v17
