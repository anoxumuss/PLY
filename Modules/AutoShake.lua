-- User-supplied deobfuscated source

local LocalPlayer = game:GetService("Players").LocalPlayer

task.spawn(function()
	while true do
		if _G.Config and _G.Config.AutoShake then
			local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")
			local shakeui = PlayerGui and PlayerGui:FindFirstChild("shakeui")

			if not shakeui or not shakeui.Enabled then
				task.wait(0.1)

				continue
			end

			local safezone = shakeui:FindFirstChild("safezone")

			if safezone then
				for _, child in ipairs(safezone:GetChildren()) do
					if (child:IsA("ImageButton") or child:IsA("TextButton")) and child.Visible then
						pcall(function()
							if getconnections then
								for _, v in ipairs(getconnections(child.MouseButton1Click)) do
									v:Fire()
								end

								for _, v in ipairs(getconnections(child.Activated)) do
									v:Fire()
								end
							elseif firesignal then
								firesignal(child.MouseButton1Click)
								firesignal(child.Activated)
							end
						end)
					end
				end
			end

			task.wait(0.02)
		else
			task.wait(0.5)
		end
	end
end)

local function v11(p1)
	_G.Config.AutoShake = p1
end

return v11
