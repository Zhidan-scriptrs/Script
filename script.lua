local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local humanoid = char:WaitForChild("Humanoid")
local root = char:WaitForChild("HumanoidRootPart")

-- GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Parent = screenGui
frame.Size = UDim2.new(0, 150, 0, 150)
frame.Position = UDim2.new(0, 20, 0, 100)
frame.BackgroundColor3 = Color3.fromRGB(30,30,30)

-- BUTTON FUNCTION
local function createButton(text, posY)
	local btn = Instance.new("TextButton")
	btn.Parent = frame
	btn.Size = UDim2.new(1, 0, 0, 40)
	btn.Position = UDim2.new(0, 0, 0, posY)
	btn.Text = text .. " OFF"
	btn.BackgroundColor3 = Color3.fromRGB(80,80,80)
	return btn
end

local flyBtn = createButton("Fly", 0)
local noclipBtn = createButton("Noclip", 50)
local godBtn = createButton("God", 100)

local RunService = game:GetService("RunService")

-- STATES
local fly = false
local noclip = false
local god = false
local speed = 67

-- BUTTON EVENTS
flyBtn.MouseButton1Click:Connect(function()
	fly = not fly
	flyBtn.Text = "Fly " .. (fly and "ON" or "OFF")
end)

noclipBtn.MouseButton1Click:Connect(function()
	noclip = not noclip
	noclipBtn.Text = "Noclip " .. (noclip and "ON" or "OFF")
end)

godBtn.MouseButton1Click:Connect(function()
	god = not god
	godBtn.Text = "God " .. (god and "ON" or "OFF")
end)

-- FLY
RunService.RenderStepped:Connect(function()
	if fly then
		root.Velocity = workspace.CurrentCamera.CFrame.LookVector * speed
	end
end)

-- NOCLIP
RunService.Stepped:Connect(function()
	if noclip then
		for _, part in pairs(char:GetDescendants()) do
			if part:IsA("BasePart") then
				part.CanCollide = false
			end
		end
	end
end)

-- GOD MODE
humanoid.HealthChanged:Connect(function()
	if god then
		humanoid.Health = humanoid.MaxHealth
	end
end)
