local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "SpeedGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 290, 0, 180)
frame.Position = UDim2.new(0.5, -145, 0.5, -90)
frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
frame.BackgroundTransparency = 0.1
frame.Parent = screenGui

Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 18)

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(160, 160, 160)
stroke.Thickness = 1
stroke.Transparency = 0.4
stroke.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 32)
title.BackgroundTransparency = 1
title.Text = "🕹 SPEED GUI"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 16
title.Parent = frame

local dragging = false
local dragStart
local startPos

frame.Active = true

local function update(input)
	local delta = input.Position - dragStart
	frame.Position = UDim2.new(
		startPos.X.Scale,
		startPos.X.Offset + delta.X,
		startPos.Y.Scale,
		startPos.Y.Offset + delta.Y
	)
end

frame.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch then

		dragging = true
		dragStart = input.Position
		startPos = frame.Position

		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
		or input.UserInputType == Enum.UserInputType.Touch) then
		update(input)
	end
end)

local box = Instance.new("TextBox")
box.Size = UDim2.new(0.8, 0, 0, 32)
box.Position = UDim2.new(0.1, 0, 0.35, 0)
box.PlaceholderText = "Speed (e.g. 16)"
box.Text = ""
box.Font = Enum.Font.Gotham
box.TextSize = 14
box.TextColor3 = Color3.fromRGB(255, 255, 255)
box.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
box.Parent = frame

Instance.new("UICorner", box).CornerRadius = UDim.new(0, 10)

local button = Instance.new("TextButton")
button.Size = UDim2.new(0.8, 0, 0, 36)
button.Position = UDim2.new(0.1, 0, 0.7, 0)
button.Text = "BOOST: OFF"
button.Font = Enum.Font.GothamBold
button.TextSize = 15
button.TextColor3 = Color3.fromRGB(255, 255, 255)
button.BackgroundColor3 = Color3.fromRGB(95, 95, 95)
button.Parent = frame

Instance.new("UICorner", button).CornerRadius = UDim.new(0, 10)

local humanoid
local normalSpeed = 16
local enabled = false

local function setCharacter(char)
	humanoid = char:WaitForChild("Humanoid")
	humanoid.WalkSpeed = normalSpeed
end

if player.Character then
	setCharacter(player.Character)
end

player.CharacterAdded:Connect(setCharacter)

button.MouseButton1Click:Connect(function()
	if not humanoid then return end

	enabled = not enabled

	if enabled then
		local speed = tonumber(box.Text)
		if not speed then speed = normalSpeed end

		speed = math.clamp(speed, 1, 500)

		humanoid.WalkSpeed = speed
		button.Text = "BOOST: ON"
		button.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
	else
		humanoid.WalkSpeed = normalSpeed
		button.Text = "BOOST: OFF"
		button.BackgroundColor3 = Color3.fromRGB(95, 95, 95)
	end
end)

local profile = Instance.new("Frame")
profile.Size = UDim2.new(0, 200, 0, 60)
profile.Position = UDim2.new(1, 220, 1, -90)
profile.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
profile.BackgroundTransparency = 0.15
profile.Parent = screenGui

Instance.new("UICorner", profile).CornerRadius = UDim.new(0, 16)

local profileStroke = Instance.new("UIStroke")
profileStroke.Color = Color3.fromRGB(255, 255, 255)
profileStroke.Transparency = 0.85
profileStroke.Parent = profile

local avatar = Instance.new("ImageLabel")
avatar.Size = UDim2.new(0, 42, 0, 42)
avatar.Position = UDim2.new(0, 10, 0.5, -21)
avatar.BackgroundTransparency = 1
avatar.Parent = profile

avatar.Image = Players:GetUserThumbnailAsync(
	player.UserId,
	Enum.ThumbnailType.HeadShot,
	Enum.ThumbnailSize.Size100x100
)

Instance.new("UICorner", avatar).CornerRadius = UDim.new(1, 0)

local name1 = Instance.new("TextLabel")
name1.Size = UDim2.new(1, -60, 0, 16)
name1.Position = UDim2.new(0, 58, 0, 10)
name1.BackgroundTransparency = 1
name1.TextXAlignment = Enum.TextXAlignment.Left
name1.Font = Enum.Font.GothamBold
name1.TextSize = 12
name1.TextColor3 = Color3.fromRGB(255, 255, 255)
name1.Text = player.DisplayName
name1.Parent = profile

local name2 = Instance.new("TextLabel")
name2.Size = UDim2.new(1, -60, 0, 14)
name2.Position = UDim2.new(0, 58, 0, 28)
name2.BackgroundTransparency = 1
name2.TextXAlignment = Enum.TextXAlignment.Left
name2.Font = Enum.Font.Gotham
name2.TextSize = 11
name2.TextColor3 = Color3.fromRGB(170, 170, 170)
name2.Text = "@" .. player.Name
name2.Parent = profile

TweenService:Create(
	profile,
	TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
	{Position = UDim2.new(1, -220, 1, -90)}
):Play()

task.delay(2.5, function()
	local tween = TweenService:Create(
		profile,
		TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.In),
		{Position = UDim2.new(1, 220, 1, -90)}
	)

	tween:Play()
	tween.Completed:Wait()
	profile:Destroy()
end)