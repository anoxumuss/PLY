-- User-supplied deobfuscated source

local Players = game:GetService("Players")
local t1 = {}

local function v3()
	local LocalPlayer = Players.LocalPlayer

	if LocalPlayer then
		pcall(function()
			for _, v in pairs(getconnections(LocalPlayer.Idled)) do
				if v.Disable then
					v:Disable()
					table.insert(t1, v)
				elseif v.Disconnect then
					v:Disconnect()
					table.insert(t1, v)
				end
			end
		end)

		return
	end

	task.spawn(function()
		while not Players.LocalPlayer do
			task.wait(0.5)
		end

		v3()
	end)
end
local function v7()
	for _, v in ipairs(t1) do
		pcall(function()
			if v.Enable then
				v:Enable()
			end
		end)
	end

	t1 = {}
end

local t2 = {}

setmetatable(t2, {
	__call = function(p1, p2)
		_G.Config.AntiAFK = p2

		if p2 then
			v3()
		else
			v7()
		end
	end
})

return t2
