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
local t1 = {
	{
		name = "All Season Potion",
		status = "All Season",
		pattern = "season",
		cooldown = 1
	},
	{
		name = "Luck Potion",
		status = "Lucky",
		pattern = "luck",
		cooldown = 1
	},
	{
		name = "Lure Speed Potion",
		status = "Lure Speed",
		pattern = "lure",
		cooldown = 1
	},
	{
		name = "Glitched Potion",
		status = "Glitched",
		pattern = "glitch",
		cooldown = 1
	},
	{
		name = "Anomalous Potion",
		status = "Anomalous",
		pattern = "anomalous",
		cooldown = 1
	},
	{
		name = "Resilience Potion",
		status = "Resilience",
		pattern = "resilience",
		cooldown = 1
	},
	{
		name = "Haste Potion",
		status = "Haste",
		pattern = "haste",
		cooldown = 1
	},
	{
		name = "Mutation Potion",
		status = "Mutation",
		pattern = "mutation",
		cooldown = 1
	},
	{
		name = "Treasure Potion",
		status = "Treasure",
		pattern = "treasure",
		cooldown = 1
	}
}

local function v7(p1)
	if not p1 then
		return nil
	end

	local Backpack = LocalPlayer:FindFirstChild("Backpack")

	if Backpack then
		local v9 = Backpack:FindFirstChild(p1)

		if v9 then
			return v9
		end
	end

	local Character = LocalPlayer.Character

	if Character then
		local v11 = Character:FindFirstChild(p1)

		if v11 then
			return v11
		end
	end

	return nil
end
local function v12(p2)
	if not _G.Config or not _G.Config.AutoPurchasePotion then
		return false
	end

	if not p2 then
		return false
	end

	local ok = pcall(function()
		local events = ReplicatedStorage:FindFirstChild("events")
		local purchase = events and events:FindFirstChild("purchase")

		if purchase then
			purchase:FireServer(p2, "Item", nil, 1)
		end
	end)

	if ok then
		task.wait(0.4)

		return true
	end

	return false
end
local function v17(p3)
	if not p3 then
		return false
	end

	local Character = LocalPlayer.Character

	if not Character then
		return false
	end

	local Humanoid = Character:FindFirstChildOfClass("Humanoid")

	if not Humanoid or Humanoid.Health <= 0 then
		return false
	end

	local v20 = v7(p3)

	if not v20 and _G.Config and _G.Config.AutoPurchasePotion then
		v12(p3)
		task.wait(0.5)
		v20 = v7(p3)
	end

	if not v20 then
		return false
	end

	local v21

	for _, child in ipairs(Character:GetChildren()) do
		if child:IsA("Tool") then
			if child ~= v20 then
				v21 = child

				break
			end
		end
	end

	if not pcall(function()
		if v20.Parent ~= Character then
			Humanoid:EquipTool(v20)
		end
	end) then
		return false
	end

	task.wait(0.4)
	pcall(function()
		local v24 = Character:FindFirstChild(p3)

		if v24 then
			if v24:IsA("Tool") then
				v24:Activate()
			end
		end
	end)
	task.wait(0.3)
	pcall(function()
		local v25 = Character:FindFirstChild(p3)

		if v25 then
			v25.Parent = LocalPlayer:FindFirstChild("Backpack")
		end
	end)

	if v21 and v21.Parent == LocalPlayer:FindFirstChild("Backpack") then
		task.wait(0.1)
		pcall(function()
			Humanoid:EquipTool(v21)
		end)
	end

	return true
end
local function v26(p4)
	if not p4 then
		return false
	end

	local ok, result = pcall(function()
		local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")

		if not PlayerGui then
			return false
		end

		local hud = PlayerGui:FindFirstChild("hud")
		local safezone = hud and hud:FindFirstChild("safezone")
		local statuses = safezone and safezone:FindFirstChild("statuses")

		if not statuses then
			return false
		end

		local v33 = p4:lower()
		local v34, v35, v36 = ipairs(t1)
		local v37 = geniter(v34, v35, v36)

		while true do
			local v38 = table.pack(v37())

			if not v38[1] then
				break
			end

			local v39 = v38[3]

			if v39.status:lower() == v33 then
				v33 = v39.pattern

				break
			elseif v39.name:lower():find(v33, 1, true) then
				v33 = v39.pattern

				break
			end
		end

		local v40, v41, v42 = ipairs(statuses:GetChildren())

		for _, v in v40, v41, v42 do
			if v:IsA("Frame") and string.find(string.lower(v.Name), v33) and v.Visible then
				local timer = v:FindFirstChild("timer")

				timer = timer or v:FindFirstChild("length")

				if not timer or not timer:IsA("TextLabel") then
					return true
				end

				local Text = timer.Text

				if Text == "" or Text == "00:00:00" or Text == "00:00" or Text == "0" then
					continue
				end

				return true
			end
		end

		return false
	end)

	if ok then
		return result
	end

	return false
end
local potionWorkerRunning=false
local function v47()
	if potionWorkerRunning then
		return
	end

    if not _G.Config or not _G.Config.AutoPotionEnabled then return end
    potionWorkerRunning=true
    _G.Config.AutoPotionRunning=true
    task.spawn(function()
        local ok,err=xpcall(function()
		while _G.Config do
			if not _G.Config.AutoPotionEnabled then
				break
			end

			local SelectedPotions = _G.Config.SelectedPotions

			if type(SelectedPotions) ~= "table" then
				if type(SelectedPotions) == "string" then
					SelectedPotions = { SelectedPotions }
				else
					SelectedPotions = {}
				end
			end

			for _, SelectedPotion in pairs(SelectedPotions) do
				if not _G.Config or not _G.Config.AutoPotionEnabled then
					break
				end

				if type(SelectedPotion) == "string" then
					pcall(function()
						local v51

						for _, v in pairs(t1) do
							if v.name == SelectedPotion then
								v51 = v

								break
							end
						end

						if v51 and not v26(v51.status) then
							_G.Config.PotionCooldowns = _G.Config.PotionCooldowns or {}

							local v54 = _G.Config.PotionCooldowns[v51.name] or 0

							if v51.cooldown <= tick() - v54 then
								local AutoPotionCount = _G.Config.AutoPotionCount or 1
								local v56 = false

								for i = 1, AutoPotionCount do
									if _G.Config and _G.Config.AutoPotionEnabled then
										if v17(v51.name) then
											v56 = true
											task.wait(0.6)

											continue
										end
									else
										break
									end

									break
								end

								if v56 then
									_G.Config.PotionCooldowns[v51.name] = tick()
								end
							end
						end
					end)
					task.wait(0.2)
				end
			end

			task.wait(2)
		end

        end,function(err)return tostring(err)end)
        potionWorkerRunning=false
        if _G.Config then _G.Config.AutoPotionRunning=false end
        if not ok then warn("[PLY Potion] "..err)end
    end)
end
local function v58()
	if _G.Config then
		_G.Config.AutoPotionEnabled = false
		_G.Config.AutoPotionRunning = false
	end
end

return {
	StartLoop = v47,
	StopLoop = v58,
	UsePotion = v17,
	IsPotionActive = v26,
	GetPotionList = function()
		local t2 = {}

		for _, v in pairs(t1) do
			table.insert(t2, v.name)
		end

		return t2
	end,
	Potions = t1
}
