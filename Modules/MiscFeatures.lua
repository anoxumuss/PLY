-- User-supplied deobfuscated source

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local CoreGui = game:GetService("CoreGui")
local LocalPlayer = Players.LocalPlayer
local connection
local connection2
local u9 = false
local f = 1

local function v11(p1)
	if p1 then
		pcall(function()
			for _, v in pairs(getconnections(LocalPlayer.Idled)) do
				if v.Disable then
					v:Disable()
				elseif v.Disconnect then
					v:Disconnect()
				end
			end
		end)
	end
end
local function v14(p2)
	return p2:FindFirstChild("HumanoidRootPart") or p2:FindFirstChild("UpperTorso")
end
local function v15(p3)
	u9 = p3

	if p3 then
		task.spawn(function()
			while true do
				task.wait()

				if not LocalPlayer.Character then
					continue
				end

				if not v14(LocalPlayer.Character) then
					continue
				end

				if LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
					break
				end
			end

			if connection then
				connection:Disconnect()
			end

			if connection2 then
				connection2:Disconnect()
			end

			local v16 = v14(LocalPlayer.Character)
			local t1 = {
				F = 0,
				B = 0,
				L = 0,
				R = 0,
				Q = 0,
				E = 0
			}
			local t2 = {
				F = 0,
				B = 0,
				L = 0,
				R = 0,
				Q = 0,
				E = 0
			}
			local n1 = 0
			local BodyGyro = Instance.new("BodyGyro")
			local BodyVelocity = Instance.new("BodyVelocity")

			BodyGyro.P = 90000
			BodyGyro.Parent = v16
			BodyVelocity.Parent = v16
			BodyGyro.maxTorque = Vector3.new(9e9, 9e9, 9e9)
			BodyGyro.cframe = v16.CFrame
			BodyVelocity.velocity = Vector3.new(0, 0, 0)
			BodyVelocity.maxForce = Vector3.new(9e9, 9e9, 9e9)
			task.spawn(function()
				repeat
					task.wait()

					local Character = LocalPlayer.Character

					if Character then
						local Humanoid = Character:FindFirstChildOfClass("Humanoid")

						if Humanoid then
							Humanoid.PlatformStand = true
						end
					end

					if t1.L + t1.R ~= 0 or t1.F + t1.B ~= 0 or t1.Q + t1.E ~= 0 then
						n1 = 50 * f
					elseif t1.L + t1.R == 0 then
						if t1.F + t1.B == 0 and t1.Q + t1.E == 0 and n1 ~= 0 then
							n1 = 0
						end
					end

					if t1.L + t1.R ~= 0 then
						BodyVelocity.velocity = (workspace.CurrentCamera.CoordinateFrame.lookVector * (t1.F + t1.B) + (workspace.CurrentCamera.CoordinateFrame * CFrame.new(t1.L + t1.R, (t1.F + t1.B + t1.Q + t1.E) * 0.2, 0).p - workspace.CurrentCamera.CoordinateFrame.p)) * n1
						t2 = {
							F = t1.F,
							B = t1.B,
							L = t1.L,
							R = t1.R
						}
						BodyGyro.cframe = workspace.CurrentCamera.CoordinateFrame

						if not u9 then
							break
						end
					end

					if t1.F + t1.B ~= 0 then
						BodyVelocity.velocity = (workspace.CurrentCamera.CoordinateFrame.lookVector * (t1.F + t1.B) + (workspace.CurrentCamera.CoordinateFrame * CFrame.new(t1.L + t1.R, (t1.F + t1.B + t1.Q + t1.E) * 0.2, 0).p - workspace.CurrentCamera.CoordinateFrame.p)) * n1
						t2 = {
							F = t1.F,
							B = t1.B,
							L = t1.L,
							R = t1.R
						}
						BodyGyro.cframe = workspace.CurrentCamera.CoordinateFrame

						if not u9 then
							break
						end
					end

					if t1.Q + t1.E ~= 0 then
						BodyVelocity.velocity = (workspace.CurrentCamera.CoordinateFrame.lookVector * (t1.F + t1.B) + (workspace.CurrentCamera.CoordinateFrame * CFrame.new(t1.L + t1.R, (t1.F + t1.B + t1.Q + t1.E) * 0.2, 0).p - workspace.CurrentCamera.CoordinateFrame.p)) * n1
						t2 = {
							F = t1.F,
							B = t1.B,
							L = t1.L,
							R = t1.R
						}
					elseif t1.L + t1.R == 0 then
						if t1.F + t1.B ~= 0 then
							BodyVelocity.velocity = Vector3.new(0, 0, 0)
							BodyGyro.cframe = workspace.CurrentCamera.CoordinateFrame

							if not u9 then
								break
							end
						end

						if t1.Q + t1.E == 0 and n1 ~= 0 then
							BodyVelocity.velocity = (workspace.CurrentCamera.CoordinateFrame.lookVector * (t2.F + t2.B) + (workspace.CurrentCamera.CoordinateFrame * CFrame.new(t2.L + t2.R, (t2.F + t2.B + t1.Q + t1.E) * 0.2, 0).p - workspace.CurrentCamera.CoordinateFrame.p)) * n1
						else
							BodyVelocity.velocity = Vector3.new(0, 0, 0)
						end
					else
						BodyVelocity.velocity = Vector3.new(0, 0, 0)
						BodyGyro.cframe = workspace.CurrentCamera.CoordinateFrame

						if not u9 then
							break
						end
					end

					BodyGyro.cframe = workspace.CurrentCamera.CoordinateFrame
				until not u9

				t1 = {
					F = 0,
					B = 0,
					L = 0,
					R = 0,
					Q = 0,
					E = 0
				}
				t2 = {
					F = 0,
					B = 0,
					L = 0,
					R = 0,
					Q = 0,
					E = 0
				}
				n1 = 0
				BodyGyro:Destroy()
				BodyVelocity:Destroy()
				pcall(function()
					local Character = LocalPlayer.Character

					if Character then
						local Humanoid = Character:FindFirstChildOfClass("Humanoid")

						if Humanoid then
							Humanoid.PlatformStand = false
						end
					end
				end)
			end)
			connection = UserInputService.InputBegan:Connect(function(input, gameProcessed)
				if gameProcessed then
					return
				end

				local v26 = input.KeyCode.Name:lower()

				if v26 == "w" then
					t1.F = f
				elseif v26 == "s" then
					t1.B = -f
				elseif v26 == "a" then
					t1.L = -f
				elseif v26 == "d" then
					t1.R = f
				elseif v26 == "e" then
					t1.Q = f * 2
				elseif v26 == "q" then
					t1.E = -f * 2
				end
			end)
			connection2 = UserInputService.InputEnded:Connect(function(input)
				local v27 = input.KeyCode.Name:lower()

				if v27 == "w" then
					t1.F = 0
				elseif v27 == "s" then
					t1.B = 0
				elseif v27 == "a" then
					t1.L = 0
				elseif v27 == "d" then
					t1.R = 0
				elseif v27 == "e" then
					t1.Q = 0
				elseif v27 == "q" then
					t1.E = 0
				end
			end)
		end)

		return
	end

	if connection then
		connection:Disconnect()
		connection = nil
	end

	if connection2 then
		connection2:Disconnect()
		connection2 = nil
	end

	pcall(function()
		local Character = LocalPlayer.Character

		if Character then
			local Humanoid = Character:FindFirstChildOfClass("Humanoid")

			if Humanoid then
				Humanoid.PlatformStand = false
			end

			local v30 = v14(Character)

			if v30 then
				local BodyGyro = v30:FindFirstChildOfClass("BodyGyro")

				if BodyGyro then
					BodyGyro:Destroy()
				end

				local BodyVelocity = v30:FindFirstChildOfClass("BodyVelocity")

				if BodyVelocity then
					BodyVelocity:Destroy()
				end
			end
		end
	end)
end

local connection3
local FogEnd = Lighting.FogEnd
local FogStart = Lighting.FogStart

local function v36(p4)
	if p4 then
		pcall(function()
			Lighting.FogEnd = 1000000
			Lighting.FogStart = 0

			for _, child in ipairs(Lighting:GetChildren()) do
				if child:IsA("Atmosphere") then
					child.Density = 0
					child.Haze = 0
				end
			end
		end)

		if not connection3 then
			connection3 = Lighting.Changed:Connect(function()
				if _G.Config and _G.Config.RemoveFog then
					Lighting.FogEnd = 1000000
					Lighting.FogStart = 0
				end
			end)
		end
	else
		if connection3 then
			connection3:Disconnect()
			connection3 = nil
		end

		pcall(function()
			Lighting.FogEnd = FogEnd or 10000
			Lighting.FogStart = FogStart or 0
		end)
	end
end

local connection4

local function v40(p5)
	if p5:IsA("BasePart") then
		pcall(function()
			p5.Material = Enum.Material.Plastic
			p5.Reflectance = 0
			p5.CastShadow = false
		end)
	elseif p5:IsA("Decal") or p5:IsA("Texture") then
		pcall(function()
			p5.Transparency = 1
		end)
	elseif p5:IsA("ParticleEmitter") or p5:IsA("Trail") or p5:IsA("Smoke") or p5:IsA("Fire") or p5:IsA("Sparkles") then
		pcall(function()
			p5.Enabled = false

			if p5:IsA("ParticleEmitter") or p5:IsA("Trail") then
				p5.Lifetime = NumberRange.new(0)
			end
		end)
	elseif p5:IsA("Explosion") then
		pcall(function()
			p5.BlastPressure = 1
			p5.BlastRadius = 1
		end)
	end
end
local function v41(p6)
	if connection4 then
		connection4:Disconnect()
		connection4 = nil
	end

	if p6 then
		pcall(function()
			local Terrain = workspace:FindFirstChildOfClass("Terrain")

			if Terrain then
				Terrain.WaterWaveSize = 0
				Terrain.WaterWaveSpeed = 0
				Terrain.WaterReflectance = 0
				Terrain.WaterTransparency = 0
			end

			Lighting.GlobalShadows = false
			Lighting.FogEnd = 9e9
			pcall(function()
				settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
			end)

			for _, descendant in ipairs(Lighting:GetDescendants()) do
				if not (descendant:IsA("BlurEffect") or descendant:IsA("SunRaysEffect")) then
					if not (descendant:IsA("ColorCorrectionEffect") or descendant:IsA("BloomEffect") or descendant:IsA("DepthOfFieldEffect") or descendant:IsA("PostEffect")) then
						continue
					end
				end

				pcall(function()
					descendant.Enabled = false
				end)
			end

			for _, descendant in ipairs(workspace:GetDescendants()) do
				v40(descendant)
			end
		end)
		connection4 = workspace.DescendantAdded:Connect(function(descendant)
			v40(descendant)
		end)
	else
		if connection4 then
			connection4:Disconnect()
			connection4 = nil
		end

		pcall(function()
			Lighting.GlobalShadows = true
			pcall(function()
				settings().Rendering.QualityLevel = Enum.QualityLevel.Automatic
			end)
		end)
	end
end

local ScreenGui

local function v48(p7, p8)
	if not p7 then
		if ScreenGui then
			ScreenGui:Destroy()
			ScreenGui = nil
		end

		pcall(function()
			RunService:Set3dRenderingEnabled(true)
		end)

		return
	end

	if ScreenGui then
		ScreenGui:Destroy()
	end

	local hui = typeof(gethui) == "function" and gethui() or CoreGui

	hui = hui or LocalPlayer:WaitForChild("PlayerGui")
	ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Name = "Shield_ScreenSaver"
	ScreenGui.DisplayOrder = 999999
	ScreenGui.ResetOnSpawn = false
	ScreenGui.Parent = hui

	local Frame = Instance.new("Frame")

	Frame.Size = UDim2.new(1, 0, 1, 0)
	Frame.BackgroundColor3 = p8 == "White" and Color3.new(1, 1, 1) or Color3.new(0, 0, 0)
	Frame.BorderSizePixel = 0
	Frame.Parent = ScreenGui

	local TextLabel = Instance.new("TextLabel")

	TextLabel.Size = UDim2.new(1, 0, 0, 100)
	TextLabel.Position = UDim2.new(0, 0, 0.45, 0)
	TextLabel.BackgroundTransparency = 1
	TextLabel.Text = "PLY AFK MODE ACTIVE\n(Toggle in GUI to Disable)"
	TextLabel.TextColor3 = p8 == "White" and Color3.new(0, 0, 0) or Color3.new(0, 1, 0)
	TextLabel.Font = Enum.Font.GothamBold
	TextLabel.TextSize = 22
	TextLabel.Parent = Frame
	pcall(function()
		RunService:Set3dRenderingEnabled(false)
	end)
end

return {
	SetAntiAFK = v11,
	SetFly = v15,
	SetFlySpeed = function(p9)
		f = p9
	end,
	SetRemoveFog = v36,
	SetBoostFPS = v41,
	SetScreenSaver = v48
}
