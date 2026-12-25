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

local fogSession
local function v36(enabled)
    local session = fogSession
    if not enabled then
        if not session then return end
        fogSession = nil
        session.changed:Disconnect()
        session.added:Disconnect()
        Lighting.FogStart = session.start
        Lighting.FogEnd = session.finish
        for child, saved in pairs(session.atmospheres) do
            pcall(function()
                child.Density = saved.density
                child.Haze = saved.haze
            end)
        end
        return
    end
    if session then return end
    session = {
        start = Lighting.FogStart, finish = Lighting.FogEnd,
        atmospheres = setmetatable({}, {__mode = "k"}),
    }
    fogSession = session
    local function clearAtmosphere(child)
        if fogSession ~= session or child.Parent ~= Lighting or not child:IsA("Atmosphere") then return end
        if not session.atmospheres[child] then
            session.atmospheres[child] = {density = child.Density, haze = child.Haze}
        end
        child.Density = 0
        child.Haze = 0
    end
    local function applyFog(property)
        if fogSession ~= session then return end
        if property and property ~= "FogStart" and property ~= "FogEnd" then return end
        if Lighting.FogStart ~= 0 then Lighting.FogStart = 0 end
        if Lighting.FogEnd ~= 1000000 then Lighting.FogEnd = 1000000 end
    end
    session.changed = Lighting.Changed:Connect(applyFog)
    session.added = Lighting.ChildAdded:Connect(clearAtmosphere)
    applyFog()
    for _, child in ipairs(Lighting:GetChildren()) do clearAtmosphere(child) end
end

local connection4, lightingConnection
local boostEnabled, lowQualityEnabled = false, false
local originals = setmetatable({}, {__mode="k"})
local qualityOriginals
local function change(object, property, value)
    if not object then return end
    pcall(function()
        local saved=originals[object]
        if not saved then saved={};originals[object]=saved end
        if saved[property]==nil then saved[property]=object[property] end
        object[property]=value
    end)
end
local function quality()
    if boostEnabled or lowQualityEnabled then
        if not qualityOriginals then
            qualityOriginals={}
            pcall(function()
                local obj=UserSettings():GetService("UserGameSettings")
                qualityOriginals.user={obj,obj.SavedQualityLevel}
            end)
            pcall(function()
                local obj=settings().Rendering
                qualityOriginals.render={obj,obj.QualityLevel}
            end)
        end
        if qualityOriginals.user then
            pcall(function()qualityOriginals.user[1].SavedQualityLevel=Enum.SavedQualityLevel.Level01 end)
        end
        if qualityOriginals.render then
            pcall(function()qualityOriginals.render[1].QualityLevel=Enum.QualityLevel.Level01 end)
        end
    elseif qualityOriginals then
        local saved=qualityOriginals
        qualityOriginals=nil
        if saved.user then pcall(function()saved.user[1].SavedQualityLevel=saved.user[2]end)end
        if saved.render then pcall(function()saved.render[1].QualityLevel=saved.render[2]end)end
    end
end
local function v40(object)
    if not boostEnabled then return end
    if object:IsA("BasePart") then
        change(object,"Material",Enum.Material.Plastic)
        change(object,"Reflectance",0)
        change(object,"CastShadow",false)
    elseif object:IsA("Decal") or object:IsA("Texture") then
        change(object,"Transparency",1)
    elseif object:IsA("ParticleEmitter") or object:IsA("Trail") or object:IsA("Smoke")
        or object:IsA("Fire") or object:IsA("Sparkles") or object:IsA("PostEffect") then
        change(object,"Enabled",false)
    end
end
local function v41(value)
    value=value==true
    if boostEnabled==value then return end
    boostEnabled=value
    if connection4 then connection4:Disconnect();connection4=nil end
    if lightingConnection then lightingConnection:Disconnect();lightingConnection=nil end
    if value then
        local terrain=workspace:FindFirstChildOfClass("Terrain")
        for _,property in ipairs({"WaterWaveSize","WaterWaveSpeed","WaterReflectance","WaterTransparency"}) do
            change(terrain,property,0)
        end
        change(Lighting,"GlobalShadows",false)
        -- Fog is owned by the separate Remove Fog toggle.
        connection4=workspace.DescendantAdded:Connect(v40)
        lightingConnection=Lighting.DescendantAdded:Connect(v40)
        for _,object in ipairs(workspace:GetDescendants())do v40(object)end
        for _,object in ipairs(Lighting:GetDescendants())do v40(object)end
    else
        for object,properties in pairs(originals)do
            for property,previous in pairs(properties)do
                pcall(function()object[property]=previous end)
            end
        end
        originals=setmetatable({}, {__mode="k"})
    end
    quality()
end
local function setLowGraphics(value)
    lowQualityEnabled=value==true
    quality()
end

local ScreenGui

local function v48(p7, p8, exit)
	if not p7 then
        if not ScreenGui then return end
        local previous=ScreenGui
        ScreenGui=nil
        previous:Destroy()

		pcall(function()
			RunService:Set3dRenderingEnabled(true)
		end)

		return
	end

    if ScreenGui then v48(false) end
    local hui
    if type(gethui)=="function" then
        local ok,parent=pcall(gethui)
        if ok then hui=parent end
    end
    hui=hui or LocalPlayer:FindFirstChild("PlayerGui") or CoreGui
	ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Name = "PLYScreenSaver"
    ScreenGui.IgnoreGuiInset=true
    local active=ScreenGui
    active.Destroying:Connect(function()
        if ScreenGui~=active then return end
        ScreenGui=nil
        pcall(function()RunService:Set3dRenderingEnabled(true)end)
        if exit then exit() end
    end)
	ScreenGui.DisplayOrder = 999999
	ScreenGui.ResetOnSpawn = false
	ScreenGui.Parent = hui

	local Frame = Instance.new("TextButton")
    Frame.Text=""
    Frame.AutoButtonColor=false
    Frame.Activated:Connect(function()
        if ScreenGui~=active then return end
        v48(false)
        if exit then exit() end
    end)

	Frame.Size = UDim2.new(1, 0, 1, 0)
	Frame.BackgroundColor3 = p8 == "White" and Color3.new(1, 1, 1) or Color3.new(0, 0, 0)
	Frame.BorderSizePixel = 0
	Frame.Parent = ScreenGui

	local TextLabel = Instance.new("TextLabel")

	TextLabel.Size = UDim2.new(1, 0, 0, 100)
	TextLabel.Position = UDim2.new(0, 0, 0.45, 0)
	TextLabel.BackgroundTransparency = 1
	TextLabel.Text = "PLY AFK MODE ACTIVE\nTap or click to exit"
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
    SetLowGraphics = setLowGraphics,
	SetScreenSaver = v48
}
