-- PLY UI; user-supplied GUI source, adapted for a local ModuleScript.
local t1 = {
	player = "rbxassetid://12120698352",
	web = "rbxassetid://137601480983962",
	bag = "rbxassetid://8601111810",
	shop = "rbxassetid://4985385964",
	cart = "rbxassetid://128874923961846",
	plug = "rbxassetid://137601480983962",
	settings = "rbxassetid://70386228443175",
	loop = "rbxassetid://122032243989747",
	gps = "rbxassetid://17824309485",
	compas = "rbxassetid://125300760963399",
	gamepad = "rbxassetid://84173963561612",
	boss = "rbxassetid://13132186360",
	scroll = "rbxassetid://114127804740858",
	menu = "rbxassetid://6340513838",
	crosshair = "rbxassetid://12614416478",
	user = "rbxassetid://108483430622128",
	stat = "rbxassetid://12094445329",
	eyes = "rbxassetid://14321059114",
	sword = "rbxassetid://82472368671405",
	star = "rbxassetid://107005941750079",
	skeleton = "rbxassetid://17313330026",
	payment = "rbxassetid://18747025078",
	scan = "rbxassetid://109869955247116",
	alert = "rbxassetid://73186275216515",
	question = "rbxassetid://17510196486",
	idea = "rbxassetid://16833255748",
	strom = "rbxassetid://13321880293",
	dcs = "rbxassetid://15310731934",
	start = "rbxassetid://108886429866687",
	next = "rbxassetid://12662718374",
	rod = "rbxassetid://103247953194129",
	fish = "rbxassetid://97167558235554",
	mouse = "rbxassetid://10088146947"
}
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local mouse = game:GetService("Players").LocalPlayer:GetMouse()
local player=game:GetService("Players").LocalPlayer
local guiRoot=assert(player:WaitForChild("PlayerGui",5),"PlayerGui unavailable")
local TextService = game:GetService("TextService")
local ViewportSize = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(800,600)

local function v18()
	return UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled and not UserInputService.MouseEnabled
end

local v19 = v18()

local function v20(p3, p4)
	local v21 = p3 / ViewportSize.X
	local v22 = p4 / ViewportSize.Y

	if v19 then
		if v21 > 0.5 then
			v21 = 0.5
		end

		if v22 > 0.3 then
			v22 = 0.3
		end
	end

	return UDim2.new(v21, 0, v22, 0)
end
local function v23(p5, p6, watch)
	local function v24(p7, p8)
		local u25
		local u26
		local Position
		local Position2

		local function v29(p9)
			local v30 = p9.Position - Position

			p8.Position = UDim2.new(Position2.X.Scale, Position2.X.Offset + v30.X, Position2.Y.Scale, Position2.Y.Offset + v30.Y)
		end

		p7.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				u25 = true
				Position = input.Position
				Position2 = p8.Position
				input.Changed:Connect(function()
					if input.UserInputState == Enum.UserInputState.End then
						u25 = false
					end
				end)
			end
		end)
		p7.InputChanged:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
				u26 = input
			end
		end)
		watch(UserInputService.InputChanged,function(input)
			if input == u26 then
				if u25 then
					v29(input)
				end
			end
		end)
	end
	local function v31(p10)
		local u32
		local u33
		local Position
		local Size
		local n1, n2, n3, n4

		if v19 then
			n1 = 350
			n2 = 230
			n3 = 470
			n4 = 270
		else
			n1 = 350
			n2 = 230
			n3 = 586
			n4 = 364
		end

		p10.Size = UDim2.new(0, n3, 0, n4)

		local Frame = Instance.new("Frame")

		Frame.AnchorPoint = Vector2.new(1, 1)
		Frame.BackgroundTransparency = 1
		Frame.Size = UDim2.new(0, 40, 0, 40)
		Frame.Position = UDim2.new(1, 20, 1, 20)
		Frame.Name = "changesizeobject"
		Frame.Parent = p10

		local function v41(p11)
			local v42 = p11.Position - Position
			local v43 = Size.Y.Offset + v42.Y
			local v44 = math.max(Size.X.Offset + v42.X, n1)
			local v45 = math.max(v43, n2)

			TweenService:Create(p10, TweenInfo.new(0.2), {
				Size = UDim2.new(0, v44, 0, v45)
			}):Play()
		end

		Frame.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				u32 = true
				Position = input.Position
				Size = p10.Size
				input.Changed:Connect(function()
					if input.UserInputState == Enum.UserInputState.End then
						u32 = false
					end
				end)
			end
		end)
		Frame.InputChanged:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseMovement then
				u33 = input

				return
			elseif input.UserInputType == Enum.UserInputType.Touch then
				u33 = input
			end
		end)
		watch(UserInputService.InputChanged,function(input)
			if input == u33 then
				if u32 then
					v41(input)
				end
			end
		end)
	end

	v31(p6)
	v24(p5, p6)
end

local CircleClick = function(p12, p13, p14)
	spawn(function()
        if not p12.Parent then return end
		p12.ClipsDescendants = true

		local ImageLabel = Instance.new("ImageLabel")

		ImageLabel.Image = "rbxassetid://266543268"
		ImageLabel.ImageColor3 = Color3.fromRGB(80, 80, 80)
		ImageLabel.ImageTransparency = 0.89999997615814209
		ImageLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		ImageLabel.BackgroundTransparency = 1
		ImageLabel.ZIndex = 10
		ImageLabel.Name = "Circle"
		ImageLabel.Parent = p12
		ImageLabel.Position = UDim2.new(0, p13 - ImageLabel.AbsolutePosition.X, 0, p14 - ImageLabel.AbsolutePosition.Y)

		local n5 = 0

		if p12.AbsoluteSize.Y < p12.AbsoluteSize.X then
			n5 = p12.AbsoluteSize.X * 1.5
		elseif p12.AbsoluteSize.X < p12.AbsoluteSize.Y then
			n5 = p12.AbsoluteSize.Y * 1.5
		elseif p12.AbsoluteSize.X == p12.AbsoluteSize.Y then
			n5 = p12.AbsoluteSize.X * 1.5
		end

		ImageLabel:TweenSizeAndPosition(UDim2.new(0, n5, 0, n5), UDim2.new(0.5, -n5 / 2, 0.5, -n5 / 2), "Out", "Quad", 0.5, false, nil)

		for i = 1, 10 do
            if not ImageLabel.Parent then return end
			ImageLabel.ImageTransparency = ImageLabel.ImageTransparency + 0.01
			wait(0.05)
		end

		ImageLabel:Destroy()
	end)
end

local t2 = {
	MakeNotify = function(p15, p16)
		local v50 = p16 or {}

		v50.Title = v50.Title or "PLY"
		v50.Description = v50.Description or "Notification"
		v50.Content = v50.Content or "Content"
		v50.Color = v50.Color or Color3.fromRGB(176, 110, 243)
		v50.Time = v50.Time or 0.5
		v50.Delay = v50.Delay or 5

		local t3 = {}

		spawn(function()
			if not guiRoot:FindFirstChild("PLYNotifyGui") then
				local ScreenGui = Instance.new("ScreenGui")

				ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
				ScreenGui.Name = "PLYNotifyGui"
                ScreenGui.ResetOnSpawn=false
				ScreenGui.Parent = guiRoot
			end

			if not guiRoot.PLYNotifyGui:FindFirstChild("NotifyLayout") then
				local Frame = Instance.new("Frame")

				Frame.AnchorPoint = Vector2.new(1, 1)
				Frame.BackgroundTransparency = 1
				Frame.BorderSizePixel = 0
				Frame.Position = UDim2.new(1, -20, 1, -20)
				Frame.Size = UDim2.new(0, 330, 1, 0)
				Frame.Name = "NotifyLayout"
				Frame.Parent = guiRoot.PLYNotifyGui

				local n6 = 0

				guiRoot.PLYNotifyGui.NotifyLayout.ChildRemoved:Connect(function()
					n6 = 0

					for _, v in ipairs(guiRoot.PLYNotifyGui.NotifyLayout:GetChildren()) do
						TweenService:Create(v, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
							Position = UDim2.new(0, 0, 1, -((v.Size.Y.Offset + 10) * n6))
						}):Play()
						n6 = n6 + 1
					end
				end)
			end

			local n7 = 0

			for _, v in ipairs(guiRoot.PLYNotifyGui.NotifyLayout:GetChildren()) do
				n7 = -v.Position.Y.Offset + v.Size.Y.Offset + 10
			end

			local Frame = Instance.new("Frame")
			local Frame2 = Instance.new("Frame")
			local UICorner = Instance.new("UICorner")
			local UIStroke = Instance.new("UIStroke")
			local Frame3 = Instance.new("Frame")
			local UICorner2 = Instance.new("UICorner")
			local ImageLabel = Instance.new("ImageLabel")
			local Frame4 = Instance.new("Frame")
			local Frame5 = Instance.new("Frame")
			local TextLabel = Instance.new("TextLabel")
			local TextLabel2 = Instance.new("TextLabel")
			local TextButton = Instance.new("TextButton")
			local ImageLabel2 = Instance.new("ImageLabel")
			local TextLabel3 = Instance.new("TextLabel")

			Frame.BackgroundTransparency = 1
			Frame.BorderSizePixel = 0
			Frame.Size = UDim2.new(1, 0, 0, 64)
			Frame.Name = "NotifyFrame"
			Frame.AnchorPoint = Vector2.new(0, 1)
			Frame.Position = UDim2.new(0, 0, 1, -n7)
			Frame.Parent = guiRoot.PLYNotifyGui.NotifyLayout
			Frame2.BackgroundColor3 = Color3.fromRGB(26, 27, 32)
			Frame2.BorderSizePixel = 0
			Frame2.Position = UDim2.new(0, 400, 0, 0)
			Frame2.Size = UDim2.new(1, 0, 1, 0)
			Frame2.Name = "NotifyFrameReal"
			Frame2.Parent = Frame
			UICorner.CornerRadius = UDim.new(0, 10)
			UICorner.Parent = Frame2
			UIStroke.Color = Color3.fromRGB(255, 255, 255)
			UIStroke.Transparency = 0.88
			UIStroke.Thickness = 0.5
			UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			UIStroke.Parent = Frame2
			Frame3.BackgroundColor3 = Color3.fromRGB(176, 110, 243)
			Frame3.BackgroundTransparency = 0.85
			Frame3.BorderSizePixel = 0
			Frame3.Position = UDim2.new(0, 10, 0.5, 0)
			Frame3.AnchorPoint = Vector2.new(0, 0.5)
			Frame3.Size = UDim2.new(0, 34, 0, 34)
			Frame3.Name = "IconBox"
			Frame3.Parent = Frame2
			UICorner2.CornerRadius = UDim.new(0, 8)
			UICorner2.Parent = Frame3
			ImageLabel.Image = "rbxassetid://99236135648613"
			ImageLabel.BackgroundTransparency = 1
			ImageLabel.BorderSizePixel = 0
			ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
			ImageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
			ImageLabel.Size = UDim2.new(0.78, 0, 0.78, 0)
			ImageLabel.ScaleType = Enum.ScaleType.Fit
			ImageLabel.ImageColor3 = Color3.fromRGB(176, 110, 243)
			ImageLabel.Parent = Frame3
			Frame4.BackgroundTransparency = 1
			Frame4.BorderSizePixel = 0
			Frame4.Position = UDim2.new(0, 54, 0, 0)
			Frame4.Size = UDim2.new(1, -64, 1, 0)
			Frame4.Name = "ContentFrame"
			Frame4.Parent = Frame2
			Frame5.BackgroundTransparency = 1
			Frame5.BorderSizePixel = 0
			Frame5.Size = UDim2.new(1, 0, 0, 28)
			Frame5.Position = UDim2.new(0, 0, 0, 8)
			Frame5.Name = "TopRow"
			Frame5.Parent = Frame4
			TextLabel.Font = Enum.Font.GothamBold
			TextLabel.Text = v50.Title
			TextLabel.TextColor3 = Color3.fromRGB(232, 232, 240)
			TextLabel.TextSize = 13
			TextLabel.TextXAlignment = Enum.TextXAlignment.Left
			TextLabel.BackgroundTransparency = 1
			TextLabel.Size = UDim2.new(0, 0, 1, 0)
			TextLabel.AutomaticSize = Enum.AutomaticSize.X
			TextLabel.Parent = Frame5
			TextLabel.Position = UDim2.new(0, 0, 0, 0)
			TextLabel2.Font = Enum.Font.GothamMedium
			TextLabel2.Text = v50.Description
			TextLabel2.TextColor3 = v50.Color
			TextLabel2.TextSize = 12
			TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
			TextLabel2.BackgroundTransparency = 1
			TextLabel2.Size = UDim2.new(1, 0, 1, 0)
			TextLabel2.Position = UDim2.new(0, TextLabel.TextBounds.X + 6, 0, 0)
			TextLabel2.Parent = Frame5
			TextButton.Text = ""
			TextButton.AnchorPoint = Vector2.new(1, 0.5)
			TextButton.BackgroundTransparency = 1
			TextButton.Position = UDim2.new(1, 10, 0.5, 0)
			TextButton.Size = UDim2.new(0, 22, 0, 22)
			TextButton.Name = "CloseBtn"
			TextButton.Parent = Frame5
			ImageLabel2.Image = "rbxassetid://9886659671"
			ImageLabel2.ImageColor3 = Color3.fromRGB(130, 130, 140)
			ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5)
			ImageLabel2.BackgroundTransparency = 1
			ImageLabel2.Position = UDim2.new(0.5, 0, 0.5, 0)
			ImageLabel2.Size = UDim2.new(0.65, 0, 0.65, 0)
			ImageLabel2.Parent = TextButton
			TextLabel3.Font = Enum.Font.Gotham
			TextLabel3.Text = v50.Content
			TextLabel3.TextColor3 = Color3.fromRGB(160, 160, 175)
			TextLabel3.TextSize = 12
			TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
			TextLabel3.TextYAlignment = Enum.TextYAlignment.Top
			TextLabel3.BackgroundTransparency = 1
			TextLabel3.TextWrapped = true
			TextLabel3.Position = UDim2.new(0, 0, 0, 28)
			TextLabel3.Size = UDim2.new(1, 0, 0, 14)
			TextLabel3.Parent = Frame4
			TextLabel3.Size = UDim2.new(1, 0, 0, 14 + 14 * (TextLabel3.TextBounds.X // math.max(1,TextLabel3.AbsoluteSize.X)))

			local v74 = TextLabel3.AbsoluteSize.Y + 28 + 16

			if v74 < 60 then
				v74 = 60
			end

			Frame.Size = UDim2.new(1, 0, 0, v74)

			local u75 = false

			t3.Close = function()
				if u75 then
					return false
				end

				u75 = true
				TweenService:Create(Frame2, TweenInfo.new(tonumber(v50.Time), Enum.EasingStyle.Quint, Enum.EasingDirection.In), {
					Position = UDim2.new(0, 400, 0, 0)
				}):Play()
				task.wait(tonumber(v50.Time) / 1.2)
				Frame:Destroy()
			end
			TextButton.Activated:Connect(function()
				t3:Close()
			end)
			TweenService:Create(Frame2, TweenInfo.new(tonumber(v50.Time), Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
				Position = UDim2.new(0, 0, 0, 0)
			}):Play()
			task.wait(tonumber(v50.Delay))
			t3:Close()
		end)

		return t3
	end
}

local notif = function(p17, p18, p19, p20, p21)
	return t2:MakeNotify({
		Title = p20 or "PLY",
		Description = p21 or "Notification",
		Content = p17 or "Content",
		Color = p19 or Color3.fromRGB(232, 145, 234),
		Delay = p18 or 4
	})
end
t2.Window = function(p22, p23)
	local v76 = p23 or {}
    local ConfigData, Elements = {}, {}
    local connections,owned,sectionExpanders = {},{},{}
    local closed=false
    local function watch(signal,callback)
        local c=signal:Connect(function(...)
            if not closed then callback(...) end
        end)
        connections[#connections+1]=c
        return c
    end
    local function own(obj)
        owned[#owned+1]=obj
        return obj
    end

	v76.Title = v76.Title or "PLY"
	v76.Footer = v76.Footer or "Local"
	v76.Color = v76.Color or Color3.fromRGB(255, 0, 255)
	v76["Tab Width"] = v76["Tab Width"] or 120
	v76.Version = v76.Version or 1
	v76.Icon = v76.Icon or "rbxassetid://6340513838"
	v76.Image = v76.Image or "6340513838"

	local ScreenGui = Instance.new("ScreenGui")
	local Frame = Instance.new("Frame")
	local ImageLabel = Instance.new("ImageLabel")
	local Frame2 = Instance.new("Frame")
	local UICorner = Instance.new("UICorner")
	local Frame3 = Instance.new("Frame")
	local TextLabel = Instance.new("TextLabel")
	local UICorner2 = Instance.new("UICorner")
	local TextLabel2 = Instance.new("TextLabel")
	local ImageLabel2 = Instance.new("ImageLabel")
	local TextButton = Instance.new("TextButton")
	local ImageLabel3 = Instance.new("ImageLabel")
	local TextButton2 = Instance.new("TextButton")
	local ImageLabel4 = Instance.new("ImageLabel")
	local Frame4 = Instance.new("Frame")
	local UICorner3 = Instance.new("UICorner")
	local Frame5 = Instance.new("Frame")
	local Frame6 = Instance.new("Frame")
	local UICorner4 = Instance.new("UICorner")
	local TextLabel3 = Instance.new("TextLabel")
	local Frame7 = Instance.new("Frame")
	local Folder = Instance.new("Frame")
	local UIPageLayout = Instance.new("UIPageLayout")
	local UIStroke = Instance.new("UIStroke")

	ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	ScreenGui.Name = "PLYDashboard"
	ScreenGui.ResetOnSpawn = false
	ScreenGui.Parent = guiRoot
    ScreenGui.Destroying:Connect(function()
        if closed then return end
        closed=true
        for _,c in ipairs(connections) do c:Disconnect() end
        for _,obj in ipairs(owned) do if obj.Parent then obj:Destroy() end end
        connections,owned={},{}
    end)
	Frame.BackgroundTransparency = 1
	Frame.BorderSizePixel = 0
	Frame.AnchorPoint = Vector2.new(0.5, 0.5)
	Frame.Position = UDim2.new(0.5, 0, 0.5, 0)

	if v19 then
		Frame.Size = v20(470, 270)
	else
		Frame.Size = v20(640, 400)
	end

	Frame.ZIndex = 0
	Frame.Name = "DropShadowHolder"
	Frame.Parent = ScreenGui
	ImageLabel.Image = "rbxassetid://6015897843"
	ImageLabel.ImageColor3 = Color3.fromRGB(15, 15, 15)
	ImageLabel.ImageTransparency = 1
	ImageLabel.ScaleType = Enum.ScaleType.Slice
	ImageLabel.SliceCenter = Rect.new(49, 49, 450, 450)
	ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
	ImageLabel.BackgroundTransparency = 1
	ImageLabel.BorderSizePixel = 0
	ImageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
	ImageLabel.Size = UDim2.new(1, 47, 1, 47)
	ImageLabel.ZIndex = 0
	ImageLabel.Name = "DropShadow"
	ImageLabel.Parent = Frame

	if v76.Theme then
		Frame2:Destroy()
		Frame2 = Instance.new("ImageLabel")
		Frame2.Image = "rbxassetid://" .. v76.Theme
		Frame2.ScaleType = Enum.ScaleType.Crop
		Frame2.BackgroundTransparency = 1
		Frame2.ImageTransparency = v76.ThemeTransparency or 0.15
	else
		Frame2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
		Frame2.BackgroundTransparency = 0.15
	end

	Frame2.AnchorPoint = Vector2.new(0.5, 0.5)
	Frame2.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Frame2.BorderSizePixel = 0
	Frame2.Position = UDim2.new(0.5, 0, 0.5, 0)
	Frame2.Size = UDim2.new(1, -47, 1, -47)
	Frame2.Name = "Main"
	Frame2.Parent = ImageLabel
	UIStroke.Thickness = 1.2
	UIStroke.Color = Color3.fromRGB(189, 162, 241)
	UIStroke.Transparency = 0.6
	UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	UIStroke.Parent = Frame2
	UICorner.Parent = Frame2
	Frame3.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	Frame3.BackgroundTransparency = 0.99900001287460327
	Frame3.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Frame3.BorderSizePixel = 0
	Frame3.Size = UDim2.new(1, 0, 0, 38)
	Frame3.Name = "Top"
	Frame3.Active = true
	Frame3.Parent = Frame2
	ImageLabel2.Name = "TitleIcon"
	ImageLabel2.Parent = Frame3
	ImageLabel2.BackgroundTransparency = 1
	ImageLabel2.BorderSizePixel = 0
	ImageLabel2.AnchorPoint = Vector2.new(0, 0.5)
	ImageLabel2.Position = UDim2.new(0, 10, 0.5, 0)
	ImageLabel2.Size = UDim2.new(0, 20, 0, 20)
	ImageLabel2.Image = v76.Icon

	local Frame8 = Instance.new("Frame")

	Frame8.Name = "ImageWrapper"
	Frame8.Parent = Frame2
	Frame8.BackgroundTransparency = 1
	Frame8.Size = UDim2.new(1, 0, 1, 0)
	Frame8.Position = UDim2.new(0, 0, 0, 0)
	Frame8.ZIndex = 0
	Frame8.ClipsDescendants = true

	local ImageLabel5 = Instance.new("ImageLabel")

	ImageLabel5.Name = "ThemeImage"
	ImageLabel5.Parent = Frame8
	ImageLabel5.BackgroundTransparency = 1
	ImageLabel5.AnchorPoint = Vector2.new(1, 1)
	ImageLabel5.Position = UDim2.new(1, 0, 1, 0)
	ImageLabel5.Size = UDim2.new(0.65, 0, 0.95, 0)
	ImageLabel5.ZIndex = 1
	ImageLabel5.Image = "rbxassetid://99142076352082"
	ImageLabel5.ImageTransparency = 0.15
	ImageLabel5.ScaleType = Enum.ScaleType.Crop

	local UIGradient = Instance.new("UIGradient")

	UIGradient.Rotation = 45
	UIGradient.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.6, 0.8),
		NumberSequenceKeypoint.new(1, 0)
	})
	UIGradient.Parent = ImageLabel5

	local Frame9 = Instance.new("Frame")

	Frame9.Name = "TitleRow"
	Frame9.BackgroundTransparency = 1
	Frame9.BorderSizePixel = 0
	Frame9.AnchorPoint = Vector2.new(0, 0.5)
	Frame9.Position = UDim2.new(0, 35, 0.5, 0)
	Frame9.Size = UDim2.new(1, -145, 0, 20)
	Frame9.AutomaticSize = Enum.AutomaticSize.X
	Frame9.ClipsDescendants = false
	Frame9.Parent = Frame3

	local UIListLayout = Instance.new("UIListLayout")

	UIListLayout.FillDirection = Enum.FillDirection.Horizontal
	UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
	UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
	UIListLayout.Padding = UDim.new(0, 6)
	UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout.Parent = Frame9
	TextLabel.Font = Enum.Font.GothamBold
	TextLabel.Text = v76.Title
	TextLabel.TextColor3 = v76.Color
	TextLabel.TextSize = 14
	TextLabel.TextXAlignment = Enum.TextXAlignment.Left
	TextLabel.BackgroundTransparency = 1
	TextLabel.BorderSizePixel = 0
	TextLabel.Size = UDim2.new(0, 0, 1, 0)
	TextLabel.AutomaticSize = Enum.AutomaticSize.X
	TextLabel.LayoutOrder = 0
	TextLabel.Parent = Frame9
	UICorner2.Parent = Frame3

	local TextLabel4 = Instance.new("TextLabel")

	TextLabel4.Name = "TitleSep"
	TextLabel4.Visible = v76.Footer ~= ""
	TextLabel4.Text = "|"
	TextLabel4.Font = Enum.Font.Gotham
	TextLabel4.TextSize = 12
	TextLabel4.TextColor3 = Color3.fromRGB(120, 100, 150)
	TextLabel4.BackgroundTransparency = 1
	TextLabel4.BorderSizePixel = 0
	TextLabel4.Size = UDim2.new(0, 8, 1, 0)
	TextLabel4.AutomaticSize = Enum.AutomaticSize.X
	TextLabel4.LayoutOrder = 1
	TextLabel4.Parent = Frame9
	TextLabel2.Font = Enum.Font.Gotham
	TextLabel2.Name = "TitleFooter"
	TextLabel2.Text = v76.Footer
	TextLabel2.Visible = v76.Footer ~= ""
	TextLabel2.TextColor3 = Color3.fromRGB(160, 140, 190)
	TextLabel2.TextSize = 12
	TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
	TextLabel2.BackgroundTransparency = 1
	TextLabel2.BorderSizePixel = 0
	TextLabel2.Size = UDim2.new(0, 0, 1, 0)
	TextLabel2.AutomaticSize = Enum.AutomaticSize.X
	TextLabel2.LayoutOrder = 2
	TextLabel2.Parent = Frame9
	TextButton.Font = Enum.Font.SourceSans
	TextButton.Text = ""
	TextButton.TextColor3 = Color3.fromRGB(0, 0, 0)
	TextButton.TextSize = 14
	TextButton.AnchorPoint = Vector2.new(1, 0.5)
	TextButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	TextButton.BackgroundTransparency = 0.99900001287460327
	TextButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
	TextButton.BorderSizePixel = 0
	TextButton.Position = UDim2.new(1, -8, 0.5, 0)
	TextButton.Size = UDim2.new(0, 25, 0, 25)
	TextButton.Name = "Close"
	TextButton.Parent = Frame3
	ImageLabel3.Image = "rbxassetid://9886659671"
	ImageLabel3.AnchorPoint = Vector2.new(0.5, 0.5)
	ImageLabel3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ImageLabel3.BackgroundTransparency = 0.99900001287460327
	ImageLabel3.BorderColor3 = Color3.fromRGB(0, 0, 0)
	ImageLabel3.BorderSizePixel = 0
	ImageLabel3.Position = UDim2.new(0.49, 0, 0.5, 0)
	ImageLabel3.Size = UDim2.new(1, -8, 1, -8)
	ImageLabel3.Parent = TextButton
	TextButton2.Font = Enum.Font.SourceSans
	TextButton2.Text = ""
	TextButton2.TextColor3 = Color3.fromRGB(0, 0, 0)
	TextButton2.TextSize = 14
	TextButton2.AnchorPoint = Vector2.new(1, 0.5)
	TextButton2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	TextButton2.BackgroundTransparency = 0.99900001287460327
	TextButton2.BorderColor3 = Color3.fromRGB(0, 0, 0)
	TextButton2.BorderSizePixel = 0
	TextButton2.Position = UDim2.new(1, -38, 0.5, 0)
	TextButton2.Size = UDim2.new(0, 25, 0, 25)
	TextButton2.Name = "Min"
	TextButton2.Parent = Frame3
	ImageLabel4.Image = "rbxassetid://9886659276"
	ImageLabel4.AnchorPoint = Vector2.new(0.5, 0.5)
	ImageLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ImageLabel4.BackgroundTransparency = 0.99900001287460327
	ImageLabel4.ImageTransparency = 0.2
	ImageLabel4.BorderColor3 = Color3.fromRGB(0, 0, 0)
	ImageLabel4.BorderSizePixel = 0
	ImageLabel4.Position = UDim2.new(0.5, 0, 0.5, 0)
	ImageLabel4.Size = UDim2.new(1, -9, 1, -9)
	ImageLabel4.Parent = TextButton2
	Frame4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Frame4.BackgroundTransparency = 0.99900001287460327
	Frame4.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Frame4.BorderSizePixel = 0
	Frame4.Position = UDim2.new(0, 9, 0, 50)
	Frame4.Size = UDim2.new(0, v76["Tab Width"], 1, -59)
	Frame4.Name = "LayersTab"
	Frame4.Parent = Frame2
	UICorner3.CornerRadius = UDim.new(0, 2)
	UICorner3.Parent = Frame4
	Frame5.AnchorPoint = Vector2.new(0.5, 0)
	Frame5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Frame5.BackgroundTransparency = 0.85
	Frame5.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Frame5.BorderSizePixel = 0
	Frame5.Position = UDim2.new(0.5, 0, 0, 38)
	Frame5.Size = UDim2.new(1, 0, 0, 1)
	Frame5.Name = "DecideFrame"
	Frame5.Parent = Frame2
	Frame6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Frame6.BackgroundTransparency = 0.99900001287460327
	Frame6.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Frame6.BorderSizePixel = 0
	Frame6.Position = UDim2.new(0, v76["Tab Width"] + 18, 0, 50)
	Frame6.Size = UDim2.new(1, -(v76["Tab Width"] + 9 + 18), 1, -59)
	Frame6.Name = "Layers"
	Frame6.Parent = Frame2
	UICorner4.CornerRadius = UDim.new(0, 2)
	UICorner4.Parent = Frame6
	TextLabel3.Visible = false
	TextLabel3.Size = UDim2.new(1, 0, 0, 0)
	TextLabel3.Name = "NameTab"
	TextLabel3.Parent = Frame6
	Frame7.AnchorPoint = Vector2.new(0, 0)
	Frame7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Frame7.BackgroundTransparency = 0.99900001287460327
	Frame7.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Frame7.BorderSizePixel = 0
	Frame7.ClipsDescendants = true
	Frame7.Position = UDim2.new(0, 0, 0, 0)
	Frame7.Size = UDim2.new(1, 0, 1, 0)
	Frame7.Name = "LayersReal"
	Frame7.Parent = Frame6
	Folder.Name = "LayersFolder"
	Folder.BackgroundTransparency=1
	Folder.Size=UDim2.fromScale(1,1)
	Folder.ClipsDescendants=true
	Folder.Parent = Frame7

	local Frame10 = Instance.new("Frame")

	Frame10.Name = "TabSwitchOverlay"
	Frame10.Size = UDim2.new(1, 0, 1, 0)
	Frame10.Position = UDim2.new(0, 0, 0, 0)
	Frame10.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
	Frame10.BackgroundTransparency = 1
	Frame10.BorderSizePixel = 0
	Frame10.ZIndex = 50
	Frame10.Parent = Frame7
	UIPageLayout.SortOrder = Enum.SortOrder.LayoutOrder
	UIPageLayout.Name = "LayersPageLayout"
	UIPageLayout.Parent = Folder
	UIPageLayout.TweenTime = 0
	UIPageLayout.EasingDirection = Enum.EasingDirection.InOut
	UIPageLayout.EasingStyle = Enum.EasingStyle.Quad

	local Frame11 = Instance.new("Frame")

	Frame11.Name = "PlayerFooter"
	Frame11.AnchorPoint = Vector2.new(0, 1)
	Frame11.BackgroundTransparency = 1
	Frame11.BorderSizePixel = 0
	Frame11.Position = UDim2.new(0, 3, 1, -3)
	Frame11.Size = UDim2.new(1, -18, 0, 40)
	Frame11.Parent = Frame4
	Frame11.ZIndex = 100

	local ImageLabel6 = Instance.new("ImageLabel")

	ImageLabel6.Name = "PlayerAvatar"
	ImageLabel6.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
	ImageLabel6.BackgroundTransparency = 0.2
	ImageLabel6.BorderSizePixel = 0
	ImageLabel6.AnchorPoint = Vector2.new(0, 0.5)
	ImageLabel6.Position = UDim2.new(0, 0, 0.5, 2)
	ImageLabel6.Size = UDim2.new(0, 26, 0, 26)
	ImageLabel6.Image = "rbxthumb://type=AvatarHeadShot&id=" .. game.Players.LocalPlayer.UserId .. "&w=150&h=150"
	ImageLabel6.Parent = Frame11

	local UICorner5 = Instance.new("UICorner")

	UICorner5.CornerRadius = UDim.new(1, 0)
	UICorner5.Parent = ImageLabel6

	local UIStroke2 = Instance.new("UIStroke")

	UIStroke2.Color = v76.Color
	UIStroke2.Thickness = 1.2
	UIStroke2.Transparency = 0.5
	UIStroke2.Parent = ImageLabel6

	local TextLabel5 = Instance.new("TextLabel")

	TextLabel5.Name = "PlayerName"
	TextLabel5.Font = Enum.Font.GothamBold

	local Name = game.Players.LocalPlayer.Name
	local v115 = Name

	if #Name > 3 then
		v115 = string.sub(Name, 1, 3) .. "***"
	end

	TextLabel5.Text = "Welcome, " .. v115
	TextLabel5.TextColor3 = Color3.fromRGB(180, 180, 180)
	TextLabel5.TextSize = 11
	TextLabel5.TextXAlignment = Enum.TextXAlignment.Left
	TextLabel5.BackgroundTransparency = 1
	TextLabel5.Position = UDim2.new(0, 38, 0, 0)
	TextLabel5.Size = UDim2.new(1, -38, 1, 0)
	TextLabel5.TextTruncate = Enum.TextTruncate.None
	TextLabel5.Parent = Frame11

	local ScrollingFrame = Instance.new("ScrollingFrame")
	local UIListLayout2 = Instance.new("UIListLayout")
	local Frame12 = Instance.new("Frame")

	Frame12.Name = "SearchBarFrame"
	Frame12.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Frame12.BackgroundTransparency = 0.93
	Frame12.BorderSizePixel = 0
	Frame12.Position = UDim2.new(0, 4, 0, 3)
	Frame12.Size = UDim2.new(1, -8, 0, 26)
	Frame12.Parent = Frame4

	local UICorner6 = Instance.new("UICorner")

	UICorner6.CornerRadius = UDim.new(0, 6)
	UICorner6.Parent = Frame12

	local UIStroke3 = Instance.new("UIStroke")

	UIStroke3.Color = v76.Color
	UIStroke3.Thickness = 1
	UIStroke3.Transparency = 0.7
	UIStroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	UIStroke3.Parent = Frame12

	local ImageLabel7 = Instance.new("ImageLabel")

	ImageLabel7.Image = "rbxassetid://109869955247116"
	ImageLabel7.ImageColor3 = v76.Color
	ImageLabel7.ImageTransparency = 0.3
	ImageLabel7.BackgroundTransparency = 1
	ImageLabel7.AnchorPoint = Vector2.new(0, 0.5)
	ImageLabel7.Position = UDim2.new(0, 7, 0.5, 0)
	ImageLabel7.Size = UDim2.new(0, 13, 0, 13)
	ImageLabel7.Parent = Frame12

	local TextBox = Instance.new("TextBox")

	TextBox.PlaceholderText = "Search..."
	TextBox.PlaceholderColor3 = Color3.fromRGB(120, 120, 120)
	TextBox.Text = ""
	TextBox.Font = Enum.Font.GothamBold
	TextBox.TextSize = 11
	TextBox.TextColor3 = Color3.fromRGB(220, 220, 220)
	TextBox.BackgroundTransparency = 1
	TextBox.TextXAlignment = Enum.TextXAlignment.Left
	TextBox.ClearTextOnFocus = false
	TextBox.Position = UDim2.new(0, 24, 0, 0)
	TextBox.Size = UDim2.new(1, -30, 1, 0)
	TextBox.Parent = Frame12
	TextBox.Focused:Connect(function()
		TweenService:Create(UIStroke3, TweenInfo.new(0.2), {
			Transparency = 0
		}):Play()
		TweenService:Create(Frame12, TweenInfo.new(0.2), {
			BackgroundTransparency = 0.85
		}):Play()
	end)
	TextBox.FocusLost:Connect(function()
		TweenService:Create(UIStroke3, TweenInfo.new(0.2), {
			Transparency = 0.7
		}):Play()
		TweenService:Create(Frame12, TweenInfo.new(0.2), {
			BackgroundTransparency = 0.93
		}):Play()
	end)

	local function v123(p24)
        for _,child in pairs(ScrollingFrame:GetChildren()) do
            if child:IsA("Frame") and child.LayoutOrder==p24 then
                local name=child:FindFirstChild("TabName")
                if name then return name.Text end
            end
        end

		return "Unknown"
	end

	TextBox:GetPropertyChangedSignal("Text"):Connect(function()
		local v127 = string.lower(TextBox.Text)
		local SearchDropdown = Frame4:FindFirstChild("SearchDropdown")

		if SearchDropdown then
			SearchDropdown:Destroy()
		end

		if v127 == "" then
			return
		end

		local ScrollingFrame2 = Instance.new("ScrollingFrame")

		ScrollingFrame2.Name = "SearchDropdown"
		ScrollingFrame2.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
		ScrollingFrame2.BackgroundTransparency = 0.05
		ScrollingFrame2.BorderSizePixel = 0
		ScrollingFrame2.Position = UDim2.new(0, 4, 0, 38)
		ScrollingFrame2.Size = UDim2.new(1, -8, 0, 0)
		ScrollingFrame2.ZIndex = 150
		ScrollingFrame2.ScrollBarThickness = 2
		ScrollingFrame2.ScrollBarImageColor3 = v76.Color
		ScrollingFrame2.ClipsDescendants = true
		ScrollingFrame2.Parent = Frame4
		Instance.new("UICorner", ScrollingFrame2).CornerRadius = UDim.new(0, 6)

		local UIStroke4 = Instance.new("UIStroke")

		UIStroke4.Color = Color3.fromRGB(60, 60, 70)
		UIStroke4.Thickness = 1
		UIStroke4.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		UIStroke4.Parent = ScrollingFrame2

		local UIListLayout3 = Instance.new("UIListLayout")

		UIListLayout3.Padding = UDim.new(0, 2)
		UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder
		UIListLayout3.Parent = ScrollingFrame2

		local UIPadding = Instance.new("UIPadding")

		UIPadding.PaddingTop = UDim.new(0, 4)
		UIPadding.PaddingBottom = UDim.new(0, 4)
		UIPadding.PaddingLeft = UDim.new(0, 4)
		UIPadding.PaddingRight = UDim.new(0, 4)
		UIPadding.Parent = ScrollingFrame2

		local n8 = 0

		for _, child in pairs(Folder:GetChildren()) do
			if child:IsA("ScrollingFrame") then
				local v136 = v123(child.LayoutOrder)

				for _, child2 in pairs(child:GetChildren()) do
					if child2.Name == "Section" then
						local s1 = "Unknown"
						local SectionRow = child2:FindFirstChild("SectionRow")

						if SectionRow and SectionRow:FindFirstChild("SectionTitle") then
							s1 = SectionRow.SectionTitle.Text
						end

						local SectionAdd = child2:FindFirstChild("SectionAdd")

						if SectionAdd then
							for _, child3 in pairs(SectionAdd:GetChildren()) do
								if (child3:IsA("Frame") or child3:IsA("TextButton")) and child3.Name ~= "SubSection" and child3.Name ~= "Divider" then
									local ToggleTitle = child3:FindFirstChild("ToggleTitle") or child3:FindFirstChild("SliderTitle") or child3:FindFirstChild("DropdownTitle") or child3:FindFirstChild("InputTitle") or child3:FindFirstChild("ParagraphTitle")

									if not ToggleTitle then
										for _, child4 in pairs(child3:GetChildren()) do
											if not child4:IsA("TextLabel") or child4.Text == "" then
												if child4:IsA("TextButton") and child4.Text ~= "" then
													ToggleTitle = child4

													break
												end
											else
												ToggleTitle = child4

												break
											end
										end
									end

									if ToggleTitle and string.find(string.lower(ToggleTitle.Text), v127, 1, true) then
										n8 = n8 + 1

										local TextButton3 = Instance.new("TextButton")

										TextButton3.Size = UDim2.new(1, 0, 0, 36)
										TextButton3.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
										TextButton3.BackgroundTransparency = 0.6
										TextButton3.Text = ""
										TextButton3.AutoButtonColor = false
										TextButton3.ZIndex = 151
										TextButton3.Parent = ScrollingFrame2
										Instance.new("UICorner", TextButton3).CornerRadius = UDim.new(0, 6)

										local Frame13 = Instance.new("Frame")

										Frame13.BackgroundColor3 = v76.Color
										Frame13.BorderSizePixel = 0
										Frame13.Size = UDim2.new(0, 2, 0, 20)
										Frame13.AnchorPoint = Vector2.new(0, 0.5)
										Frame13.Position = UDim2.new(0, 6, 0.5, 0)
										Frame13.ZIndex = 152
										Frame13.Parent = TextButton3
										Instance.new("UICorner", Frame13).CornerRadius = UDim.new(1, 0)

										local TextLabel6 = Instance.new("TextLabel")

										TextLabel6.Text = ToggleTitle.Text
										TextLabel6.Font = Enum.Font.GothamBold
										TextLabel6.TextSize = 11
										TextLabel6.TextColor3 = Color3.fromRGB(255, 255, 255)
										TextLabel6.BackgroundTransparency = 1
										TextLabel6.Position = UDim2.new(0, 14, 0, 4)
										TextLabel6.Size = UDim2.new(1, -20, 0, 14)
										TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
										TextLabel6.ZIndex = 152
										TextLabel6.Parent = TextButton3

										local TextLabel7 = Instance.new("TextLabel")

										TextLabel7.Text = v136 .. " • " .. s1
										TextLabel7.Font = Enum.Font.Gotham
										TextLabel7.TextSize = 9
										TextLabel7.TextColor3 = Color3.fromRGB(130, 130, 130)
										TextLabel7.BackgroundTransparency = 1
										TextLabel7.Position = UDim2.new(0, 14, 0, 20)
										TextLabel7.Size = UDim2.new(1, -20, 0, 12)
										TextLabel7.TextXAlignment = Enum.TextXAlignment.Left
										TextLabel7.ZIndex = 152
										TextLabel7.Parent = TextButton3
										TextButton3.MouseEnter:Connect(function()
											TweenService:Create(TextButton3, TweenInfo.new(0.2), {
												BackgroundTransparency = 0.2
											}):Play()
										end)
										TextButton3.MouseLeave:Connect(function()
											TweenService:Create(TextButton3, TweenInfo.new(0.2), {
												BackgroundTransparency = 0.6
											}):Play()
										end)
										TextButton3.MouseButton1Click:Connect(function()
											UIPageLayout:JumpToIndex(child.LayoutOrder)

											local ChooseFrame

											for _, child4 in pairs(ScrollingFrame:GetChildren()) do
												if child4.Name == "Tab" then
													if child4.LayoutOrder == child.LayoutOrder then
														TweenService:Create(child4, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.InOut), {
															BackgroundTransparency = 0.92
														}):Play()

														if not ChooseFrame then
															for _, child5 in pairs(ScrollingFrame:GetChildren()) do
																if child5:IsA("Frame") and child5:FindFirstChild("ChooseFrame") then
																	ChooseFrame = child5.ChooseFrame
																end
															end
														end

														if ChooseFrame then
															ChooseFrame.Parent = child4
															ChooseFrame.Position = UDim2.new(0, 0, 0, 5)
															ChooseFrame.Size = UDim2.new(0, 3, 0, 20)
														end
													else
														TweenService:Create(child4, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.InOut), {
															BackgroundTransparency = 0.999
														}):Play()
													end
												end
											end

											local n9 = 0

											for _, child4 in pairs(SectionAdd:GetChildren()) do
												if child4.Name ~= "UIListLayout" then
													n9 = n9 + child4.Size.Y.Offset + 3
												end
											end

											local SectionRow2 = child2:FindFirstChild("SectionRow")

											if SectionRow2 then
												local ArrowImg = SectionRow2:FindFirstChild("ArrowImg")
												local SectionTitle = SectionRow2:FindFirstChild("SectionTitle")

												if ArrowImg then
													ArrowImg.Rotation = 0
												end

												if SectionTitle then
													SectionTitle.TextColor3 = v76.Color
												end
											end

											if sectionExpanders[child2] then sectionExpanders[child2](false) end
											child2.Size = UDim2.new(1, 0, 0, 32 + n9)

											if SectionAdd then
												SectionAdd.Size = UDim2.new(1, 0, 0, n9)
											end

											ScrollingFrame2:Destroy()
											TextBox.Text = ""
											task.wait(0.1)
                                            if closed or not child3.Parent then return end

											local v162 = math.max(0, child3.AbsolutePosition.Y - child.AbsolutePosition.Y + child.CanvasPosition.Y - 80)

											TweenService:Create(child, TweenInfo.new(0.4, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
												CanvasPosition = Vector2.new(0, v162)
											}):Play()

											local UIStroke5 = Instance.new("UIStroke")

											UIStroke5.Color = v76.Color
											UIStroke5.Thickness = 1.5
											UIStroke5.Transparency = 1
											UIStroke5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
											UIStroke5.Parent = child3

											if not child3:FindFirstChildOfClass("UICorner") then
												local UICorner7 = Instance.new("UICorner")

												UICorner7.CornerRadius = UDim.new(0, 4)
												UICorner7.Parent = child3
											end

											TweenService:Create(UIStroke5, TweenInfo.new(0.2), {
												Transparency = 0
											}):Play()
											task.delay(3, function()
												if not closed and UIStroke5.Parent then
													local tween = TweenService:Create(UIStroke5, TweenInfo.new(0.5), {
														Transparency = 1
													})

													tween:Play()
													tween.Completed:Connect(function()
														UIStroke5:Destroy()
													end)
												end
											end)

											local BackgroundColor3 = child3.BackgroundColor3

											child3.BackgroundColor3 = v76.Color
											task.delay(1.5, function()
												if not closed and child3.Parent then
													local t5 = {
														BackgroundColor3 = BackgroundColor3
													}

													TweenService:Create(child3, TweenInfo.new(0.5), t5):Play()
												end
											end)
										end)
									end
								end
							end
						end
					end
				end
			end
		end

		if n8 > 0 then
			local v168 = n8 * 36 + (n8 - 1) * 2 + 8

			ScrollingFrame2.CanvasSize = UDim2.new(0, 0, 0, v168)
			ScrollingFrame2.Size = UDim2.new(1, -8, 0, math.min(v168, 220))
		else
			ScrollingFrame2:Destroy()
		end
	end)
	ScrollingFrame.Position = UDim2.new(0, 0, 0, 32)
	ScrollingFrame.Size = UDim2.new(1, 0, 1, -82)
	ScrollingFrame.CanvasSize = UDim2.new(0, 0, 1.10000002, 0)
	ScrollingFrame.ScrollBarImageColor3 = Color3.fromRGB(0, 0, 0)
	ScrollingFrame.ScrollBarThickness = 0
	ScrollingFrame.Active = true
	ScrollingFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ScrollingFrame.BackgroundTransparency = 0.99900001287460327
	ScrollingFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	ScrollingFrame.BorderSizePixel = 0
	ScrollingFrame.Name = "ScrollTab"
	ScrollingFrame.Parent = Frame4
	UIListLayout2.Padding = UDim.new(0, 2)
	UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout2.Parent = ScrollingFrame

	local function v169()
		local n10 = 0

		for _, v in ipairs(ScrollingFrame:GetChildren()) do
			if v.Name ~= "UIListLayout" then
				n10 = n10 + 3 + v.Size.Y.Offset
			end
		end

		ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, n10)
	end

	ScrollingFrame.ChildAdded:Connect(v169)
	ScrollingFrame.ChildRemoved:Connect(v169)

	local t4 = {
		DestroyGui = function()
			if guiRoot:FindFirstChild("PLYDashboard") then
				ScreenGui:Destroy()
			end
		end
	}

	TextButton2.Activated:Connect(function()
		CircleClick(TextButton2, mouse.X, mouse.Y)
		Frame.Visible = false
	end)
	TextButton.Activated:Connect(function()
		CircleClick(TextButton, mouse.X, mouse.Y)

		local Frame13 = Instance.new("Frame")

		Frame13.Size = UDim2.new(1, 0, 1, 0)
		Frame13.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
		Frame13.BackgroundTransparency = 0.3
		Frame13.ZIndex = 50
		Frame13.Parent = Frame

		local Frame14 = Instance.new("Frame")

		Frame14.Size = UDim2.new(0, 300, 0, 150)
		Frame14.Position = UDim2.new(0.5, -150, 0.5, -75)
		Frame14.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
		Frame14.BorderSizePixel = 0
		Frame14.ZIndex = 51
		Frame14.Parent = Frame13
		Instance.new("UICorner", Frame14).CornerRadius = UDim.new(0, 8)

		local Frame15 = Instance.new("Frame")

		Frame15.Size = UDim2.new(0, 310, 0, 160)
		Frame15.Position = UDim2.new(0.5, -155, 0.5, -80)
		Frame15.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		Frame15.BackgroundTransparency = 0.75
		Frame15.BorderSizePixel = 0
		Frame15.ZIndex = 50
		Frame15.Parent = Frame13
		Instance.new("UICorner", Frame15).CornerRadius = UDim.new(0, 10)

		local UIGradient2 = Instance.new("UIGradient")

		UIGradient2.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 191, 255)),
			ColorSequenceKeypoint.new(0.25, Color3.fromRGB(255, 255, 255)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 140, 255)),
			ColorSequenceKeypoint.new(0.75, Color3.fromRGB(255, 255, 255)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 191, 255))
		})
		UIGradient2.Rotation = 90
		UIGradient2.Parent = Frame15

		local TextLabel6 = Instance.new("TextLabel")

		TextLabel6.Size = UDim2.new(1, 0, 0, 40)
		TextLabel6.Position = UDim2.new(0, 0, 0, 4)
		TextLabel6.BackgroundTransparency = 1
		TextLabel6.Font = Enum.Font.GothamBold
		TextLabel6.Text = "PLY Window"
		TextLabel6.TextSize = 22
		TextLabel6.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel6.ZIndex = 52
		TextLabel6.Parent = Frame14

		local TextLabel7 = Instance.new("TextLabel")

		TextLabel7.Size = UDim2.new(1, -20, 0, 60)
		TextLabel7.Position = UDim2.new(0, 10, 0, 30)
		TextLabel7.BackgroundTransparency = 1
		TextLabel7.Font = Enum.Font.Gotham
		TextLabel7.Text = "Do you want to close this window?\nYou will not be able to open it again"
		TextLabel7.TextSize = 14
		TextLabel7.TextColor3 = Color3.fromRGB(200, 200, 200)
		TextLabel7.TextWrapped = true
		TextLabel7.ZIndex = 52
		TextLabel7.Parent = Frame14

		local TextButton3 = Instance.new("TextButton")

		TextButton3.Size = UDim2.new(0.45, -10, 0, 35)
		TextButton3.Position = UDim2.new(0.05, 0, 1, -55)
		TextButton3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		TextButton3.BackgroundTransparency = 0.935
		TextButton3.Text = "Yes"
		TextButton3.Font = Enum.Font.GothamBold
		TextButton3.TextSize = 15
		TextButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextButton3.TextTransparency = 0.3
		TextButton3.ZIndex = 52
		TextButton3.Name = "Yes"
		TextButton3.Parent = Frame14
		Instance.new("UICorner", TextButton3).CornerRadius = UDim.new(0, 6)

		local TextButton4 = Instance.new("TextButton")

		TextButton4.Size = UDim2.new(0.45, -10, 0, 35)
		TextButton4.Position = UDim2.new(0.5, 10, 1, -55)
		TextButton4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		TextButton4.BackgroundTransparency = 0.935
		TextButton4.Text = "Cancel"
		TextButton4.Font = Enum.Font.GothamBold
		TextButton4.TextSize = 15
		TextButton4.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextButton4.TextTransparency = 0.3
		TextButton4.ZIndex = 52
		TextButton4.Name = "Cancel"
		TextButton4.Parent = Frame14
		Instance.new("UICorner", TextButton4).CornerRadius = UDim.new(0, 6)
		TextButton3.MouseButton1Click:Connect(function()
            if ScreenGui.Parent then ScreenGui:Destroy() end
		end)
		TextButton4.MouseButton1Click:Connect(function()
			Frame13:Destroy()
		end)
	end)

	local F3 = Enum.KeyCode.F3

	watch(UserInputService.InputBegan,function(input, gameProcessed)
		if gameProcessed then
			return
		end

		if input.KeyCode == F3 and Frame then
			Frame.Visible = not Frame.Visible
		end
	end)
	t4.ToggleUI = function()
		local ScreenGui2 = own(Instance.new("ScreenGui"))

		ScreenGui2.ResetOnSpawn=false
		ScreenGui2.Parent = guiRoot
		ScreenGui2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		ScreenGui2.Name = "PLYToggleUIButton"

		local ImageLabel8 = Instance.new("ImageLabel")

		ImageLabel8.Parent = ScreenGui2
		ImageLabel8.Size = UDim2.new(0, 40, 0, 40)
		ImageLabel8.Position = UDim2.new(0, 20, 0, 100)
		ImageLabel8.BackgroundTransparency = 1
		ImageLabel8.Image = "rbxassetid://" .. v76.Image
		ImageLabel8.ScaleType = Enum.ScaleType.Fit

		local UICorner7 = Instance.new("UICorner")

		UICorner7.CornerRadius = UDim.new(0, 6)
		UICorner7.Parent = ImageLabel8

		local TextButton3 = Instance.new("TextButton")

		TextButton3.Parent = ImageLabel8
		TextButton3.Size = UDim2.new(1, 0, 1, 0)
		TextButton3.BackgroundTransparency = 1
		TextButton3.Text = ""
		TextButton3.MouseButton1Click:Connect(function()
			if Frame then
				Frame.Visible = not Frame.Visible
			end
		end)

		local u186 = false
		local Position
		local Position2

		local function v189(p25)
			local v190 = p25.Position - Position

			ImageLabel8.Position = UDim2.new(Position2.X.Scale, Position2.X.Offset + v190.X, Position2.Y.Scale, Position2.Y.Offset + v190.Y)
		end

		TextButton3.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				u186 = true
				Position = input.Position
				Position2 = ImageLabel8.Position
				input.Changed:Connect(function()
					if input.UserInputState == Enum.UserInputState.End then
						u186 = false
					end
				end)
			end
		end)
		watch(UserInputService.InputChanged,function(input)
			if u186 and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
				v189(input)
			end
		end)
	end
	t4:ToggleUI()
	Frame.Size = UDim2.new(0, 115 + TextLabel.TextBounds.X + 1 + TextLabel2.TextBounds.X, 0, 350)
	v23(Frame3, Frame, watch)

	local Frame13 = Instance.new("Frame")
	local Frame14 = Instance.new("Frame")
	local ImageLabel8 = Instance.new("ImageLabel")
	local UICorner7 = Instance.new("UICorner")
	local TextButton3 = Instance.new("TextButton")

	Frame13.AnchorPoint = Vector2.new(1, 1)
	Frame13.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	Frame13.BackgroundTransparency = 0.999
	Frame13.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Frame13.BorderSizePixel = 0
	Frame13.ClipsDescendants = true
	Frame13.Position = UDim2.new(1, 8, 1, 8)
	Frame13.Size = UDim2.new(1, 154, 1, 54)
	Frame13.Visible = false
	Frame13.Name = "MoreBlur"
	Frame13.Parent = Frame6
	Frame14.BackgroundTransparency = 1
	Frame14.BorderSizePixel = 0
	Frame14.Size = UDim2.new(1, 0, 1, 0)
	Frame14.ZIndex = 0
	Frame14.Name = "DropShadowHolder"
	Frame14.Parent = Frame13
	ImageLabel8.Image = "rbxassetid://6015897843"
	ImageLabel8.ImageColor3 = Color3.fromRGB(0, 0, 0)
	ImageLabel8.ImageTransparency = 1
	ImageLabel8.ScaleType = Enum.ScaleType.Slice
	ImageLabel8.SliceCenter = Rect.new(49, 49, 450, 450)
	ImageLabel8.AnchorPoint = Vector2.new(0.5, 0.5)
	ImageLabel8.BackgroundTransparency = 1
	ImageLabel8.BorderSizePixel = 0
	ImageLabel8.Position = UDim2.new(0.5, 0, 0.5, 0)
	ImageLabel8.Size = UDim2.new(1, 35, 1, 35)
	ImageLabel8.ZIndex = 0
	ImageLabel8.Name = "DropShadow"
	ImageLabel8.Parent = Frame14
	UICorner7.Parent = Frame13
	TextButton3.Font = Enum.Font.SourceSans
	TextButton3.Text = ""
	TextButton3.TextColor3 = Color3.fromRGB(0, 0, 0)
	TextButton3.TextSize = 14
	TextButton3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	TextButton3.BackgroundTransparency = 0.999
	TextButton3.BorderColor3 = Color3.fromRGB(0, 0, 0)
	TextButton3.BorderSizePixel = 0
	TextButton3.Size = UDim2.new(1, 0, 1, 0)
	TextButton3.Name = "ConnectButton"
	TextButton3.Parent = Frame13

	local Frame15 = Instance.new("Frame")
	local UICorner8 = Instance.new("UICorner")
	local UIStroke4 = Instance.new("UIStroke")
	local Frame16 = Instance.new("Frame")
	local Folder2 = Instance.new("Frame")
	local UIPageLayout2 = Instance.new("UIPageLayout")

	Frame15.AnchorPoint = Vector2.new(1, 0.5)
	Frame15.BackgroundColor3 = Color3.fromRGB(30.000000111758709, 30.000000111758709, 30.000000111758709)
	Frame15.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Frame15.BorderSizePixel = 0
	Frame15.LayoutOrder = 1
	Frame15.Position = UDim2.new(1, 172, 0.5, 0)
	Frame15.Size = UDim2.new(0, 160, 1, -16)
	Frame15.Name = "DropdownSelect"
	Frame15.ClipsDescendants = true
	Frame15.Parent = Frame13
	TextButton3.Activated:Connect(function()
		if Frame13.Visible then
			TweenService:Create(Frame13, TweenInfo.new(0.3), {
				BackgroundTransparency = 0.999
			}):Play()
			TweenService:Create(Frame15, TweenInfo.new(0.3), {
				Position = UDim2.new(1, 172, 0.5, 0)
			}):Play()
			task.wait(0.3)
            if closed then return end
			Frame13.Visible = false
		end
	end)
	UICorner8.CornerRadius = UDim.new(0, 3)
	UICorner8.Parent = Frame15
	UIStroke4.Color = Color3.fromRGB(189, 162, 241)
	UIStroke4.Thickness = 2.5
	UIStroke4.Transparency = 0.8
	UIStroke4.Parent = Frame15
	Frame16.AnchorPoint = Vector2.new(0.5, 0.5)
	Frame16.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
	Frame16.BackgroundTransparency = 0.7
	Frame16.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Frame16.BorderSizePixel = 0
	Frame16.LayoutOrder = 1
	Frame16.Position = UDim2.new(0.5, 0, 0.5, 0)
	Frame16.Size = UDim2.new(1, 1, 1, 1)
	Frame16.Name = "DropdownSelectReal"
	Frame16.Parent = Frame15
	Folder2.Name = "DropdownFolder"
	Folder2.BackgroundTransparency=1
	Folder2.Size=UDim2.fromScale(1,1)
	Folder2.ClipsDescendants=true
	Folder2.Parent = Frame16
	UIPageLayout2.EasingDirection = Enum.EasingDirection.InOut
	UIPageLayout2.EasingStyle = Enum.EasingStyle.Quad
	UIPageLayout2.TweenTime = 0.0099999997764825821
	UIPageLayout2.SortOrder = Enum.SortOrder.LayoutOrder
	UIPageLayout2.FillDirection = Enum.FillDirection.Vertical
	UIPageLayout2.Archivable = false
	UIPageLayout2.Name = "DropPageLayout"
	UIPageLayout2.Parent = Folder2

	local layoutOrder = 0
	local layoutOrder2 = 0
	local t6 = {
		AddTab = function(p26, p27)
			local v205 = p27 or {}

			v205.Name = v205.Name or "Tab"
			v205.Icon = v205.Icon or ""

			local ScrollingFrame2 = Instance.new("ScrollingFrame")
			local UIListLayout3 = Instance.new("UIListLayout")

			ScrollingFrame2.ScrollBarImageColor3 = Color3.fromRGB(80.000002831220627, 80.000002831220627, 80.000002831220627)
			ScrollingFrame2.ScrollBarThickness = 0
			ScrollingFrame2.Active = true
			ScrollingFrame2.LayoutOrder = layoutOrder
			ScrollingFrame2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			ScrollingFrame2.BackgroundTransparency = 0.99900001287460327
			ScrollingFrame2.BorderColor3 = Color3.fromRGB(0, 0, 0)
			ScrollingFrame2.BorderSizePixel = 0
			ScrollingFrame2.Size = UDim2.new(1, 0, 1, 0)
			ScrollingFrame2.Name = "ScrolLayers"
			ScrollingFrame2.Parent = Folder
			UIListLayout3.Padding = UDim.new(0, 3)
			UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder
			UIListLayout3.Parent = ScrollingFrame2

			local Frame17 = Instance.new("Frame")
			local UICorner9 = Instance.new("UICorner")
			local TextButton4 = Instance.new("TextButton")
			local TextLabel6 = Instance.new("TextLabel")
			local ImageLabel9 = Instance.new("ImageLabel")
			local UIStroke5 = Instance.new("UIStroke")
			local UICorner10 = Instance.new("UICorner")

			Frame17.BackgroundColor3 = Color3.fromRGB(255, 255, 255)

			if layoutOrder == 0 then
				Frame17.BackgroundTransparency = 0.92000001668930054
			else
				Frame17.BackgroundTransparency = 0.99900001287460327
			end

			Frame17.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Frame17.BorderSizePixel = 0
			Frame17.LayoutOrder = layoutOrder
			Frame17.Size = UDim2.new(1, 0, 0, 28)
			Frame17.Name = "Tab"
			Frame17.Parent = ScrollingFrame
			UICorner9.CornerRadius = UDim.new(0, 4)
			UICorner9.Parent = Frame17
			TextButton4.Font = Enum.Font.GothamBold
			TextButton4.Text = ""
			TextButton4.TextColor3 = Color3.fromRGB(255, 255, 255)
			TextButton4.TextSize = 13
			TextButton4.TextXAlignment = Enum.TextXAlignment.Left
			TextButton4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			TextButton4.BackgroundTransparency = 0.99900001287460327
			TextButton4.BorderColor3 = Color3.fromRGB(0, 0, 0)
			TextButton4.BorderSizePixel = 0
			TextButton4.Size = UDim2.new(1, 0, 1, 0)
			TextButton4.Name = "TabButton"
			TextButton4.Parent = Frame17
			TextLabel6.Font = Enum.Font.GothamBold
			TextLabel6.Text = tostring(v205.Name)
			TextLabel6.TextColor3 = Color3.fromRGB(255, 255, 255)
			TextLabel6.TextSize = 13
			TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
			TextLabel6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			TextLabel6.BackgroundTransparency = 0.99900001287460327
			TextLabel6.BorderColor3 = Color3.fromRGB(0, 0, 0)
			TextLabel6.BorderSizePixel = 0
			TextLabel6.Size = UDim2.new(1, 0, 1, 0)
			TextLabel6.Position = UDim2.new(0, 10, 0, 0)
			TextLabel6.Name = "TabName"
			TextLabel6.Parent = Frame17
			ImageLabel9.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			ImageLabel9.BackgroundTransparency = 0.99900001287460327
			ImageLabel9.BorderColor3 = Color3.fromRGB(0, 0, 0)
			ImageLabel9.BorderSizePixel = 0
			ImageLabel9.Position = UDim2.new(0, 9, 0, 7)
			ImageLabel9.Size = UDim2.new(0, 16, 0, 16)
			ImageLabel9.Name = "FeatureImg"
			ImageLabel9.Parent = Frame17
			ImageLabel9.Visible = false

			if layoutOrder == 0 then
				UIPageLayout:JumpToIndex(0)

				local Frame18 = Instance.new("Frame")

				Frame18.BackgroundColor3 = v76.Color
				Frame18.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame18.BorderSizePixel = 0
				Frame18.Position = UDim2.new(0, 0, 0, 5)
				Frame18.Size = UDim2.new(0, 3, 0, 20)
				Frame18.Name = "ChooseFrame"
				Frame18.Parent = Frame17
				UIStroke5.Color = v76.Color
				UIStroke5.Thickness = 1.6000000238418579
				UIStroke5.Parent = Frame18
				UICorner10.Parent = Frame18
			end

			if v205.Icon ~= "" then
				if t1[v205.Icon] then
					ImageLabel9.Image = t1[v205.Icon]
				else
					ImageLabel9.Image = v205.Icon
				end
			end

			TextButton4.Activated:Connect(function()
				CircleClick(TextButton4, mouse.X, mouse.Y)

				local v216

				for _, v in ipairs(ScrollingFrame:GetChildren()) do
					for _, v3 in ipairs(v:GetChildren()) do
						if v3.Name == "ChooseFrame" then
							v216 = v3

							break
						end
					end
				end

				if v216 ~= nil and Frame17.LayoutOrder ~= (UIPageLayout.CurrentPage and UIPageLayout.CurrentPage.LayoutOrder or -1) then
					for _, v in ipairs(ScrollingFrame:GetChildren()) do
						if v.Name == "Tab" then
							TweenService:Create(v, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.InOut), {
								BackgroundTransparency = 0.99900001287460327
							}):Play()
						end
					end

					TweenService:Create(Frame17, TweenInfo.new(0.6, Enum.EasingStyle.Back, Enum.EasingDirection.InOut), {
						BackgroundTransparency = 0.92000001668930054
					}):Play()
					v216.Parent = Frame17
					v216.Position = UDim2.new(0, 0, 0, 5)
					v216.Size = UDim2.new(0, 3, 0, 20)
					TweenService:Create(Frame10, TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
						BackgroundTransparency = 0.45
					}):Play()
					task.wait(0.08)
                    if closed or not Frame17.Parent then return end
					UIPageLayout:JumpToIndex(Frame17.LayoutOrder)

					local CurrentPage = UIPageLayout.CurrentPage

					if CurrentPage and CurrentPage:IsA("ScrollingFrame") then
						CurrentPage.CanvasPosition = Vector2.new(0, 40)
						TweenService:Create(CurrentPage, TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
							CanvasPosition = Vector2.new(0, 0)
						}):Play()
					end

					TweenService:Create(Frame10, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
						BackgroundTransparency = 1
					}):Play()
					task.wait(0.05)
                    if closed or not Frame17.Parent then return end
					TweenService:Create(v216, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
						Size = UDim2.new(0, 3, 0, 22)
					}):Play()
					task.wait(0.2)
                    if closed or not Frame17.Parent then return end
					TweenService:Create(v216, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
						Size = UDim2.new(0, 3, 0, 18)
					}):Play()
				end
			end)

			local layoutOrder3 = 0
			local t7 = {Instance=ScrollingFrame2, Nav=Frame17, Name=v205.Name,
				AddSection = function(p28, p29, p30)
					local text = p29 or "Title"
					local Frame18 = Instance.new("Frame")

					Frame18.BackgroundTransparency = 1
					Frame18.BorderSizePixel = 0
					Frame18.LayoutOrder = layoutOrder3
					Frame18.ClipsDescendants = false
					Frame18.Size = UDim2.new(1, 0, 0, 30)
					Frame18.Name = "Section"
					Frame18.Parent = ScrollingFrame2

					local Frame19 = Instance.new("Frame")

					Frame19.Name = "SectionRow"
					Frame19.BackgroundTransparency = 1
					Frame19.BorderSizePixel = 0
					Frame19.Size = UDim2.new(1, 0, 0, 30)
					Frame19.Position = UDim2.new(0, 0, 0, 0)
					Frame19.Parent = Frame18

					local TextLabel7 = Instance.new("TextLabel")

					TextLabel7.Font = Enum.Font.GothamBold
					TextLabel7.Text = text
					TextLabel7.TextColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel7.TextSize = 14
					TextLabel7.TextXAlignment = Enum.TextXAlignment.Left
					TextLabel7.BackgroundTransparency = 1
					TextLabel7.Position = UDim2.new(0, 5, 0, 0)
					TextLabel7.Size = UDim2.new(1, -30, 1, 0)
					TextLabel7.Name = "SectionTitle"
					TextLabel7.Parent = Frame19

					local ImageLabel10 = Instance.new("ImageLabel")

					ImageLabel10.Image = "rbxassetid://16851841101"
					ImageLabel10.ImageColor3 = Color3.fromRGB(255, 255, 255)
					ImageLabel10.AnchorPoint = Vector2.new(1, 0.5)
					ImageLabel10.BackgroundTransparency = 1
					ImageLabel10.Position = UDim2.new(1, -4, 0.5, 0)
					ImageLabel10.Size = UDim2.new(0, 22, 0, 22)
					ImageLabel10.Rotation = -90
					ImageLabel10.Name = "ArrowImg"
					ImageLabel10.Parent = Frame19

					local TextButton5 = Instance.new("TextButton")

					TextButton5.Text = ""
					TextButton5.BackgroundTransparency = 1
					TextButton5.Size = UDim2.new(1, 0, 1, 0)
					TextButton5.Name = "SectionButton"
					TextButton5.Parent = Frame19

					local Frame20 = Instance.new("Frame")

					Frame20.AnchorPoint = Vector2.new(0.5, 0)
					Frame20.BackgroundTransparency = 1
					Frame20.BorderSizePixel = 0
					Frame20.ClipsDescendants = true
					Frame20.Position = UDim2.new(0.5, 0, 0, 32)
					Frame20.Size = UDim2.new(1, 0, 0, 0)
					Frame20.Name = "SectionAdd"
					Frame20.Parent = Frame18

					local UIListLayout4 = Instance.new("UIListLayout")

					UIListLayout4.Padding = UDim.new(0, 3)
					UIListLayout4.SortOrder = Enum.SortOrder.LayoutOrder
					UIListLayout4.Parent = Frame20

					local u234 = false
					local u235 = false
					local Quart = Enum.EasingStyle.Quart
					local Out = Enum.EasingDirection.Out

					local function v238()
                        if closed then return end
						local n11 = 0

						for _, v in ipairs(ScrollingFrame2:GetChildren()) do
							if v.Name ~= "UIListLayout" then
								n11 = n11 + 3 + v.Size.Y.Offset
							end
						end

						ScrollingFrame2.CanvasSize = UDim2.new(0, 0, 0, n11)
					end
					local function v242()
						local n12 = 0

						for _, v in ipairs(Frame20:GetChildren()) do
							if v.Name ~= "UIListLayout" then
								n12 = n12 + v.Size.Y.Offset + 3
							end
						end

						return n12
					end
					local lastExpandedHeight
					local function v246()
                        if closed then return end
						if u234 then
							local v247 = v242()
                            if lastExpandedHeight == v247 then return end
                            lastExpandedHeight = v247

							TweenService:Create(Frame18, TweenInfo.new(0.2, Quart, Out), {
								Size = UDim2.new(1, 0, 0, 32 + v247)
							}):Play()
							TweenService:Create(Frame20, TweenInfo.new(0.2, Quart, Out), {
								Size = UDim2.new(1, 0, 0, v247)
							}):Play()
							task.delay(0.2, v238)
						end
					end
					local function v248()
                        if closed then return end
						u234 = true
						TweenService:Create(TextLabel7, TweenInfo.new(0.15), {
							TextColor3 = v76.Color
						}):Play()
						TweenService:Create(ImageLabel10, TweenInfo.new(0.18), {
							Rotation = 0
						}):Play()
						v246()
					end
					local function v249()
                        if closed then return end
						u234 = false
                        lastExpandedHeight = nil
						TweenService:Create(TextLabel7, TweenInfo.new(0.15), {
							TextColor3 = Color3.fromRGB(255, 255, 255)
						}):Play()
						TweenService:Create(ImageLabel10, TweenInfo.new(0.18), {
							Rotation = -90
						}):Play()
						TweenService:Create(Frame18, TweenInfo.new(0.2, Quart, Out), {
							Size = UDim2.new(1, 0, 0, 30)
						}):Play()
						TweenService:Create(Frame20, TweenInfo.new(0.2, Quart, Out), {
							Size = UDim2.new(1, 0, 0, 0)
						}):Play()
						task.delay(0.2, v238)
					end

					if p30 ~= false then
						v248()
					end

					TextButton5.Activated:Connect(function()
						if u235 then
							return
						end

						u235 = true

						if u234 then
							v249()
						else
							v248()
						end

						task.delay(0.25, function()
							u235 = false
						end)
					end)
					Frame20.ChildAdded:Connect(function()
						task.wait(0.05)
						v246()
					end)
					Frame20.ChildRemoved:Connect(function()
						task.wait(0.05)
						v246()
					end)

					local UIListLayout5 = ScrollingFrame2:FindFirstChildOfClass("UIListLayout")

					if UIListLayout5 then
						UIListLayout5:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
							ScrollingFrame2.CanvasSize = UDim2.new(0, 0, 0, UIListLayout5.AbsoluteContentSize.Y + 10)
						end)
					end

					local layoutOrder4 = 0

					layoutOrder3 = layoutOrder3 + 1

                    local function setCollapsed(_, value)
                        if value then v249() else v248() end
                    end
                    sectionExpanders[Frame18]=function(value) setCollapsed(nil,value) end
					return {Instance=Frame20, Outer=Frame18, Header=TextButton5,
                        SetCollapsed=setCollapsed,
                        IsCollapsed=function() return not u234 end,
						AddParagraph = function(p31, p32)
							local v252 = p32 or {}

							v252.Title = v252.Title or "Title"
							v252.Content = v252.Content or "Content"

							local Frame21 = Instance.new("Frame")
							local UICorner11 = Instance.new("UICorner")
							local TextLabel8 = Instance.new("TextLabel")
							local TextLabel9 = Instance.new("TextLabel")

							Frame21.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
							Frame21.BackgroundTransparency = 0.935
							Frame21.BorderSizePixel = 0
							Frame21.LayoutOrder = layoutOrder4
							Frame21.Size = UDim2.new(1, 0, 0, 46)
							Frame21.Name = "Paragraph"
							Frame21.Parent = Frame20
							UICorner11.CornerRadius = UDim.new(0, 4)
							UICorner11.Parent = Frame21

							local n13 = 10

							if v252.Icon then
								local ImageLabel11 = Instance.new("ImageLabel")

								ImageLabel11.Size = UDim2.new(0, 20, 0, 20)
								ImageLabel11.Position = UDim2.new(0, 8, 0, 12)
								ImageLabel11.BackgroundTransparency = 1
								ImageLabel11.Name = "ParagraphIcon"
								ImageLabel11.Parent = Frame21

								if t1 and t1[v252.Icon] then
									ImageLabel11.Image = t1[v252.Icon]
								else
									ImageLabel11.Image = v252.Icon
								end

								n13 = 30
							end

							TextLabel8.Font = Enum.Font.GothamBold
							TextLabel8.Text = v252.Title
							TextLabel8.TextColor3 = Color3.fromRGB(231, 231, 231)
							TextLabel8.TextSize = 13
							TextLabel8.TextXAlignment = Enum.TextXAlignment.Left
							TextLabel8.TextYAlignment = Enum.TextYAlignment.Top
							TextLabel8.BackgroundTransparency = 1
							TextLabel8.Position = UDim2.new(0, n13, 0, 10)
							TextLabel8.Size = UDim2.new(1, -16, 0, 13)
							TextLabel8.Name = "ParagraphTitle"
							TextLabel8.Parent = Frame21
							TextLabel9.Font = Enum.Font.Gotham
							TextLabel9.Text = v252.Content
							TextLabel9.TextColor3 = Color3.fromRGB(255, 255, 255)
							TextLabel9.TextSize = 12
							TextLabel9.TextXAlignment = Enum.TextXAlignment.Left
							TextLabel9.TextYAlignment = Enum.TextYAlignment.Top
							TextLabel9.BackgroundTransparency = 1
							TextLabel9.Position = UDim2.new(0, n13, 0, 25)
							TextLabel9.Name = "ParagraphContent"
							TextLabel9.TextWrapped = true
							TextLabel9.RichText = true
							TextLabel9.Parent = Frame21
							TextLabel9.Size = UDim2.new(1, -16, 0, TextLabel9.TextBounds.Y)

							local TextButton6

							if v252.ButtonText then
								TextButton6 = Instance.new("TextButton")
								TextButton6.Position = UDim2.new(0, 10, 0, 42)
								TextButton6.Size = UDim2.new(1, -22, 0, 28)
								TextButton6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
								TextButton6.BackgroundTransparency = 0.935
								TextButton6.Font = Enum.Font.GothamBold
								TextButton6.TextSize = 12
								TextButton6.TextTransparency = 0.3
								TextButton6.TextColor3 = Color3.fromRGB(255, 255, 255)
								TextButton6.Text = v252.ButtonText
								TextButton6.Parent = Frame21

								local UICorner12 = Instance.new("UICorner")

								UICorner12.CornerRadius = UDim.new(0, 6)
								UICorner12.Parent = TextButton6

								if v252.ButtonCallback then
									TextButton6.MouseButton1Click:Connect(v252.ButtonCallback)
								end
							end

							local function v262()
                        if closed then return end
								local v263 = TextLabel9.TextBounds.Y + 33

								if TextButton6 then
									v263 = v263 + TextButton6.Size.Y.Offset + 5
								end

								if Frame21.Size.Y.Offset ~= v263 then
                                    Frame21.Size = UDim2.new(1, 0, 0, v263)
                                    v246()
                                end
							end

							v262()
							TextLabel9:GetPropertyChangedSignal("TextBounds"):Connect(v262)

							local t8 = {Instance=Frame21,
                                SetTitle=function(_,value) TextLabel8.Text=tostring(value or "") end,
								SetContent = function(p33, p34)
									TextLabel9.Text = p34 == nil and "" or tostring(p34)
									v262()
								end,
								SetIcon = function(p35, p36)
									local ParagraphIcon = Frame21:FindFirstChild("ParagraphIcon")

									if ParagraphIcon then
										if t1 and t1[p36] then
											ParagraphIcon.Image = t1[p36]
										else
											ParagraphIcon.Image = p36 or ""
										end
									end
								end
							}

							layoutOrder4 = layoutOrder4 + 1

							return t8
						end,
						AddPanel = function(p37, p38)
							local v265 = p38 or {}

							v265.Title = v265.Title or "Title"
							v265.Content = v265.Content or ""
							v265.Placeholder = v265.Placeholder or nil
							v265.Default = v265.Default or ""
							v265.ButtonText = v265.Button or v265.ButtonText or "Confirm"

							local Callback = v265.Callback or v265.ButtonCallback

							v265.ButtonCallback = Callback or function()
							end
							v265.SubButtonText = v265.SubButton or v265.SubButtonText or nil
							v265.SubButtonCallback = v265.SubCallback or v265.SubButtonCallback or function()
							end

							local v267 = "Panel_" .. v265.Title .. ":" .. layoutOrder .. ":" .. layoutOrder3 .. ":" .. layoutOrder4

							if ConfigData[v267] ~= nil then
								v265.Default = ConfigData[v267]
							end

							local t9 = {
								Value = v265.Default
							}
							local n14 = 50

							if v265.Placeholder then
								n14 = n14 + 40
							end

							local v270

							if v265.SubButtonText then
								v270 = n14 + 40
							else
								v270 = n14 + 36
							end

							local Frame21 = Instance.new("Frame")

							Frame21.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
							Frame21.BackgroundTransparency = 0.935
							Frame21.Size = UDim2.new(1, 0, 0, v270)
							Frame21.LayoutOrder = layoutOrder4
							Frame21.Parent = Frame20

							local UICorner11 = Instance.new("UICorner")

							UICorner11.CornerRadius = UDim.new(0, 4)
							UICorner11.Parent = Frame21

							local TextLabel8 = Instance.new("TextLabel")

							TextLabel8.Font = Enum.Font.GothamBold
							TextLabel8.Text = v265.Title
							TextLabel8.TextSize = 13
							TextLabel8.TextColor3 = Color3.fromRGB(255, 255, 255)
							TextLabel8.TextXAlignment = Enum.TextXAlignment.Left
							TextLabel8.BackgroundTransparency = 1
							TextLabel8.Position = UDim2.new(0, 10, 0, 10)
							TextLabel8.Size = UDim2.new(1, -20, 0, 13)
							TextLabel8.Parent = Frame21

							local TextLabel9 = Instance.new("TextLabel")

							TextLabel9.Font = Enum.Font.Gotham
							TextLabel9.Text = v265.Content
							TextLabel9.TextSize = 12
							TextLabel9.TextColor3 = Color3.fromRGB(255, 255, 255)
							TextLabel9.TextTransparency = 0
							TextLabel9.TextXAlignment = Enum.TextXAlignment.Left
							TextLabel9.BackgroundTransparency = 1
							TextLabel9.RichText = true
							TextLabel9.Position = UDim2.new(0, 10, 0, 28)
							TextLabel9.Size = UDim2.new(1, -20, 0, 14)
							TextLabel9.Parent = Frame21

							local TextBox2

							if v265.Placeholder then
								local Frame22 = Instance.new("Frame")

								Frame22.AnchorPoint = Vector2.new(0.5, 0)
								Frame22.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
								Frame22.BackgroundTransparency = 0.95
								Frame22.Position = UDim2.new(0.5, 0, 0, 48)
								Frame22.Size = UDim2.new(1, -20, 0, 30)
								Frame22.Parent = Frame21
								Instance.new("UICorner", Frame22).CornerRadius = UDim.new(0, 4)
								TextBox2 = Instance.new("TextBox")
								TextBox2.Font = Enum.Font.GothamBold
								TextBox2.PlaceholderText = v265.Placeholder
								TextBox2.PlaceholderColor3 = Color3.fromRGB(120, 120, 120)
								TextBox2.Text = v265.Default
								TextBox2.TextSize = 11
								TextBox2.TextColor3 = Color3.fromRGB(255, 255, 255)
								TextBox2.BackgroundTransparency = 1
								TextBox2.TextXAlignment = Enum.TextXAlignment.Left
								TextBox2.Size = UDim2.new(1, -10, 1, -6)
								TextBox2.Position = UDim2.new(0, 5, 0, 3)
								TextBox2.Parent = Frame22
							end

							local v277 = v265.Placeholder and 88 or 48
							local TextButton6 = Instance.new("TextButton")

							TextButton6.Font = Enum.Font.GothamBold
							TextButton6.Text = v265.ButtonText
							TextButton6.TextColor3 = Color3.fromRGB(255, 255, 255)
							TextButton6.TextSize = 12
							TextButton6.TextTransparency = 0.3
							TextButton6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
							TextButton6.BackgroundTransparency = 0.935
							TextButton6.Size = v265.SubButtonText and UDim2.new(0.5, -12, 0, 30) or UDim2.new(1, -20, 0, 30)
							TextButton6.Position = UDim2.new(0, 10, 0, v277)
							TextButton6.Parent = Frame21
							Instance.new("UICorner", TextButton6).CornerRadius = UDim.new(0, 6)
							TextButton6.MouseButton1Click:Connect(function()
								v265.ButtonCallback(TextBox2 and TextBox2.Text or "")
							end)

							if v265.SubButtonText then
								local TextButton7 = Instance.new("TextButton")

								TextButton7.Font = Enum.Font.GothamBold
								TextButton7.Text = v265.SubButtonText
								TextButton7.TextColor3 = Color3.fromRGB(255, 255, 255)
								TextButton7.TextSize = 12
								TextButton7.TextTransparency = 0.3
								TextButton7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
								TextButton7.BackgroundTransparency = 0.935
								TextButton7.Size = UDim2.new(0.5, -12, 0, 30)
								TextButton7.Position = UDim2.new(0.5, 2, 0, v277)
								TextButton7.Parent = Frame21
								Instance.new("UICorner", TextButton7).CornerRadius = UDim.new(0, 6)
								TextButton7.MouseButton1Click:Connect(function()
									v265.SubButtonCallback(TextBox2 and TextBox2.Text or "")
								end)
							end

							if TextBox2 then
								TextBox2.FocusLost:Connect(function()
									t9.Value = TextBox2.Text
									ConfigData[v267] = TextBox2.Text
								end)
							end

							t9.GetInput = function()
								return TextBox2 and TextBox2.Text or ""
							end
							layoutOrder4 = layoutOrder4 + 1

							return t9
						end,
						AddButton = function(p39, p40)
							local v280 = p40 or {}

							v280.Title = v280.Title or "Confirm"
							v280.Callback = v280.Callback or function()
							end
							v280.SubTitle = v280.SubTitle or nil
							v280.SubCallback = v280.SubCallback or function()
							end

							local function createTextButton(p41, p42, p43, p44)
								local TextButton6 = Instance.new("TextButton")

								TextButton6.Parent = Frame20
								TextButton6.Size = p42
								TextButton6.Position = p43
								TextButton6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
								TextButton6.BackgroundTransparency = 0.935
								TextButton6.Font = Enum.Font.GothamBold
								TextButton6.Text = ""
								TextButton6.AutoButtonColor = false
								TextButton6.LayoutOrder = layoutOrder4

								local UICorner11 = Instance.new("UICorner")

								UICorner11.CornerRadius = UDim.new(0, 4)
								UICorner11.Parent = TextButton6

								local TextLabel8 = Instance.new("TextLabel")

								TextLabel8.Parent = TextButton6
								TextLabel8.Size = UDim2.new(1, -50, 1, 0)
								TextLabel8.Position = UDim2.new(0, 12, 0, 0)
								TextLabel8.BackgroundTransparency = 1
								TextLabel8.Font = Enum.Font.GothamBold
								TextLabel8.Text = p41
								TextLabel8.TextColor3 = Color3.fromRGB(255, 255, 255)
								TextLabel8.TextSize = 13
								TextLabel8.TextXAlignment = Enum.TextXAlignment.Left

								local ImageLabel11 = Instance.new("ImageLabel")

								ImageLabel11.Parent = TextButton6
								ImageLabel11.Size = UDim2.new(0, 20, 0, 20)
								ImageLabel11.Position = UDim2.new(1, -32, 0.5, -10)
								ImageLabel11.BackgroundTransparency = 1
								ImageLabel11.Image = "rbxassetid://81380719613545"
								ImageLabel11.ImageColor3 = Color3.fromRGB(255, 255, 255)

								local tweenInfo = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
								local v287 = p42

								TextButton6.MouseButton1Down:Connect(function()
									TweenService:Create(TextButton6, tweenInfo, {
										Size = UDim2.new(v287.X.Scale, v287.X.Offset - 4, v287.Y.Scale, v287.Y.Offset - 4),
										Position = UDim2.new(p43.X.Scale, p43.X.Offset + 2, p43.Y.Scale, p43.Y.Offset + 2)
									}):Play()
								end)
								TextButton6.MouseButton1Up:Connect(function()
									TweenService:Create(TextButton6, tweenInfo, {
										Size = v287,
										Position = p43
									}):Play()
								end)
								TextButton6.MouseLeave:Connect(function()
									TweenService:Create(TextButton6, tweenInfo, {
										Size = v287,
										Position = p43
									}):Play()
								end)
								TextButton6.MouseButton1Click:Connect(p44)

								return TextButton6
							end

                            local buttonInstance
							if v280.SubTitle then
								local Frame21 = Instance.new("Frame")

								Frame21.BackgroundTransparency = 1
								Frame21.Size = UDim2.new(1, 0, 0, 42)
								Frame21.LayoutOrder = layoutOrder4
								Frame21.Parent = Frame20

								local function v289(p45, p46, p47, p48)
									local TextButton6 = Instance.new("TextButton")

									TextButton6.Parent = Frame21
									TextButton6.Size = p46
									TextButton6.Position = p47
									TextButton6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
									TextButton6.BackgroundTransparency = 0.935
									TextButton6.Font = Enum.Font.GothamBold
									TextButton6.Text = p45
									TextButton6.TextColor3 = Color3.fromRGB(255, 255, 255)
									TextButton6.TextSize = 12
									TextButton6.AutoButtonColor = false

									local UICorner11 = Instance.new("UICorner")

									UICorner11.CornerRadius = UDim.new(0, 4)
									UICorner11.Parent = TextButton6

									local tweenInfo = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
									local v293 = p46

									TextButton6.MouseButton1Down:Connect(function()
										TweenService:Create(TextButton6, tweenInfo, {
											Size = UDim2.new(v293.X.Scale, v293.X.Offset - 4, v293.Y.Scale, v293.Y.Offset - 4),
											Position = UDim2.new(p47.X.Scale, p47.X.Offset + 2, p47.Y.Scale, p47.Y.Offset + 2)
										}):Play()
									end)
									TextButton6.MouseButton1Up:Connect(function()
										TweenService:Create(TextButton6, tweenInfo, {
											Size = v293,
											Position = p47
										}):Play()
									end)
									TextButton6.MouseLeave:Connect(function()
										TweenService:Create(TextButton6, tweenInfo, {
											Size = v293,
											Position = p47
										}):Play()
									end)
									TextButton6.MouseButton1Click:Connect(p48)
								end

								v289(v280.Title, UDim2.new(0.5, -3, 1, -5), UDim2.new(0, 0, 0, 2.5), v280.Callback)
								v289(v280.SubTitle, UDim2.new(0.5, -3, 1, -5), UDim2.new(0.5, 3, 0, 2.5), v280.SubCallback)
							else
								buttonInstance=createTextButton(v280.Title, UDim2.new(1, 0, 0, 42), UDim2.new(0, 0, 0, 0), v280.Callback)
							end

							layoutOrder4 = layoutOrder4 + 1
                            return {Instance=buttonInstance, Set=function(_,value)
                                if buttonInstance then
                                    local l=buttonInstance:FindFirstChildOfClass("TextLabel")
                                    if l then l.Text=tostring(value) end
                                end
                            end}
						end,
						AddToggle = function(p49, p50)
							local v294 = p50 or {}

							v294.Title = v294.Title or "Title"
							v294.Content = v294.Content or ""
							v294.Default = v294.Default or false
							v294.Callback = v294.Callback or function()
							end
							v294.Keybind = v294.Keybind or false
							v294.KeybindDefault = v294.KeybindDefault or "None"
							v294.Colorpicker = v294.Colorpicker or false
							v294.ColorDefault = v294.ColorDefault or Color3.fromRGB(255, 255, 255)
							v294.ColorCallback = v294.ColorCallback or function()
							end

							local v295 = "Toggle_" .. v294.Title .. ":" .. layoutOrder .. ":" .. layoutOrder3 .. ":" .. layoutOrder4
							local v296 = "Keybind_" .. v294.Title .. ":" .. layoutOrder .. ":" .. layoutOrder3 .. ":" .. layoutOrder4
							local v297 = "Color_" .. v294.Title .. ":" .. layoutOrder .. ":" .. layoutOrder3 .. ":" .. layoutOrder4

							if ConfigData[v295] ~= nil then
								v294.Default = ConfigData[v295]
							end

							if ConfigData[v297] ~= nil then
								local v298 = ConfigData[v297]

								if type(v298) == "table" and v298.r then
									if v298.g and v298.b then
										v294.ColorDefault = Color3.new(v298.r, v298.g, v298.b)
									end
								end
							end

							local t10 = {
								Value = v294.Default,
								Type = "Toggle"
							}
							local t11 = {
								Value = "Keybind",
								Type = "Keybind"
							}
							local colorpicker = {
								Value = v294.ColorDefault,
								Type = "Colorpicker"
							}
							local u302 = false
							local u303 = false
							local Frame21 = Instance.new("Frame")
							local UICorner11 = Instance.new("UICorner")
							local TextLabel8 = Instance.new("TextLabel")
							local TextLabel9 = Instance.new("TextLabel")
							local TextButton6 = Instance.new("TextButton")
							local Frame22 = Instance.new("Frame")
							local UIListLayout6 = Instance.new("UIListLayout")
							local Frame23 = Instance.new("Frame")
							local UICorner12 = Instance.new("UICorner")
							local UIStroke6 = Instance.new("UIStroke")
							local Frame24 = Instance.new("Frame")

							Frame21.Name = "Toggle_" .. v294.Title
							Frame21.Parent = Frame20
							Frame21.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
							Frame21.BackgroundTransparency = 0.935
							Frame21.BorderSizePixel = 0
							Frame21.LayoutOrder = layoutOrder4
							UICorner11.CornerRadius = UDim.new(0, 4)
							UICorner11.Parent = Frame21
							Frame22.Name = "RightSide"
							Frame22.Size = UDim2.new(0, 150, 1, 0)
							Frame22.Position = UDim2.new(1, -12, 0, 0)
							Frame22.AnchorPoint = Vector2.new(1, 0)
							Frame22.BackgroundTransparency = 1
							Frame22.ZIndex = 10
							Frame22.Parent = Frame21
							UIListLayout6.Parent = Frame22
							UIListLayout6.FillDirection = Enum.FillDirection.Horizontal
							UIListLayout6.HorizontalAlignment = Enum.HorizontalAlignment.Right
							UIListLayout6.VerticalAlignment = Enum.VerticalAlignment.Center
							UIListLayout6.Padding = UDim.new(0, 8)

							if v294.Keybind then
								local KeybindDefault = ConfigData[v296] or v294.KeybindDefault

								ConfigData[v296] = KeybindDefault

								local TextButton7 = Instance.new("TextButton")
								local TextLabel10 = Instance.new("TextLabel")
								local UIStroke7 = Instance.new("UIStroke")

								TextButton7.Name = "KeyBox"
								TextButton7.Text = ""
								TextButton7.AutoButtonColor = false
								TextButton7.BackgroundTransparency = 0.95
								TextButton7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
								TextButton7.Size = UDim2.new(0, 75, 0, 20)
								TextButton7.LayoutOrder = 1
								TextButton7.ZIndex = 25
								TextButton7.Parent = Frame22
								TextButton7.Visible = not v19
								Instance.new("UICorner", TextButton7).CornerRadius = UDim.new(0, 4)
								UIStroke7.Color = Color3.fromRGB(255, 255, 255)
								UIStroke7.Thickness = 1
								UIStroke7.Transparency = 0.8
								UIStroke7.Parent = TextButton7
								TextLabel10.Font = Enum.Font.Gotham
								TextLabel10.TextSize = 10
								TextLabel10.TextColor3 = Color3.fromRGB(180, 180, 180)
								TextLabel10.BackgroundTransparency = 1
								TextLabel10.Size = UDim2.new(1, 0, 1, 0)
								TextLabel10.ZIndex = 26
								TextLabel10.Parent = TextButton7
								t11.Set = function(p51, p52)
									local v319 = p52 or "None"

									ConfigData[v296] = v319
									TextLabel10.Text = "[" .. tostring(v319) .. "]"
									TextLabel10.TextColor3 = Color3.fromRGB(180, 180, 180)
								end
								Elements[v296] = t11
								t11:Set(KeybindDefault)

								local t12 = {
									LeftControl = "LCtrl",
									RightControl = "RCtrl",
									LeftAlt = "LAlt",
									RightAlt = "RAlt",
									LeftShift = "LShift",
									RightShift = "RShift"
								}

								TextButton7.MouseButton1Click:Connect(function()
									if v19 then
										notif("Only PC can use this Feature")

										return
									end

									if u303 then
										return
									end

									u303 = true
									TextLabel10.Text = "..."
									TextLabel10.TextColor3 = v76.Color

									local u321
									local connection

									connection = watch(UserInputService.InputBegan,function(input)
										if input.UserInputType ~= Enum.UserInputType.Keyboard then
											return
										end

										local v323 = tostring(input.KeyCode.Name)

										if t12[v323] then
											u321 = t12[v323]
											TextLabel10.Text = u321 .. " + ?"

											return
										end

										connection:Disconnect()

										local v324 = u321 and u321 .. "+" .. v323 or v323

										if v323 == "Escape" or v323 == "Unknown" then
											v324 = "None"
										end

										t11:Set(v324)
										task.wait(0.1)
										u303 = false
									end)
								end)
								watch(UserInputService.InputBegan,function(input, gameProcessed)
									if gameProcessed or u303 or v19 then
										return
									end

									local v325 = ConfigData[v296]

									if not v325 or v325 == "None" then
										return
									end

									local match, v327 = v325:match("^(.-)%+(.+)$")

									if input.KeyCode.Name == (v327 or v325) then
										local v328 = true

										if match then
											local pos = match:find("Ctrl") and (UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl))
											local pos2 = match:find("Alt") and (UserInputService:IsKeyDown(Enum.KeyCode.LeftAlt) or UserInputService:IsKeyDown(Enum.KeyCode.RightAlt))
											local pos3 = match:find("Shift") and (UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift))

											if not (pos or pos2 or pos3) then
												v328 = false
											end
										end

										if v328 then
											t10:Set(not t10.Value)
										end
									end
								end)
							end

							if v294.Colorpicker then
								local ColorDefault = v294.ColorDefault
								local u333 = false
								local TextButton7 = Instance.new("TextButton")

								TextButton7.Name = "ColorBox"
								TextButton7.Text = ""
								TextButton7.AutoButtonColor = false
								TextButton7.BackgroundColor3 = ColorDefault
								TextButton7.Size = UDim2.new(0, 20, 0, 20)
								TextButton7.LayoutOrder = 0
								TextButton7.ZIndex = 25
								TextButton7.Parent = Frame22

								local UICorner13 = Instance.new("UICorner")

								UICorner13.CornerRadius = UDim.new(0, 4)
								UICorner13.Parent = TextButton7

								local UIStroke7 = Instance.new("UIStroke")

								UIStroke7.Color = Color3.fromRGB(255, 255, 255)
								UIStroke7.Thickness = 1
								UIStroke7.Transparency = 0.7
								UIStroke7.Parent = TextButton7

								local ScreenGui2 = own(Instance.new("ScreenGui"))

								ScreenGui2.Name = "PLYColor_" .. v294.Title
								ScreenGui2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
								ScreenGui2.ResetOnSpawn = false
								ScreenGui2.Parent = guiRoot

								local Frame25 = Instance.new("Frame")

								Frame25.Name = "CPPopup"
								Frame25.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
								Frame25.BorderSizePixel = 0
								Frame25.Size = UDim2.new(0, 180, 0, 215)
								Frame25.ZIndex = 200
								Frame25.Visible = false
								Frame25.ClipsDescendants = false
								Frame25.Parent = ScreenGui2

								local UICorner14 = Instance.new("UICorner")

								UICorner14.CornerRadius = UDim.new(0, 8)
								UICorner14.Parent = Frame25

								local UIStroke8 = Instance.new("UIStroke")

								UIStroke8.Color = Color3.fromRGB(255, 255, 255)
								UIStroke8.Thickness = 1
								UIStroke8.Transparency = 0.8
								UIStroke8.Parent = Frame25

								local Frame26 = Instance.new("Frame")

								Frame26.Name = "HueBar"
								Frame26.BorderSizePixel = 0
								Frame26.Position = UDim2.new(0, 155, 0, 10)
								Frame26.Size = UDim2.new(0, 14, 0, 140)
								Frame26.ZIndex = 201
								Frame26.Parent = Frame25
								Instance.new("UICorner", Frame26).CornerRadius = UDim.new(0, 4)

								local UIGradient2 = Instance.new("UIGradient")

								UIGradient2.Rotation = 90
								UIGradient2.Color = ColorSequence.new({
									ColorSequenceKeypoint.new(0, Color3.fromHSV(0, 1, 1)),
									ColorSequenceKeypoint.new(0.16666666666666666, Color3.fromHSV(0.16666666666666666, 1, 1)),
									ColorSequenceKeypoint.new(0.33333333333333331, Color3.fromHSV(0.33333333333333331, 1, 1)),
									ColorSequenceKeypoint.new(0.5, Color3.fromHSV(0.5, 1, 1)),
									ColorSequenceKeypoint.new(0.66666666666666663, Color3.fromHSV(0.66666666666666663, 1, 1)),
									ColorSequenceKeypoint.new(0.83333333333333337, Color3.fromHSV(0.83333333333333337, 1, 1)),
									ColorSequenceKeypoint.new(1, Color3.fromHSV(1, 1, 1))
								})
								UIGradient2.Parent = Frame26

								local Frame27 = Instance.new("Frame")

								Frame27.Name = "HueCursor"
								Frame27.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
								Frame27.BorderSizePixel = 0
								Frame27.Size = UDim2.new(1, 4, 0, 3)
								Frame27.Position = UDim2.new(0, -2, 0, 0)
								Frame27.ZIndex = 202
								Frame27.Parent = Frame26
								Instance.new("UICorner", Frame27).CornerRadius = UDim.new(0, 2)

								local Frame28 = Instance.new("Frame")

								Frame28.Name = "SVPicker"
								Frame28.BackgroundColor3 = Color3.fromHSV(0, 1, 1)
								Frame28.BorderSizePixel = 0
								Frame28.Position = UDim2.new(0, 10, 0, 10)
								Frame28.Size = UDim2.new(0, 135, 0, 140)
								Frame28.ZIndex = 201
								Frame28.Parent = Frame25
								Instance.new("UICorner", Frame28).CornerRadius = UDim.new(0, 4)

								local Frame29 = Instance.new("Frame")

								Frame29.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
								Frame29.BorderSizePixel = 0
								Frame29.Size = UDim2.new(1, 0, 1, 0)
								Frame29.ZIndex = 202
								Frame29.Parent = Frame28
								Instance.new("UICorner", Frame29).CornerRadius = UDim.new(0, 4)

								local UIGradient3 = Instance.new("UIGradient")

								UIGradient3.Color = ColorSequence.new({
									ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
									ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))
								})
								UIGradient3.Transparency = NumberSequence.new({
									NumberSequenceKeypoint.new(0, 0),
									NumberSequenceKeypoint.new(1, 1)
								})
								UIGradient3.Parent = Frame29

								local Frame30 = Instance.new("Frame")

								Frame30.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
								Frame30.BorderSizePixel = 0
								Frame30.Size = UDim2.new(1, 0, 1, 0)
								Frame30.ZIndex = 203
								Frame30.Parent = Frame28
								Instance.new("UICorner", Frame30).CornerRadius = UDim.new(0, 4)

								local UIGradient4 = Instance.new("UIGradient")

								UIGradient4.Rotation = 90
								UIGradient4.Color = ColorSequence.new({
									ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
									ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0))
								})
								UIGradient4.Transparency = NumberSequence.new({
									NumberSequenceKeypoint.new(0, 1),
									NumberSequenceKeypoint.new(1, 0)
								})
								UIGradient4.Parent = Frame30

								local Frame31 = Instance.new("Frame")

								Frame31.Name = "SVCursor"
								Frame31.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
								Frame31.BorderSizePixel = 0
								Frame31.Size = UDim2.new(0, 10, 0, 10)
								Frame31.AnchorPoint = Vector2.new(0.5, 0.5)
								Frame31.Position = UDim2.new(1, 0, 0, 0)
								Frame31.ZIndex = 204
								Frame31.Parent = Frame28
								Instance.new("UICorner", Frame31).CornerRadius = UDim.new(1, 0)

								local UIStroke9 = Instance.new("UIStroke")

								UIStroke9.Color = Color3.fromRGB(255, 255, 255)
								UIStroke9.Thickness = 1.5
								UIStroke9.Parent = Frame31

								local Frame32 = Instance.new("Frame")

								Frame32.BackgroundColor3 = ColorDefault
								Frame32.BorderSizePixel = 0
								Frame32.Position = UDim2.new(0, 10, 0, 158)
								Frame32.Size = UDim2.new(0, 40, 0, 22)
								Frame32.ZIndex = 201
								Frame32.Parent = Frame25
								Instance.new("UICorner", Frame32).CornerRadius = UDim.new(0, 4)

								local TextLabel10 = Instance.new("TextLabel")

								TextLabel10.Font = Enum.Font.GothamBold
								TextLabel10.TextSize = 11
								TextLabel10.TextColor3 = Color3.fromRGB(200, 200, 200)
								TextLabel10.BackgroundTransparency = 1
								TextLabel10.Position = UDim2.new(0, 56, 0, 158)
								TextLabel10.Size = UDim2.new(0, 95, 0, 22)
								TextLabel10.ZIndex = 201
								TextLabel10.TextXAlignment = Enum.TextXAlignment.Left
								TextLabel10.Parent = Frame25

								local function createTextBox(p53, p54, p55)
									local Frame33 = Instance.new("Frame")

									Frame33.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
									Frame33.BorderSizePixel = 0
									Frame33.Position = UDim2.new(0, p54, 0, 186)
									Frame33.Size = UDim2.new(0, 50, 0, 20)
									Frame33.ZIndex = 201
									Frame33.Parent = Frame25
									Instance.new("UICorner", Frame33).CornerRadius = UDim.new(0, 4)

									local TextLabel11 = Instance.new("TextLabel")

									TextLabel11.Text = p53
									TextLabel11.Font = Enum.Font.GothamBold
									TextLabel11.TextSize = 9
									TextLabel11.TextColor3 = Color3.fromRGB(150, 150, 150)
									TextLabel11.BackgroundTransparency = 1
									TextLabel11.Size = UDim2.new(0, 14, 1, 0)
									TextLabel11.Position = UDim2.new(0, 3, 0, 0)
									TextLabel11.ZIndex = 202
									TextLabel11.Parent = Frame33

									local TextBox2 = Instance.new("TextBox")

									TextBox2.Font = Enum.Font.GothamBold
									TextBox2.TextSize = 10
									TextBox2.TextColor3 = Color3.fromRGB(230, 230, 230)
									TextBox2.BackgroundTransparency = 1
									TextBox2.Text = tostring(p55)
									TextBox2.Size = UDim2.new(1, -18, 1, 0)
									TextBox2.Position = UDim2.new(0, 16, 0, 0)
									TextBox2.ClearTextOnFocus = false
									TextBox2.ZIndex = 202
									TextBox2.Parent = Frame33

									return TextBox2
								end

								local v357 = createTextBox("R", 10, 255)
								local v358 = createTextBox("G", 65, 255)
								local v359 = createTextBox("B", 120, 255)
								local color3, u361, u362 = Color3.toHSV(ColorDefault)

								local function v363(p56)
									return string.format("#%02X%02X%02X", math.floor(p56.R * 255 + 0.5), math.floor(p56.G * 255 + 0.5), math.floor(p56.B * 255 + 0.5))
								end
								local function v364(p57)
									ColorDefault = p57
									TextButton7.BackgroundColor3 = p57
									Frame32.BackgroundColor3 = p57
									TextLabel10.Text = v363(p57)
									v357.Text = tostring(math.floor(p57.R * 255 + 0.5))
									v358.Text = tostring(math.floor(p57.G * 255 + 0.5))
									v359.Text = tostring(math.floor(p57.B * 255 + 0.5))
									colorpicker.Value = p57
									ConfigData[v297] = {
										r = p57.R,
										g = p57.G,
										b = p57.B
									}
									pcall(v294.ColorCallback, p57)
								end
								local function v365()
									local color32 = Color3.fromHSV(color3, u361, u362)

									Frame28.BackgroundColor3 = Color3.fromHSV(color3, 1, 1)
									Frame31.Position = UDim2.new(u361, -5, 1 - u362, -5)
									Frame27.Position = UDim2.new(0, -2, color3, -1)
									v364(color32)
								end

								v365()

								local function v367()
									local AbsolutePosition = TextButton7.AbsolutePosition
									local v369 = AbsolutePosition.X - 180 + 20
									local v370 = AbsolutePosition.Y + 26

									if ViewportSize.Y - 10 < v370 + 215 then
										v370 = AbsolutePosition.Y - 215 - 4
									end

									if v369 < 4 then
										v369 = 4
									end

									Frame25.Position = UDim2.new(0, v369, 0, v370)
								end

								local u371 = false

								Frame28.InputBegan:Connect(function(input)
									if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
										u371 = true
									end
								end)
								watch(UserInputService.InputEnded,function(input)
									if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
										u371 = false
									end
								end)
								watch(UserInputService.InputChanged,function(input)
									if not u371 then
										return
									end

									if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then
										return
									end

									local v372 = input.Position.Y - Frame28.AbsolutePosition.Y

									u361 = math.clamp((input.Position.X - Frame28.AbsolutePosition.X) / Frame28.AbsoluteSize.X, 0, 1)
									u362 = math.clamp(1 - v372 / Frame28.AbsoluteSize.Y, 0, 1)
									v365()
								end)

								local u373 = false

								Frame26.InputBegan:Connect(function(input)
									if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
										u373 = true
									end
								end)
								watch(UserInputService.InputEnded,function(input)
									if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
										u373 = false
									end
								end)
								watch(UserInputService.InputChanged,function(input)
									if not u373 then
										return
									end

									if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then
										return
									end

									color3 = math.clamp((input.Position.Y - Frame26.AbsolutePosition.Y) / Frame26.AbsoluteSize.Y, 0, 1)
									v365()
								end)

								local function v374()
									local color32 = Color3.new(math.clamp(tonumber(v357.Text) or 0, 0, 255) / 255, math.clamp(tonumber(v358.Text) or 0, 0, 255) / 255, math.clamp(tonumber(v359.Text) or 0, 0, 255) / 255)
									local color33, v377, v378 = Color3.toHSV(color32)

									color3 = color33
									u361 = v377
									u362 = v378
									v365()
								end

								v357.FocusLost:Connect(v374)
								v358.FocusLost:Connect(v374)
								v359.FocusLost:Connect(v374)

								local Frame33 = Instance.new("Frame")

								Frame33.Name = "CPBackdrop"
								Frame33.BackgroundTransparency = 1
								Frame33.Size = UDim2.new(1, 0, 1, 0)
								Frame33.Position = UDim2.new(0, 0, 0, 0)
								Frame33.ZIndex = 199
								Frame33.Visible = false
								Frame33.Parent = ScreenGui2

								local u380 = false
                                local SetPopupOpen

								watch(UserInputService.InputBegan,function(input)
									if not u333 then
										return
									end

									if input.UserInputType ~= Enum.UserInputType.MouseButton1 then
										return
									end

									u380 = false
								end)
								watch(UserInputService.InputChanged,function(input)
									if input.UserInputType == Enum.UserInputType.MouseMovement and (u371 or u373) then
										u380 = true
									end
								end)
								watch(UserInputService.InputEnded,function(input)
									if not u333 then
										return
									end

									if input.UserInputType ~= Enum.UserInputType.MouseButton1 then
										return
									end

									if u380 then
										u380 = false

										return
									end

									local Position = input.Position
									local AbsolutePosition = Frame25.AbsolutePosition
									local AbsoluteSize = Frame25.AbsoluteSize

									if not (Position.X >= AbsolutePosition.X and Position.X <= AbsolutePosition.X + AbsoluteSize.X and Position.Y >= AbsolutePosition.Y and Position.Y <= AbsolutePosition.Y + AbsoluteSize.Y) then
										SetPopupOpen(false)
									end
								end)

								SetPopupOpen = function(p58)
									u333 = p58

									if p58 then
										v367()
									end

									Frame25.Visible = p58
									Frame33.Visible = p58
								end

								TextButton7.MouseButton1Click:Connect(function()
									SetPopupOpen(not u333)
								end)
								colorpicker.Set = function(p59, p60)
									if typeof(p60) ~= "Color3" then
										return
									end

									local color32, v386, v387 = Color3.toHSV(p60)

									color3 = color32
									u361 = v386
									u362 = v387
									v365()
								end
								colorpicker.Get = function()
									return ColorDefault
								end
							end

							Frame23.Name = "ToggleVisual"
							Frame23.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
							Frame23.BackgroundTransparency = 0.92
							Frame23.Size = UDim2.new(0, 30, 0, 15)
							Frame23.LayoutOrder = 2
							Frame23.Parent = Frame22
							UICorner12.CornerRadius = UDim.new(0, 10)
							UICorner12.Parent = Frame23
							UIStroke6.Color = Color3.fromRGB(255, 255, 255)
							UIStroke6.Thickness = 1.5
							UIStroke6.Transparency = 0.9
							UIStroke6.Parent = Frame23
							Frame24.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
							Frame24.Size = UDim2.new(0, 12, 0, 12)
							Frame24.Position = UDim2.new(0, 2, 0.5, -6)
							Frame24.Parent = Frame23
							Instance.new("UICorner", Frame24).CornerRadius = UDim.new(1, 0)
							TextLabel8.Font = Enum.Font.GothamBold
							TextLabel8.Text = v294.Title
                            TextLabel8.TextTruncate=Enum.TextTruncate.AtEnd
							TextLabel8.Name="ToggleTitle"
							TextLabel8.TextSize = 13
							TextLabel8.TextColor3 = Color3.fromRGB(231, 231, 231)
							TextLabel8.TextXAlignment = Enum.TextXAlignment.Left
							TextLabel8.TextYAlignment = Enum.TextYAlignment.Top
							TextLabel8.BackgroundTransparency = 1
							TextLabel8.Position = UDim2.new(0, 10, 0, 8)
							TextLabel8.Size = UDim2.new(1, -160, 0, 13)
							TextLabel8.Parent = Frame21
							TextLabel9.Font = Enum.Font.GothamBold
							TextLabel9.Text = v294.Content
							TextLabel9.TextColor3 = Color3.fromRGB(255, 255, 255)
							TextLabel9.TextSize = 12
							TextLabel9.TextTransparency = 0.6
							TextLabel9.TextXAlignment = Enum.TextXAlignment.Left
							TextLabel9.TextYAlignment = Enum.TextYAlignment.Top
							TextLabel9.BackgroundTransparency = 1
							TextLabel9.Position = UDim2.new(0, 10, 0, 24)
							TextLabel9.Size = UDim2.new(1, -160, 0, 12)
							TextLabel9.TextWrapped = true
							TextLabel9.Parent = Frame21

							local function v388()
                        if closed then return end
								local X = TextLabel9.AbsoluteSize.X

								if X <= 0 then
									X = 350
								end

								local Y = TextService:GetTextSize(TextLabel9.Text, TextLabel9.TextSize, TextLabel9.Font, Vector2.new(X, 1000)).Y

								TextLabel9.Size = UDim2.new(1, -160, 0, Y)
								Frame21.Size = UDim2.new(1, 0, 0, Y + 28)

								if v246 then
									v246()
								end
							end

							TextLabel9:GetPropertyChangedSignal("AbsoluteSize"):Connect(v388)
							v388()
							TextButton6.BackgroundTransparency = 1
							TextButton6.Size = UDim2.new(1, 0, 1, 0)
							TextButton6.ZIndex = 5
							TextButton6.Text = ""
							TextButton6.Parent = Frame21
							TextButton6.Activated:Connect(function()
								if not u303 and (not v294.CanInteract or v294.CanInteract()) then
									t10:Set(not t10.Value)
								end
							end)
							t10.Set = function(p61, p62, p63, p64)
								if not (p63 or t10.Value ~= p62) then
									return
								end

								t10.Value = p62
								ConfigData[v295] = p62

								if p62 then
									TweenService:Create(TextLabel8, TweenInfo.new(0.2), {
										TextColor3 = v76.Color
									}):Play()
									TweenService:Create(Frame24, TweenInfo.new(0.2), {
										Position = UDim2.new(1, -14, 0.5, -6)
									}):Play()
									TweenService:Create(Frame23, TweenInfo.new(0.2), {
										BackgroundColor3 = v76.Color,
										BackgroundTransparency = 0
									}):Play()
									TweenService:Create(UIStroke6, TweenInfo.new(0.2), {
										Transparency = 1
									}):Play()
								else
									TweenService:Create(TextLabel8, TweenInfo.new(0.2), {
										TextColor3 = Color3.fromRGB(231, 231, 231)
									}):Play()
									TweenService:Create(Frame24, TweenInfo.new(0.2), {
										Position = UDim2.new(0, 2, 0.5, -6)
									}):Play()
									TweenService:Create(Frame23, TweenInfo.new(0.2), {
										BackgroundColor3 = Color3.fromRGB(255, 255, 255),
										BackgroundTransparency = 0.92
									}):Play()
									TweenService:Create(UIStroke6, TweenInfo.new(0.2), {
										Transparency = 0.9
									}):Play()
								end

								if not p64 and not closed then v294.Callback(p62) end
							end
							t10.Instance=Frame21; t10.Button=TextButton6
							t10:Set(t10.Value, true, true)
							layoutOrder4 = layoutOrder4 + 1
							Elements[v295] = t10

							if not v294.Colorpicker then
								return t10
							end

							t10.Colorpicker = colorpicker

							return t10, colorpicker
						end,
						AddSlider = function(p65, p66)
							local v391 = p66 or {}

							v391.Title = v391.Title or "Slider"
							v391.Content = v391.Content or ""
							v391.Increment = v391.Increment or 1
							v391.Min = v391.Min or 0
							v391.Max = v391.Max or 100
							v391.Default = v391.Default or 50
							v391.Callback = v391.Callback or function()
							end

							local v392 = "Slider_" .. v391.Title .. ":" .. layoutOrder .. ":" .. layoutOrder3 .. ":" .. layoutOrder4

							if ConfigData[v392] ~= nil then
								v391.Default = ConfigData[v392]
							end

							local t13 = {
								Value = v391.Default
							}
							local Frame21 = Instance.new("Frame")
							local UICorner11 = Instance.new("UICorner")
							local TextLabel8 = Instance.new("TextLabel")
							local TextLabel9 = Instance.new("TextLabel")
							local Frame22 = Instance.new("Frame")
							local UICorner12 = Instance.new("UICorner")
							local TextBox2 = Instance.new("TextBox")
							local Frame23 = Instance.new("Frame")
							local UICorner13 = Instance.new("UICorner")
							local Frame24 = Instance.new("Frame")
							local UICorner14 = Instance.new("UICorner")

							Instance.new("UIStroke")

							local Frame25 = Instance.new("Frame")
							local UICorner15 = Instance.new("UICorner")
							local UIStroke6 = Instance.new("UIStroke")

							Instance.new("UIStroke")
							Frame21.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
							Frame21.BackgroundTransparency = 0.93500000238418579
							Frame21.BorderColor3 = Color3.fromRGB(0, 0, 0)
							Frame21.BorderSizePixel = 0
							Frame21.LayoutOrder = layoutOrder4
							Frame21.Size = UDim2.new(1, 0, 0, 46)
							Frame21.Name = "Slider"
							Frame21.Parent = Frame20
							UICorner11.CornerRadius = UDim.new(0, 4)
							UICorner11.Parent = Frame21
							TextLabel8.Font = Enum.Font.GothamBold
							TextLabel8.Text = v391.Title
                            TextLabel8.TextTruncate=Enum.TextTruncate.AtEnd
							TextLabel8.TextColor3 = Color3.fromRGB(230.77499270439148, 230.77499270439148, 230.77499270439148)
							TextLabel8.TextSize = 13
							TextLabel8.TextXAlignment = Enum.TextXAlignment.Left
							TextLabel8.TextYAlignment = Enum.TextYAlignment.Top
							TextLabel8.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
							TextLabel8.BackgroundTransparency = 0.99900001287460327
							TextLabel8.BorderColor3 = Color3.fromRGB(0, 0, 0)
							TextLabel8.BorderSizePixel = 0
							TextLabel8.Position = UDim2.new(0, 10, 0, 10)
							TextLabel8.Size = UDim2.new(1, -180, 0, 13)
							TextLabel8.Name = "SliderTitle"
							TextLabel8.Parent = Frame21
							TextLabel9.Font = Enum.Font.GothamBold
							TextLabel9.Text = v391.Content
							TextLabel9.TextColor3 = Color3.fromRGB(255, 255, 255)
							TextLabel9.TextSize = 12
							TextLabel9.TextTransparency = 0.60000002384185791
							TextLabel9.TextXAlignment = Enum.TextXAlignment.Left
							TextLabel9.TextYAlignment = Enum.TextYAlignment.Bottom
							TextLabel9.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
							TextLabel9.BackgroundTransparency = 0.99900001287460327
							TextLabel9.BorderColor3 = Color3.fromRGB(0, 0, 0)
							TextLabel9.BorderSizePixel = 0
							TextLabel9.Position = UDim2.new(0, 10, 0, 25)
							TextLabel9.Size = UDim2.new(1, -180, 0, 12)
							TextLabel9.Name = "SliderContent"
							TextLabel9.Parent = Frame21
							TextLabel9.Size = UDim2.new(1, -180, 0, 12 + 12 * (TextLabel9.TextBounds.X // math.max(1,TextLabel9.AbsoluteSize.X)))
							TextLabel9.TextWrapped = true
							Frame21.Size = UDim2.new(1, 0, 0, TextLabel9.AbsoluteSize.Y + 33)
							TextLabel9:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
								TextLabel9.TextWrapped = false
								TextLabel9.Size = UDim2.new(1, -180, 0, 12 + 12 * (TextLabel9.TextBounds.X // math.max(1,TextLabel9.AbsoluteSize.X)))
								Frame21.Size = UDim2.new(1, 0, 0, TextLabel9.AbsoluteSize.Y + 33)
								TextLabel9.TextWrapped = true
								v246()
							end)
							Frame22.AnchorPoint = Vector2.new(0, 0.5)
							Frame22.BackgroundColor3 = v76.Color
							Frame22.BorderColor3 = Color3.fromRGB(0, 0, 0)
							Frame22.BackgroundTransparency = 1
							Frame22.BorderSizePixel = 0
							Frame22.Position = UDim2.new(1, -155, 0.5, 0)
							Frame22.Size = UDim2.new(0, 28, 0, 20)
							Frame22.Name = "SliderInput"
							Frame22.Parent = Frame21
							UICorner12.CornerRadius = UDim.new(0, 2)
							UICorner12.Parent = Frame22
							TextBox2.Font = Enum.Font.GothamBold
							TextBox2.Text = "90"
							TextBox2.TextColor3 = Color3.fromRGB(255, 255, 255)
							TextBox2.TextSize = 12
							TextBox2.TextWrapped = true
							TextBox2.ClearTextOnFocus = false
							TextBox2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
							TextBox2.BackgroundTransparency = 0.99900001287460327
							TextBox2.BorderColor3 = Color3.fromRGB(0, 0, 0)
							TextBox2.BorderSizePixel = 0
							TextBox2.Position = UDim2.new(0, -1, 0, 0)
							TextBox2.Size = UDim2.new(1, 0, 1, 0)
							TextBox2.Parent = Frame22
							Frame23.AnchorPoint = Vector2.new(1, 0.5)
							Frame23.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
							Frame23.BackgroundTransparency = 0.80000001192092896
							Frame23.BorderColor3 = Color3.fromRGB(0, 0, 0)
							Frame23.BorderSizePixel = 0
							Frame23.Position = UDim2.new(1, -20, 0.5, 0)
							Frame23.Size = UDim2.new(0, 100, 0, 3)
							Frame23.Name = "SliderFrame"
							Frame23.Parent = Frame21

							local Frame26 = Instance.new("Frame")

							Frame26.BackgroundTransparency = 1
							Frame26.AnchorPoint = Vector2.new(1, 0.5)
							Frame26.Position = UDim2.new(1, -20, 0.5, 0)
							Frame26.Size = UDim2.new(0, 100, 0, 40)
							Frame26.ZIndex = Frame23.ZIndex + 1
							Frame26.Parent = Frame21
							UICorner13.Parent = Frame23
							Frame24.AnchorPoint = Vector2.new(0, 0.5)
							Frame24.BackgroundColor3 = v76.Color
							Frame24.BorderColor3 = Color3.fromRGB(0, 0, 0)
							Frame24.BorderSizePixel = 0
							Frame24.Position = UDim2.new(0, 0, 0.5, 0)
							Frame24.Size = UDim2.new(0.899999976, 0, 0, 1)
							Frame24.Name = "SliderDraggable"
							Frame24.Parent = Frame23
							UICorner14.Parent = Frame24
							Frame25.AnchorPoint = Vector2.new(1, 0.5)
							Frame25.BackgroundColor3 = v76.Color
							Frame25.BorderColor3 = Color3.fromRGB(0, 0, 0)
							Frame25.BorderSizePixel = 0
							Frame25.Position = UDim2.new(1, 4, 0.5, 0)
							Frame25.Size = UDim2.new(0, 14, 0, 14)
							Frame25.Name = "SliderCircle"
							Frame25.Parent = Frame24
							UICorner15.Parent = Frame25
							UIStroke6.Color = v76.Color
							UIStroke6.Parent = Frame25

							local u409 = false
                            local dragInput

							local function v410(p67, p68)
								if p68 == 0 then
									return p67
								end

								return math.floor(p67 / p68 + 0.5) * p68
							end

							t13.Set = function(p69, p70, silent)
                                p70=tonumber(p70)
                                if not p70 or p70~=p70 or math.abs(p70)==math.huge then p70=t13.Value or v391.Min end
								local value = math.clamp(v410(p70, v391.Increment), v391.Min, v391.Max)

								t13.Value = value
								TextBox2.Text = tostring(value)
								TweenService:Create(Frame24, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
									Size = UDim2.fromScale((v391.Max>v391.Min and (value-v391.Min)/(v391.Max-v391.Min) or 0), 1)
								}):Play()
								if not silent and not closed then v391.Callback(value) end
								ConfigData[v392] = value
							end
							Frame26.InputBegan:Connect(function(input)
                                if u409 or (v391.CanInteract and not v391.CanInteract()) then return end
								if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
									u409 = true;dragInput=input
									TweenService:Create(Frame25, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
										Size = UDim2.new(0, 20, 0, 20)
									}):Play()
									t13:Set(v391.Min + (v391.Max - v391.Min) * math.clamp((input.Position.X - Frame23.AbsolutePosition.X) / math.max(1,Frame23.AbsoluteSize.X), 0, 1), true)
								end
							end)
							watch(UserInputService.InputEnded,function(input)
								if u409 and (input==dragInput or (dragInput.UserInputType==Enum.UserInputType.MouseButton1 and input.UserInputType==Enum.UserInputType.MouseButton1)) then
									u409 = false
									v391.Callback(t13.Value)
									TweenService:Create(Frame25, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
										Size = UDim2.new(0, 14, 0, 14)
									}):Play()
								end
							end)
							watch(UserInputService.InputChanged,function(input)
								if u409 and (not v391.CanInteract or v391.CanInteract()) then
									if input==dragInput or (dragInput.UserInputType==Enum.UserInputType.MouseButton1 and input.UserInputType==Enum.UserInputType.MouseMovement) then
										t13:Set(v391.Min + (v391.Max - v391.Min) * math.clamp((input.Position.X - Frame23.AbsolutePosition.X) / math.max(1,Frame23.AbsoluteSize.X), 0, 1), true)
									end
								end
							end)
							TextBox2.FocusLost:Connect(function()
								local v412 = TextBox2.Text
								local v413 = tonumber(v412)

								if v413 then
									t13:Set(v413)
								else
									TextBox2.Text = tostring(t13.Value)
								end
							end)
							t13.Instance=Frame21;t13.Input=TextBox2;t13.Track=Frame26;t13.TrackVisual=Frame23
							t13:Set(v391.Default,true)
							layoutOrder4 = layoutOrder4 + 1
							t13.Type = "Slider"
							Elements[v392] = t13

							return t13
						end,
						AddInput = function(p71, p72)
							local v414 = p72 or {}

							v414.Title = v414.Title or "Title"
							v414.Placeholder = v414.Placeholder or nil
							v414.Content = v414.Content or ""
							v414.Callback = v414.Callback or function()
							end
							v414.Default = v414.Default or ""

							local v415 = "Input_" .. v414.Title .. ":" .. layoutOrder .. ":" .. layoutOrder3 .. ":" .. layoutOrder4

							if ConfigData[v415] ~= nil then
								v414.Default = ConfigData[v415]
							end

							local t14 = {
								Value = v414.Default
							}
							local Frame21 = Instance.new("Frame")
							local UICorner11 = Instance.new("UICorner")
							local TextLabel8 = Instance.new("TextLabel")
							local TextLabel9 = Instance.new("TextLabel")
							local Frame22 = Instance.new("Frame")
							local UICorner12 = Instance.new("UICorner")
							local TextBox2 = Instance.new("TextBox")

							Frame21.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
							Frame21.BackgroundTransparency = 0.935
							Frame21.BorderColor3 = Color3.fromRGB(0, 0, 0)
							Frame21.BorderSizePixel = 0
							Frame21.LayoutOrder = layoutOrder4
							Frame21.Size = UDim2.new(1, 0, 0, 70)
							Frame21.Name = "Input"
							Frame21.Parent = Frame20
							UICorner11.CornerRadius = UDim.new(0, 4)
							UICorner11.Parent = Frame21
							TextLabel8.Font = Enum.Font.GothamBold
							TextLabel8.Text = v414.Title or "TextBox"
							TextLabel8.TextColor3 = Color3.fromRGB(230, 230, 230)
							TextLabel8.TextSize = 13
							TextLabel8.TextXAlignment = Enum.TextXAlignment.Left
							TextLabel8.TextYAlignment = Enum.TextYAlignment.Top
							TextLabel8.BackgroundTransparency = 1
							TextLabel8.Position = UDim2.new(0, 10, 0, 8)
							TextLabel8.Size = UDim2.new(1, -20, 0, 15)
							TextLabel8.Name = "InputTitle"
							TextLabel8.Parent = Frame21
							TextLabel9.Font = Enum.Font.GothamBold
							TextLabel9.Text = v414.Content
							TextLabel9.TextColor3 = Color3.fromRGB(255, 255, 255)
							TextLabel9.TextSize = 12
							TextLabel9.TextTransparency = 0.6
							TextLabel9.TextXAlignment = Enum.TextXAlignment.Left
							TextLabel9.TextYAlignment = Enum.TextYAlignment.Top
							TextLabel9.BackgroundTransparency = 1
							TextLabel9.Position = UDim2.new(0, 10, 0, 24)
							TextLabel9.Size = UDim2.new(1, -20, 0, 12)
							TextLabel9.TextWrapped = true
							TextLabel9.Name = "InputContent"
							TextLabel9.Parent = Frame21
							Frame22.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
							Frame22.BackgroundTransparency = 0.95
							Frame22.BorderSizePixel = 0
							Frame22.ClipsDescendants = true
							Frame22.Size = UDim2.new(1, -20, 0, 25)
							Frame22.Name = "InputFrame"
							Frame22.Parent = Frame21
							UICorner12.CornerRadius = UDim.new(0, 4)
							UICorner12.Parent = Frame22
							TextBox2.CursorPosition = -1
							TextBox2.Font = Enum.Font.GothamBold
							TextBox2.PlaceholderColor3 = Color3.fromRGB(120, 120, 120)
							TextBox2.PlaceholderText = v414.Placeholder or "Input Here"
							TextBox2.Text = v414.Default
							TextBox2.TextColor3 = Color3.fromRGB(200, 200, 200)
							TextBox2.TextSize = 12
							TextBox2.TextXAlignment = Enum.TextXAlignment.Left
							TextBox2.BackgroundTransparency = 1
							TextBox2.Position = UDim2.new(0, 8, 0, 0)
							TextBox2.Size = UDim2.new(1, -16, 1, 0)
							TextBox2.Name = "InputTextBox"
							TextBox2.Parent = Frame22
							TextBox2.ClearTextOnFocus = false

							local function v424()
                        if closed then return end
								local n15 = 0

								if not v414.Content or v414.Content == "" then
									TextLabel9.Visible = false
								else
									local X = TextLabel9.AbsoluteSize.X

									if X <= 0 then
										X = 350
									end

									n15 = TextService:GetTextSize(TextLabel9.Text, TextLabel9.TextSize, TextLabel9.Font, Vector2.new(X, 1000)).Y
									TextLabel9.Size = UDim2.new(1, -20, 0, n15)
									TextLabel9.Visible = true
								end

								local v427 = 26 + (n15 > 0 and n15 + 6 or 0)

								Frame22.Position = UDim2.new(0, 10, 0, v427)
								Frame21.Size = UDim2.new(1, 0, 0, v427 + 35)

								if v246 then
									v246()
								end
							end

							TextLabel9:GetPropertyChangedSignal("AbsoluteSize"):Connect(v424)
							v424()
							t14.Set = function(p73, p74, silent)
                                p74=p74==nil and "" or tostring(p74)
								TextBox2.Text = p74
								t14.Value = p74
								if not silent and not closed then v414.Callback(p74) end
								ConfigData[v415] = p74
							end
							t14.Instance=Frame21;t14.Input=TextBox2
							t14:Set(t14.Value,true)
							TextBox2.FocusLost:Connect(function()
								t14:Set(TextBox2.Text)
							end)
							layoutOrder4 = layoutOrder4 + 1
							t14.Type = "Input"
							Elements[v415] = t14

							return t14
						end,
						AddDropdown = function(p75, p76)
							local v428 = p76 or {}

							v428.Title = v428.Title or "Title"
							v428.Content = v428.Content or ""
							v428.Multi = v428.Multi or false
							v428.Options = v428.Options or {}
							if v428.Default==nil and v428.Multi then v428.Default={} end
							v428.Callback = v428.Callback or function()
							end

							local v429 = "Dropdown_" .. v428.Title .. ":" .. layoutOrder .. ":" .. layoutOrder3 .. ":" .. layoutOrder4

							if ConfigData[v429] ~= nil then
								v428.Default = ConfigData[v429]
							end

							local t15 = {
								Value = v428.Default,
								Options = v428.Options
							}
							local Frame21 = Instance.new("Frame")
							local TextButton6 = Instance.new("TextButton")
							local UICorner11 = Instance.new("UICorner")
							local TextLabel8 = Instance.new("TextLabel")
							local TextLabel9 = Instance.new("TextLabel")
							local Frame22 = Instance.new("Frame")
							local UICorner12 = Instance.new("UICorner")
							local TextLabel10 = Instance.new("TextLabel")
							local ImageLabel11 = Instance.new("ImageLabel")

							Frame21.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
							Frame21.BackgroundTransparency = 0.935
							Frame21.BorderSizePixel = 0
							Frame21.LayoutOrder = layoutOrder4
							Frame21.Size = UDim2.new(1, 0, 0, 46)
							Frame21.Name = "Dropdown"
							Frame21.Parent = Frame20
							TextButton6.Text = ""
							TextButton6.BackgroundTransparency = 1
							TextButton6.Size = UDim2.new(1, 0, 1, 0)
							TextButton6.Name = "ToggleButton"
							TextButton6.Parent = Frame21
							UICorner11.CornerRadius = UDim.new(0, 4)
							UICorner11.Parent = Frame21
							TextLabel8.Font = Enum.Font.GothamBold
							TextLabel8.Text = v428.Title
                            TextLabel8.TextTruncate=Enum.TextTruncate.AtEnd
							TextLabel8.TextColor3 = Color3.fromRGB(230, 230, 230)
							TextLabel8.TextSize = 13
							TextLabel8.TextXAlignment = Enum.TextXAlignment.Left
							TextLabel8.BackgroundTransparency = 1
							TextLabel8.Position = UDim2.new(0, 10, 0, 10)
							TextLabel8.Size = UDim2.new(1, -180, 0, 13)
							TextLabel8.Name = "DropdownTitle"
							TextLabel8.Parent = Frame21
							TextLabel9.Font = Enum.Font.GothamBold
							TextLabel9.Text = v428.Content
							TextLabel9.TextColor3 = Color3.fromRGB(255, 255, 255)
							TextLabel9.TextSize = 12
							TextLabel9.TextTransparency = 0.6
							TextLabel9.TextWrapped = true
							TextLabel9.TextXAlignment = Enum.TextXAlignment.Left
							TextLabel9.BackgroundTransparency = 1
							TextLabel9.Position = UDim2.new(0, 10, 0, 25)
							TextLabel9.Size = UDim2.new(1, -180, 0, 12)
							TextLabel9.Name = "DropdownContent"
							TextLabel9.Parent = Frame21

							local function v440()
                        if closed then return end
								local n16 = 0

								if not v428.Content or v428.Content == "" then
									TextLabel9.Visible = false
								else
									local X = TextLabel9.AbsoluteSize.X

									if X <= 0 then
										X = 250
									end

									n16 = TextService:GetTextSize(TextLabel9.Text, TextLabel9.TextSize, TextLabel9.Font, Vector2.new(X, 1000)).Y
									TextLabel9.Size = UDim2.new(1, -180, 0, n16)
									TextLabel9.Visible = true
								end

								Frame21.Size = UDim2.new(1, 0, 0, n16 > 0 and n16 + 34 or 38)

								if v246 then
									v246()
								end
							end

							TextLabel9:GetPropertyChangedSignal("AbsoluteSize"):Connect(v440)
							v440()
							Frame22.AnchorPoint = Vector2.new(1, 0.5)
							Frame22.BackgroundTransparency = 0.95
							Frame22.Position = UDim2.new(1, -7, 0.5, 0)
							Frame22.Size = UDim2.new(0, 148, 0, 30)
							Frame22.Name = "SelectOptionsFrame"
							Frame22.LayoutOrder = layoutOrder2
							Frame22.Parent = Frame21
							UICorner12.CornerRadius = UDim.new(0, 4)
							UICorner12.Parent = Frame22
							TextButton6.Activated:Connect(function()
                                if v428.CanInteract and not v428.CanInteract() then return end
								if not Frame13.Visible then
									Frame13.Visible = true
									UIPageLayout2:JumpToIndex(Frame22.LayoutOrder)
									TweenService:Create(Frame13, TweenInfo.new(0.3), {
										BackgroundTransparency = 1
									}):Play()
									TweenService:Create(Frame15, TweenInfo.new(0.3), {
										Position = UDim2.new(1, -11, 0.5, 0)
									}):Play()
								end
							end)
							TextLabel10.Font = Enum.Font.GothamBold
							TextLabel10.Text = v428.Multi and "Select Options" or "Select Option"
							TextLabel10.TextColor3 = Color3.fromRGB(255, 255, 255)
							TextLabel10.TextSize = 12
							TextLabel10.TextTransparency = 0.6
							TextLabel10.TextXAlignment = Enum.TextXAlignment.Left
							TextLabel10.AnchorPoint = Vector2.new(0, 0.5)
							TextLabel10.BackgroundTransparency = 1
							TextLabel10.Position = UDim2.new(0, 5, 0.5, 0)
							TextLabel10.Size = UDim2.new(1, -30, 1, -8)
							TextLabel10.Name = "OptionSelecting"
							TextLabel10.Parent = Frame22
							ImageLabel11.Image = "rbxassetid://16851841101"
							ImageLabel11.ImageColor3 = Color3.fromRGB(230, 230, 230)
							ImageLabel11.AnchorPoint = Vector2.new(1, 0.5)
							ImageLabel11.BackgroundTransparency = 1
							ImageLabel11.Position = UDim2.new(1, 0, 0.5, 0)
							ImageLabel11.Size = UDim2.new(0, 25, 0, 25)
							ImageLabel11.Name = "OptionImg"
							ImageLabel11.Parent = Frame22

							local Frame23 = Instance.new("Frame")

							Frame23.Size = UDim2.new(1, 0, 1, 0)
							Frame23.BackgroundTransparency = 1
							Frame23.LayoutOrder=layoutOrder2
							Frame23.Parent = Folder2

							local TextBox2 = Instance.new("TextBox")

							TextBox2.PlaceholderText = "Search"
							TextBox2.Font = Enum.Font.Gotham
							TextBox2.Text = ""
							TextBox2.TextSize = 12
							TextBox2.TextColor3 = Color3.fromRGB(255, 255, 255)
							TextBox2.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
							TextBox2.BackgroundTransparency = 0.9
							TextBox2.BorderSizePixel = 0
							TextBox2.Size = UDim2.new(1, 0, 0, 25)
							TextBox2.Position = UDim2.new(0, 0, 0, 0)
							TextBox2.ClearTextOnFocus = false
							TextBox2.Name = "SearchBox"
							TextBox2.Parent = Frame23

							local ScrollingFrame3 = Instance.new("ScrollingFrame")

							ScrollingFrame3.Size = UDim2.new(1, 0, 1, -30)
							ScrollingFrame3.Position = UDim2.new(0, 0, 0, 30)
							ScrollingFrame3.ScrollBarImageTransparency = 1
							ScrollingFrame3.BorderSizePixel = 0
							ScrollingFrame3.BackgroundTransparency = 1
							ScrollingFrame3.ScrollBarThickness = 0
							ScrollingFrame3.CanvasSize = UDim2.new(0, 0, 0, 0)
							ScrollingFrame3.Name = "ScrollSelect"
							ScrollingFrame3.Parent = Frame23

							local UIListLayout6 = Instance.new("UIListLayout")

							UIListLayout6.Padding = UDim.new(0, 3)
							UIListLayout6.SortOrder = Enum.SortOrder.LayoutOrder
							UIListLayout6.Parent = ScrollingFrame3
							UIListLayout6:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
								ScrollingFrame3.CanvasSize = UDim2.new(0, 0, 0, UIListLayout6.AbsoluteContentSize.Y)
							end)
							TextBox2:GetPropertyChangedSignal("Text"):Connect(function()
								local v447 = string.lower(TextBox2.Text)

								for _, child in pairs(ScrollingFrame3:GetChildren()) do
									if child.Name == "Option" and child:FindFirstChild("OptionText") then
										local v450 = string.lower(child.OptionText.Text)

										child.Visible = v447 == "" or string.find(v450, v447, 1, true)
									end
								end

								ScrollingFrame3.CanvasSize = UDim2.new(0, 0, 0, UIListLayout6.AbsoluteContentSize.Y)
							end)
							t15.Clear = function()
								for _, v in ipairs(ScrollingFrame3:GetChildren()) do
									if v.Name == "Option" then
										v:Destroy()
									end
								end

								t15.Value = v428.Multi and {} or nil
								t15.Options = {}
								TextLabel10.Text = v428.Multi and "Select Options" or "Select Option"
							end
							t15.AddOption = function(p77, p78)
								local SubLabel
								local SubColor
								local text2, Value

								if typeof(p78) == "table" and p78.Label and p78.Value ~= nil then
									text2 = tostring(p78.Label)
									Value = p78.Value
									SubLabel = p78.SubLabel
									SubColor = p78.SubColor
								else
									text2 = tostring(p78)
									Value = p78
								end

								local Frame24 = Instance.new("Frame")
								local TextButton7 = Instance.new("TextButton")
								local TextLabel11 = Instance.new("TextLabel")
								local Frame25 = Instance.new("Frame")
								local UIStroke6 = Instance.new("UIStroke")
								local UICorner13 = Instance.new("UICorner")
								local UICorner14 = Instance.new("UICorner")
								local v464 = SubLabel and 42 or 30

								Frame24.BackgroundTransparency = 1
								Frame24.Size = UDim2.new(1, 0, 0, v464)
								Frame24.Name = "Option"
								Frame24.Parent = ScrollingFrame3
								UICorner14.CornerRadius = UDim.new(0, 3)
								UICorner14.Parent = Frame24
								TextButton7.BackgroundTransparency = 1
								TextButton7.Size = UDim2.new(1, 0, 1, 0)
								TextButton7.Text = ""
								TextButton7.Name = "OptionButton"
								TextButton7.Parent = Frame24
								TextLabel11.Font = Enum.Font.GothamBold
								TextLabel11.Text = text2
								TextLabel11.TextSize = 13
								TextLabel11.TextColor3 = Color3.fromRGB(230, 230, 230)
								TextLabel11.Position = UDim2.new(0, 8, 0, SubLabel and 6 or 8)
								TextLabel11.Size = UDim2.new(1, -100, 0, 13)
								TextLabel11.BackgroundTransparency = 1
								TextLabel11.TextXAlignment = Enum.TextXAlignment.Left
								TextLabel11.Name = "OptionText"
								TextLabel11.Parent = Frame24

								if SubLabel then
									local TextLabel12 = Instance.new("TextLabel")

									TextLabel12.Font = Enum.Font.GothamBold
									TextLabel12.Text = tostring(SubLabel)
									TextLabel12.TextSize = 10
									TextLabel12.TextColor3 = SubColor or Color3.fromRGB(220, 80, 80)
									TextLabel12.Position = UDim2.new(0, 8, 0, 22)
									TextLabel12.Size = UDim2.new(1, -20, 0, 12)
									TextLabel12.BackgroundTransparency = 1
									TextLabel12.TextXAlignment = Enum.TextXAlignment.Left
									TextLabel12.Name = "SubText"
									TextLabel12.Parent = Frame24
								end

								Frame24:SetAttribute("RealValue", Value)
								Frame25.AnchorPoint = Vector2.new(0, 0.5)
								Frame25.BackgroundColor3 = v76.Color
								Frame25.Position = UDim2.new(0, 2, 0.5, 0)
								Frame25.Size = UDim2.new(0, 0, 0, 0)
								Frame25.Name = "ChooseFrame"
								Frame25.Parent = Frame24
								UIStroke6.Color = v76.Color
								UIStroke6.Thickness = 1.6
								UIStroke6.Transparency = 0.999
								UIStroke6.Parent = Frame25
								UICorner13.Parent = Frame25
								TextButton7.Activated:Connect(function()
                                    if v428.CanInteract and not v428.CanInteract() then return end
									if not v428.Multi then
										t15.Value = Value
									elseif table.find(t15.Value, Value) then
										for k, v in pairs(t15.Value) do
											if v == Value then
												table.remove(t15.Value, k)

												break
											end
										end
									else
										table.insert(t15.Value, Value)
									end

									t15:Set(t15.Value)
                                    if not v428.Multi then
                                        Frame13.Visible=false
                                        Frame15.Position=UDim2.new(1,172,.5,0)
                                    end
								end)
							end
							t15.Set = function(p79, p80, silent)
                                local options=t15.Options or {}
                                if v428.Multi then
                                    local items={}
                                    if type(p80)=="table" then
                                        for _,value in ipairs(p80) do
                                            if table.find(options,value) and not table.find(items,value) then table.insert(items,value) end
                                        end
                                    end
                                    t15.Value=items
                                else
                                    local candidate=p80
                                    if type(p80)=="table" then candidate=p80[1] end
                                    t15.Value=nil
                                    if table.find(options,candidate) then t15.Value=candidate end
                                end

								ConfigData[v429] = t15.Value

								local t16 = {}

								for _, v in ipairs(ScrollingFrame3:GetChildren()) do
									if v.Name == "Option" and v:FindFirstChild("OptionText") then
										local attribute = v:GetAttribute("RealValue")

										if v428.Multi and table.find(t15.Value, attribute) or t15.Value == attribute then
											TweenService:Create(v.ChooseFrame, TweenInfo.new(0.2), {
												Size = UDim2.new(0, 1, 0, 12)
											}):Play()
											TweenService:Create(v.ChooseFrame.UIStroke, TweenInfo.new(0.2), {
												Transparency = 0
											}):Play()
											TweenService:Create(v, TweenInfo.new(0.2), {
												BackgroundTransparency = 0.935
											}):Play()
											table.insert(t16, v.OptionText.Text)
										else
											TweenService:Create(v.ChooseFrame, TweenInfo.new(0.1), {
												Size = UDim2.new(0, 0, 0, 0)
											}):Play()
											TweenService:Create(v.ChooseFrame.UIStroke, TweenInfo.new(0.1), {
												Transparency = 0.999
											}):Play()
											TweenService:Create(v, TweenInfo.new(0.1), {
												BackgroundTransparency = 0.999
											}):Play()
										end
									end
								end

								local v473 = #t16 == 0

								TextLabel10.Text = v473 and (v428.Multi and "Select Options" or "Select Option") or table.concat(t16, ", ")

								if v428.Callback and not silent and not closed then
									if v428.Multi then
										v428.Callback(t15.Value)
									else
										v428.Callback(t15.Value)
									end
								end
							end
							t15.SetValue = function(p81, p82)
								p81:Set(p82)
							end
							t15.GetValue = function(p83)
								return p83.Value
							end
							t15.SetValues = function(p84, p85, p86, silent)
								local options = p85 or {}
								local v475 = p86
                                if v475==nil and v428.Multi then v475={} end

								t15:Clear()

								for _, option in ipairs(options) do
									t15:AddOption(option)
								end

								t15.Options = options
								t15:Set(v475,silent)
							end
							t15.Instance=Frame21;t15.Button=TextButton6;t15.OptionsPanel=Frame23
							t15:SetValues(t15.Options, t15.Value,true)
							layoutOrder4 = layoutOrder4 + 1
							layoutOrder2 = layoutOrder2 + 1
							t15.Type = "Dropdown"
							Elements[v429] = t15

							return t15
						end,
						AddDivider = function()
							local Frame21 = Instance.new("Frame")

							Frame21.Name = "Divider"
							Frame21.Parent = Frame20
							Frame21.AnchorPoint = Vector2.new(0.5, 0)
							Frame21.Position = UDim2.new(0.5, 0, 0, 0)
							Frame21.Size = UDim2.new(1, 0, 0, 2)
							Frame21.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
							Frame21.BackgroundTransparency = 0
							Frame21.BorderSizePixel = 0
							Frame21.LayoutOrder = layoutOrder4

							local UIGradient2 = Instance.new("UIGradient")

							UIGradient2.Color = ColorSequence.new({
								ColorSequenceKeypoint.new(0, Color3.fromRGB(20, 20, 20)),
								ColorSequenceKeypoint.new(0.5, v76.Color),
								ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 20, 20))
							})
							UIGradient2.Parent = Frame21

							local UICorner11 = Instance.new("UICorner")

							UICorner11.CornerRadius = UDim.new(0, 2)
							UICorner11.Parent = Frame21
							layoutOrder4 = layoutOrder4 + 1

							return Frame21
						end,
						AddSubSection = function(p87, p88)
							local text2 = p88 or "Sub Section"
							local Frame21 = Instance.new("Frame")

							Frame21.Name = "SubSection"
							Frame21.Parent = Frame20
							Frame21.BackgroundTransparency = 1
							Frame21.Size = UDim2.new(1, 0, 0, 22)
							Frame21.LayoutOrder = layoutOrder4

							local TextLabel8 = Instance.new("TextLabel")

							TextLabel8.Parent = Frame21
							TextLabel8.AnchorPoint = Vector2.new(0, 0.5)
							TextLabel8.Position = UDim2.new(0, 10, 0.5, 0)
							TextLabel8.Size = UDim2.new(1, -20, 1, 0)
							TextLabel8.BackgroundTransparency = 1
							TextLabel8.Font = Enum.Font.GothamBold
							TextLabel8.Text = text2
							TextLabel8.TextColor3 = v76.Color
							TextLabel8.TextSize = 14
							TextLabel8.TextXAlignment = Enum.TextXAlignment.Left
							layoutOrder4 = layoutOrder4 + 1

							return Frame21
						end
					}
				end
			}

			layoutOrder = layoutOrder + 1

			return t7
		end
	}
	local Frame17 = Instance.new("Frame")

	Frame17.Name = "TagList"
	Frame17.AnchorPoint = Vector2.new(1, 0.5)
	Frame17.Position = UDim2.new(1, -68, 0.5, 0)
	Frame17.BackgroundTransparency = 1
	Frame17.AutomaticSize = Enum.AutomaticSize.X
	Frame17.Size = UDim2.new(0, 0, 1, 0)
	Frame17.Parent = Frame3

	local UIListLayout3 = Instance.new("UIListLayout")

	UIListLayout3.FillDirection = Enum.FillDirection.Horizontal
	UIListLayout3.VerticalAlignment = Enum.VerticalAlignment.Center
	UIListLayout3.HorizontalAlignment = Enum.HorizontalAlignment.Right
	UIListLayout3.Padding = UDim.new(0, 4)
	UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout3.Parent = Frame17

	local layoutOrder3 = 0

	t6.Tag = function(p89, p90)
		local v487 = p90 or {}

		v487.Title = v487.Title or "Tag"
		v487.Icon = v487.Icon or ""
		v487.Color = v487.Color or Color3.fromRGB(255, 255, 255)
		v487.Radius = math.clamp(v487.Radius or 13, 0, 13)

		local Frame18 = Instance.new("Frame")

		Frame18.Name = "TagFrame"
		Frame18.BackgroundColor3 = v487.Color
		Frame18.BackgroundTransparency = 0.15
		Frame18.BorderSizePixel = 0
		Frame18.AutomaticSize = Enum.AutomaticSize.X
		Frame18.Size = UDim2.new(0, 0, 0, 22)
		Frame18.LayoutOrder = layoutOrder3
		Frame18.ZIndex = 5
		Frame18.Parent = Frame17

		local UICorner9 = Instance.new("UICorner")

		UICorner9.CornerRadius = UDim.new(0, v487.Radius)
		UICorner9.Parent = Frame18

		local UIStroke5 = Instance.new("UIStroke")

		UIStroke5.Color = v487.Color
		UIStroke5.Thickness = 1.5
		UIStroke5.Transparency = 0.5
		UIStroke5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		UIStroke5.Parent = Frame18

		local UIPadding = Instance.new("UIPadding")

		UIPadding.PaddingLeft = UDim.new(0, 8)
		UIPadding.PaddingRight = UDim.new(0, 8)
		UIPadding.Parent = Frame18

		local UIListLayout4 = Instance.new("UIListLayout")

		UIListLayout4.FillDirection = Enum.FillDirection.Horizontal
		UIListLayout4.VerticalAlignment = Enum.VerticalAlignment.Center
		UIListLayout4.HorizontalAlignment = Enum.HorizontalAlignment.Center
		UIListLayout4.Padding = UDim.new(0, 5)
		UIListLayout4.SortOrder = Enum.SortOrder.LayoutOrder
		UIListLayout4.Parent = Frame18

		local TextLabel6, uDim2New

		if v487.Icon == "" then
			TextLabel6 = Instance.new("TextLabel")
			TextLabel6.Name = "TagLabel"
			TextLabel6.BackgroundTransparency = 1
			TextLabel6.Font = Enum.Font.GothamBold
			TextLabel6.Text = v487.Title
			TextLabel6.TextColor3 = Color3.fromRGB(255, 255, 255)
			TextLabel6.TextSize = 12
			TextLabel6.AutomaticSize = Enum.AutomaticSize.X
			uDim2New = UDim2.new
		else
			local ImageLabel9 = Instance.new("ImageLabel")

			ImageLabel9.Name = "TagIcon"
			ImageLabel9.BackgroundTransparency = 1
			ImageLabel9.Size = UDim2.new(0, 14, 0, 14)
			ImageLabel9.ZIndex = 6
			ImageLabel9.LayoutOrder = 0

			if t1[v487.Icon] then
				ImageLabel9.Image = t1[v487.Icon]
			else
				ImageLabel9.Image = "rbxassetid://" .. tostring(v487.Icon)
			end

			ImageLabel9.ImageColor3 = Color3.fromRGB(255, 255, 255)
			ImageLabel9.ScaleType = Enum.ScaleType.Fit
			ImageLabel9.Parent = Frame18
			TextLabel6 = Instance.new("TextLabel")
			TextLabel6.Name = "TagLabel"
			TextLabel6.BackgroundTransparency = 1
			TextLabel6.Font = Enum.Font.GothamBold
			TextLabel6.Text = v487.Title
			TextLabel6.TextColor3 = Color3.fromRGB(255, 255, 255)
			TextLabel6.TextSize = 12
			TextLabel6.AutomaticSize = Enum.AutomaticSize.X
			uDim2New = UDim2.new
		end

		TextLabel6.Size = uDim2New(0, 0, 1, 0)
		TextLabel6.ZIndex = 6
		TextLabel6.LayoutOrder = 1
		TextLabel6.Parent = Frame18
		layoutOrder3 = layoutOrder3 + 1

		return {
			Set = function(p91, p92, p93)
				if p92 then
					TextLabel6.Text = p92
				end

				if p93 then
					Frame18.BackgroundColor3 = p93
					UIStroke5.Color = p93
				end
			end,
			Destroy = function()
				Frame18:Destroy()
			end
		}
	end

    t6.Instance=ScreenGui;t6.Body=Frame;t6.Header=Frame3;t6.Search=TextBox
    function t6:Destroy() if ScreenGui.Parent then ScreenGui:Destroy() end end
    function t6:SetVisible(value) if not closed then Frame.Visible=value==true end end
    function t6:Toggle() self:SetVisible(not Frame.Visible) end
    function t6:GetActiveTab()
        local p=UIPageLayout.CurrentPage
        return p and v123(p.LayoutOrder) or nil
    end
    function t6:SetFilter(value) TextBox.Text=value==nil and "" or tostring(value) end
	return t6
end

return t2
