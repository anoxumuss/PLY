-- User-supplied deobfuscated source

local LocalPlayer = game:GetService("Players").LocalPlayer
local u2 = false

local function v3()
	local t1 = {}

	pcall(function()
		local client = game:GetService("ReplicatedStorage"):WaitForChild("client", 2)
		local controllers = client and client:WaitForChild("controllers", 2)
		local DataController = controllers and controllers:WaitForChild("DataController", 2)

		if not DataController then
			local legacyControllers = client and client:WaitForChild("legacyControllers", 2)

			DataController = legacyControllers and legacyControllers:WaitForChild("DataController", 2)
		end

		if DataController then
			local module = require(DataController)
			local t2 = {}

			if module.PlayerDataReplicator and module.PlayerDataReplicator.Index then
				pcall(function()
					t2 = module.PlayerDataReplicator:Index({ "quests" }) or {}
				end)
			else
				pcall(function()
					local quests = module.Get and module:Get("quests") or module.fetch and module.fetch("quests")

					t2 = quests or {}
				end)
			end

			for k, v in pairs(t2) do
				table.insert(t1, {
					id = k,
					data = v
				})
			end
		end
	end)

	return t1
end
local function v14(p1)
	pcall(function()
		local events = game:GetService("ReplicatedStorage"):FindFirstChild("events")
		local claimQuest = events and events:FindFirstChild("claimQuest")

		if claimQuest then
			claimQuest:FireServer(p1)
		end
	end)
end
local function v17(p2)
	pcall(function()
		local events = game:GetService("ReplicatedStorage"):FindFirstChild("events")
		local acceptQuest = events and events:FindFirstChild("acceptQuest")

		if acceptQuest then
			acceptQuest:FireServer(p2)
		end
	end)
end
local function v20()
	if u2 then
		return
	end

	u2 = true
	task.spawn(function()
		while _G.Config do
			if not _G.Config.AutoQuest then
				break
			end

			task.wait(5)
			pcall(function()
				local v21 = v3()

				for _, v in ipairs(v21) do
					local data = v.data

					if data and data.completed then
						v14(v.id)
						task.wait(0.5)
					end
				end
			end)
		end

		u2 = false
	end)
end

local t3 = {
	GetActiveQuests = v3,
	ClaimQuestReward = v14,
	AcceptQuest = v17
}

setmetatable(t3, {
	__call = function(p3, p4)
		_G.Config.AutoQuest = p4

		if p4 then
			v20()
		end
	end
})

return t3
