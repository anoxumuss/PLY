local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local RFFishingRodCast
local connection
local u6
local n1 = 1
local tools = _G.getMod("Utils")
tools.CastActive = function() return n1 ~= 1 end
local n2 = 0
local n3 = 0
local n4 = 0
local u11
local u12
local u13
local cFrame

local function getTargetPosition(p1)
	if not p1 then
		p1 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
	end

	if not p1 then
		return nil
	end

	local Position = p1.Position

	if u13 and cFrame and (Position - u13).Magnitude < 2 then
		return cFrame
	end

	local CarrotSecret = workspace:FindFirstChild("world") and workspace.world:FindFirstChild("map") and workspace.world.map:FindFirstChild("Carrot Secret")

	if CarrotSecret then
		local huge = math.huge
		local v19

		for _, child in ipairs(CarrotSecret:GetChildren()) do
			local MeshesCarrotPoolCube0011 = child:FindFirstChild("Meshes/CarrotPool_Cube.001 (1)")

			if MeshesCarrotPoolCube0011 and MeshesCarrotPoolCube0011:IsA("MeshPart") then
				local Magnitude = (Position - MeshesCarrotPoolCube0011.Position).Magnitude

				if Magnitude < huge then
					huge = Magnitude
					v19 = MeshesCarrotPoolCube0011
				end
			end
		end

		if v19 and huge < 50 then
			return CFrame.new(v19.Position - Vector3.new(0, 3, 0))
		end
	end

	local raycastParams = RaycastParams.new()

	raycastParams.FilterType = Enum.RaycastFilterType.Include
	raycastParams.FilterDescendantsInstances = { workspace.Terrain }
	raycastParams.IgnoreWater = false

	local v25 = Position.Y + 50
	local Head = p1.Parent and p1.Parent:FindFirstChild("Head")
	local LookVector = p1.CFrame.LookVector

	for _, v in ipairs({
		10,
		15,
		20,
		25,
		30,
		35,
		45
	}) do
		local v30 = Position + LookVector * v
		local hit = workspace:Raycast(Vector3.new(v30.X, v25, v30.Z), Vector3.new(0, -300, 0), raycastParams)

		if not hit then
			continue
		end

		if hit.Instance:IsA("Terrain") and hit.Material == Enum.Material.Water then
			return CFrame.new(hit.Position - Vector3.new(0, 3, 0))
		end
	end

	local Position2
	local huge = math.huge

	for i = 0, 23 do
		local v35 = i / 24 * 6.2831853071795862
		local v36 = math.cos(v35)
		local v37 = math.sin(v35)

		for _, v in ipairs({
			8,
			12,
			16,
			22,
			30,
			40
		}) do
			local hit = workspace:Raycast(Vector3.new(Position.X + v36 * v, v25, Position.Z + v37 * v), Vector3.new(0, -300, 0), raycastParams)

			if hit then
				if hit.Instance:IsA("Terrain") and hit.Material == Enum.Material.Water then
					if v < huge then
						huge = v
						Position2 = hit.Position
					end

					break
				end
			end
		end
	end

	local v41

	if closestMesh and closestDist < 50 then
		v41 = closestMesh.Position - Vector3.new(0, 3, 0)
	elseif Position2 then
		v41 = Position2 - Vector3.new(0, 3, 0)
	else
		v41 = (Head and Head.Position or Position) + LookVector * 10 - Vector3.new(0, 11, 0)
	end

	u13 = Position
	cFrame = CFrame.new(v41)

	return cFrame
end
local function instantTeleportBobber(p2, p3, p4)
	if p2 then
		if p2.Parent then
			local HumanoidRootPart = p4 or LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			local v44 = p3 or getTargetPosition(HumanoidRootPart, p2)

			if not v44 then
				return p3
			end

			pcall(function()
				p2:PivotTo(v44)
			end)

			return v44
		end
	end

	return p3
end

_G.InstantTeleportBobber = instantTeleportBobber
_G.GetTargetPosition = getTargetPosition

local function v45()
	if RFFishingRodCast and RFFishingRodCast.Parent then
		return RFFishingRodCast
	end

	pcall(function()
		local ReplicatedStorage = game:GetService("ReplicatedStorage")
		local packages = ReplicatedStorage:FindFirstChild("packages")

		if packages then
			local Net = packages:FindFirstChild("Net")

			if Net then
				RFFishingRodCast = Net:FindFirstChild("RF/FishingRod/Cast")
			end
		end

		if not RFFishingRodCast then
			RFFishingRodCast = ReplicatedStorage:WaitForChild("packages", 5):WaitForChild("Net", 5):WaitForChild("RF/FishingRod/Cast", 5)
		end
	end)

	return RFFishingRodCast
end
local function v49(p5)
	if not p5 then
		return nil
	end

	local Value

	pcall(function()
		Value = workspace.PlayerStats[LocalPlayer.Name].T[LocalPlayer.Name].Stats.rod.Value
	end)

	if Value and Value ~= "" then
		local v51 = p5:FindFirstChild(Value)

		if v51 then
			return v51
		end
	end

	for _, child in ipairs(p5:GetChildren()) do
		if not child:IsA("Tool") then
			continue
		end

		return child
	end

	return nil
end
local function resetAutoCastState(p6)
	n1 = 1
	u11 = nil
	n4 = 0

	if p6 then
		n3 = 0
	end

	u12 = nil

	if u6 then
		u6:Disconnect()
		u6 = nil
	end
end

_G.ResetAutoCastState = resetAutoCastState
task.spawn(function()
	while true do
		task.wait(1)

		if _G.Config then
			if _G.Config.AutoCast and not _G.IsReeling then
				local now = tick()

				if n1 ~= 3 or not (n4 > 0) or not (now - n4 > 4) then
					continue
				end

				pcall(function()
					local events = game:GetService("ReplicatedStorage"):FindFirstChild("events")
					local drop_bobber = events and (events:FindFirstChild("drop_bobber") or events:FindFirstChild("DropBobber"))

					if drop_bobber then
						drop_bobber:FireServer()
					end
				end)
				resetAutoCastState(true)
			end
		end
	end
end)

local function v58(rod)
	local now = tick()

	if now - n3 < 0.25 then
		return
	end

	local v60 = v45()

	if not v60 or tools.BackgroundOwner() or tools.BaitTurnPending() or n1~=1 or not _G.Config or not _G.Config.AutoCast
        or _G.IsReeling or not LocalPlayer.Character or rod.Parent~=LocalPlayer.Character then
		return
	end

	n3 = now
	n1 = 2
	u11 = nil
	u12 = nil
	task.spawn(function()
		pcall(function()
			local v61 = math.random(10) > 7 and math.random(95, 99) or 100
			local v62 = math.random(100)

			v60:InvokeServer(v61, v62 <= (type(_G.Config.perfectCastEnabled) == "number" and _G.Config.perfectCastEnabled or 0))
		end)
	end)
end

task.spawn(function()
	if connection then
		connection:Disconnect()
	end

	connection = RunService.Heartbeat:Connect(function()
		local now = tick()

		if now - n2 < 0.01 then
			return
		end

		n2 = now

		if not _G.Config or not _G.Config.AutoCast then
			return
		end

		local Character = LocalPlayer.Character

		if not Character then
			return
		end

		if _G.IsReeling then
			return
		end

		if Character:GetAttribute("Reeling") then
			local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")
			local reel = PlayerGui and PlayerGui:FindFirstChild("reel")
			local shakeui = PlayerGui and PlayerGui:FindFirstChild("shakeui")

			if reel and reel.Enabled or shakeui and shakeui.Enabled then
				return
			end

			pcall(function()
				Character:SetAttribute("Reeling", nil)
			end)
		end

		local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

		if not HumanoidRootPart then
			return
		end

		if tools.BackgroundOwner() or tools.BaitToolBusy() or (n1==1 and tools.BaitTurnPending()) then return end
        local v69 = v49(Character)

		if not v69 then
			resetAutoCastState()

			return
		end

		if n1 == 1 then
			v58(v69, HumanoidRootPart)
		elseif n1 == 2 then
			local bobber = v69:FindFirstChild("bobber") or v69:FindFirstChild("Bobber")

			if bobber and bobber.Parent then
				if _G.Config and _G.Config.InstantCast then
					u11 = instantTeleportBobber(bobber, nil, HumanoidRootPart)
				end

				u12 = bobber
				n1 = 3
				n4 = tick()
			elseif now - n3 > 0.85 then
				n1 = 1
			end
		elseif n1 == 3 then
			if _G.Config and _G.Config.InstantCast and u11 and u12 and u12.Parent then
				pcall(function()
					u12:PivotTo(u11)
				end)
			end

			if n4 > 0 and now - n4 > 4 then
				pcall(function()
					local events = game:GetService("ReplicatedStorage"):FindFirstChild("events")
					local drop_bobber = events and (events:FindFirstChild("drop_bobber") or events:FindFirstChild("DropBobber"))

					if drop_bobber then
						drop_bobber:FireServer()
					end
				end)
				resetAutoCastState()

				return
			end

			if not u12 or not u12.Parent then
				if _G.IsReeling or Character:GetAttribute("Reeling") then
					return
				end

				if not _G._bobberGoneTick then
					_G._bobberGoneTick = now
				end

				if now - _G._bobberGoneTick < 0.15 then
					return
				end

				_G._bobberGoneTick = nil
				resetAutoCastState()

				return
			end

			_G._bobberGoneTick = nil
		end
	end)
end)

local function v73(p7)
	_G.Config.AutoCast = p7

	if not p7 then
		resetAutoCastState()
	end
end

return v73
