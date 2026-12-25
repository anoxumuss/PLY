-- User-supplied deobfuscated source

local LocalPlayer = game:GetService("Players").LocalPlayer

local function v2()
	local Character = LocalPlayer.Character

	if not Character then
		return
	end

	local Resources = Character:FindFirstChild("Resources")

	if not Resources then
		return
	end

	for _, v in ipairs({
		"oxygen",
		"oxygen(peaks)",
		"snow",
		"gas",
		"temperature",
		"temperature(heat)"
	}) do
		local v7 = Resources:FindFirstChild(v)

		if v7 and v7:IsA("LocalScript") then
			v7.Disabled = true
		end
	end
end

task.spawn(function()
	while true do
		task.wait(1)

		if _G.Config and _G.Config.DisableOxygen then
			v2()
		end
	end
end)
LocalPlayer.CharacterAdded:Connect(function()
	task.wait(1)

	if _G.Config then
		if _G.Config.DisableOxygen then
			v2()
		end
	end
end)

local t1 = {}

setmetatable(t1, {
	__call = function(p1, p2)
		_G.Config.DisableOxygen = p2

		if p2 then
			v2()
		end
	end
})

return t1
