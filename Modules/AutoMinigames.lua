-- User-supplied deobfuscated source

local Players = game:GetService("Players")
local CollectionService = game:GetService("CollectionService")
local LocalPlayer = Players.LocalPlayer
local vector3 = Vector3.new()
local u5 = false

local function v6()
	if u5 then
		return
	end

	u5 = true
	task.spawn(function()
		while _G.Config do
			if not _G.Config.AutoVolley then
				break
			end

			task.wait(0.1)
			pcall(function()
				local v7 = LocalPlayer
				local Character = v7.Character

				if not Character or not Character:FindFirstChild("HumanoidRootPart") then
					return
				end

				local HumanoidRootPart = Character.HumanoidRootPart
				local volleyball = v7.PlayerGui:FindFirstChild("volleyball")
				local Enabled = volleyball and volleyball.Enabled
				local tagged = CollectionService:GetTagged("BeachVolleyballCourt")

				if #tagged == 0 then
					return
				end

				local v13
				local huge = math.huge

				for _, v in ipairs(tagged) do
					if v:FindFirstChild("Side1") then
						local Magnitude = (HumanoidRootPart.Position - v.Side1.Position).Magnitude

						if Magnitude < huge then
							huge = Magnitude
							v13 = v
						end
					end
				end

				if not v13 then
					return
				end

				if not Enabled and _G.Config.AutoJoinVolley then
					local v18 = (_G.Config.VolleySide or "Side 1") == "Side 1" and "Side1"
					local v19 = v13:FindFirstChild(v18 or "Side2")

					if v19 then
						local ProximityPrompt = v19:FindFirstChildWhichIsA("ProximityPrompt", true)

						if ProximityPrompt and ProximityPrompt.Enabled then
							HumanoidRootPart.CFrame = v19.CFrame * CFrame.new(0, 3, 0)
							task.wait(0.3)

							if fireproximityprompt then
								fireproximityprompt(ProximityPrompt, 1, true)
							end

							task.wait(1.5)
						end
					end

					return
				end

				if Enabled then
					if (_G.Config.VolleyMode or "Win") == "Lose" then
						return
					end

					if (HumanoidRootPart.Position - v13.Side1.Position).Magnitude < 200 then
						local Ball = v13:FindFirstChild("Ball")

						if Ball then
							if not Ball:GetAttribute("BV_Active") then
								vector3 = Vector3.new()

								return
							end

							local attribute = Ball:GetAttribute("BV_To")

							if attribute and typeof(attribute) == "Vector3" and (attribute - vector3).Magnitude > 0.5 then
								local Side1 = v13:FindFirstChild("Side1")
								local Side2 = v13:FindFirstChild("Side2")
								local Net

								if Side1 and Side2 then
									local v26 = Side1

									if (HumanoidRootPart.Position - Side2.Position).Magnitude < (HumanoidRootPart.Position - Side1.Position).Magnitude then
										v26 = Side2
									end

									if not ((attribute - (v26 == Side1 and Side2 or Side1).Position).Magnitude < (attribute - v26.Position).Magnitude) then
										vector3 = attribute
										HumanoidRootPart.CFrame = CFrame.new(attribute.X, attribute.Y + 1, attribute.Z)
										Net = v13:FindFirstChild("Net")

										if Net then
											HumanoidRootPart.CFrame = CFrame.new(HumanoidRootPart.Position, Vector3.new(Net.Position.X, HumanoidRootPart.Position.Y, Net.Position.Z))
										end
									end
								else
									vector3 = attribute
									HumanoidRootPart.CFrame = CFrame.new(attribute.X, attribute.Y + 1, attribute.Z)
									Net = v13:FindFirstChild("Net")

									if Net then
										HumanoidRootPart.CFrame = CFrame.new(HumanoidRootPart.Position, Vector3.new(Net.Position.X, HumanoidRootPart.Position.Y, Net.Position.Z))
									end
								end
							end
						else
							vector3 = Vector3.new()
						end
					end
				end
			end)
		end

		u5 = false
	end)
end

local t1 = {}

setmetatable(t1, {
	__call = function(p1, p2)
		_G.Config.AutoVolley = p2

		if p2 then
			v6()
		end
	end
})

return t1
