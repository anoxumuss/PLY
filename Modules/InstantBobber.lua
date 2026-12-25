-- User-supplied deobfuscated source

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer or Players.PlayerAdded:Wait()

game:GetService("ReplicatedStorage")

local u3
local cFrame

local function v5(p1)
	if not p1 then
		p1 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
	end

	if not p1 then
		return nil
	end

	local Position = p1.Position

	if u3 and cFrame and (Position - u3).Magnitude < 2 then
		return cFrame
	end

	local CarrotSecret = workspace:FindFirstChild("world") and workspace.world:FindFirstChild("map") and workspace.world.map:FindFirstChild("Carrot Secret")

	if CarrotSecret then
		local huge = math.huge
		local v9

		for _, child in ipairs(CarrotSecret:GetChildren()) do
			local MeshesCarrotPoolCube0011 = child:FindFirstChild("Meshes/CarrotPool_Cube.001 (1)")

			if MeshesCarrotPoolCube0011 and MeshesCarrotPoolCube0011:IsA("MeshPart") then
				local Magnitude = (Position - MeshesCarrotPoolCube0011.Position).Magnitude

				if Magnitude < huge then
					huge = Magnitude
					v9 = MeshesCarrotPoolCube0011
				end
			end
		end

		if v9 and huge < 50 then
			return CFrame.new(v9.Position - Vector3.new(0, 3, 0))
		end
	end

	local raycastParams = RaycastParams.new()

	raycastParams.FilterType = Enum.RaycastFilterType.Include
	raycastParams.FilterDescendantsInstances = { workspace.Terrain }
	raycastParams.IgnoreWater = false

	local v15 = Position.Y + 50
	local Parent = p1.Parent

	Parent = Parent and p1.Parent:FindFirstChild("Head")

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
		local v20 = Position + LookVector * v
		local hit = workspace:Raycast(Vector3.new(v20.X, v15, v20.Z), Vector3.new(0, -300, 0), raycastParams)

		if hit then
			if hit.Instance:IsA("Terrain") and hit.Material == Enum.Material.Water then
				return CFrame.new(hit.Position - Vector3.new(0, 3, 0))
			end
		end
	end

	local Position2
	local huge = math.huge

	for i = 0, 23 do
		local v25 = i / 24 * 6.2831853071795862
		local v26 = math.cos(v25)
		local v27 = math.sin(v25)

		for _, v in ipairs({
			8,
			12,
			16,
			22,
			30,
			40
		}) do
			local hit = workspace:Raycast(Vector3.new(Position.X + v26 * v, v15, Position.Z + v27 * v), Vector3.new(0, -300, 0), raycastParams)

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

	local v31

	if closestMesh and closestDist < 50 then
		v31 = closestMesh.Position - Vector3.new(0, 3, 0)
	elseif Position2 then
		v31 = Position2 - Vector3.new(0, 3, 0)
	else
		v31 = (Parent and Parent.Position or Position) + LookVector * 10 - Vector3.new(0, 11, 0)
	end

	u3 = Position
	cFrame = CFrame.new(v31)

	return cFrame
end
local function instantTeleportBobber(p2, p3, p4)
	if not p2 or not p2.Parent then
		return p3
	end

	local HumanoidRootPart = p4 or LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
	local v34 = p3 or v5(HumanoidRootPart, p2)

	if not v34 then
		return p3
	end

	pcall(function()
		if p2:IsA("BasePart") then
			p2.CFrame = v34
			p2.AssemblyLinearVelocity = Vector3.zero
		else
			p2:PivotTo(v34)

			if p2.PrimaryPart then
				p2.PrimaryPart.AssemblyLinearVelocity = Vector3.zero
			end
		end
	end)

	return v34
end

local instantBobber = {
	GetTargetPosition = v5,
	InstantTeleportBobber = instantTeleportBobber
}

setmetatable(instantBobber, {
	__call = function(p5, p6)
		_G.Config = _G.Config or {}
		_G.Config.InstantCast = p6
	end
})
_G.InstantBobber = instantBobber
_G.InstantTeleportBobber = instantTeleportBobber

return instantBobber
