-- User-supplied deobfuscated source

game:GetService("ReplicatedStorage")

local Players = game:GetService("Players")

game:GetService("RunService")

local t1 = {}

setmetatable(t1, {
	__call = function(p1, p2)
		_G.Config.AutoPerfectCatch = p2
	end
})

return t1
