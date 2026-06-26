-- Firas Hub 2026 Instant Stable Version
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

---------------------------------------------------------
-- Create Main Menu (Instant Spawn)
---------------------------------------------------------
local mainGui = Instance.new("ScreenGui")
mainGui.Name = "FirasAdminGui"
mainGui.ResetOnSpawn = false
mainGui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 280, 0, 360)
frame.Position = UDim2.new(0.1, 0, 0.3, 0)
frame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
frame.BackgroundTransparency = 0.25 -- شفاف أنيق جداً وعصري
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true 
frame.Parent = mainGui

local uiCorner = Instance.new("UICorner")
uiCorner.CornerRadius = UDim.new(0, 16)
uiCorner.Parent = frame

-- Elegant Neon Top Bar
local topBorder = Instance.new("Frame")
topBorder.Size = UDim2.new(1, 0, 0, 4)
topBorder.BackgroundColor3 = Color3.fromRGB(255, 0, 50)
topBorder.BorderSizePixel = 0
topBorder.Parent = frame

-- Titles
local title1 = Instance.new("TextLabel")
title1.Size = UDim2.new(1, 0, 0, 30)
title1.Position = UDim2.new(0, 0, 0, 12)
title1.BackgroundTransparency = 1
title1.Font = Enum.Font.GothamBold
title1.TextSize = 18
title1.TextColor3 = Color3.fromRGB(255, 255, 255)
title1.Text = "تبي تغش ي حلو؟ 🔥"
title1.Parent = frame

local title2 = Instance.new("TextLabel")
title2.Size = UDim2.new(1, 0, 0, 20)
title2.Position = UDim2.new(0, 0, 0, 38)
title2.BackgroundTransparency = 1
title2.Font = Enum.Font.GothamSemibold
title2.TextSize = 13
title2.TextColor3 = Color3.fromRGB(200, 200, 200)
title2.Text = "تفضل الاوامر 🔥🔥"
title2.Parent = frame

-- Helper Function for Buttons
local function createButton(text, position, color)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 240, 0, 42)
    btn.Position = position
    btn.BackgroundColor3 = color
    btn.BackgroundTransparency = 0.15
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 14
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Text = text
    btn.Parent = frame
    
    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 10)
    btnCorner.Parent = btn
    
    return btn
end

local darkRed = Color3.fromRGB(130, 0, 15)
local brightRed = Color3.fromRGB(255, 0, 50)

local speedBtn = createButton("Speed: 16", UDim2.new(0, 20, 0, 80), darkRed)
local flyBtn = createButton("Fly: OFF", UDim2.new(0, 20, 0, 140), darkRed)
local noclipBtn = createButton("Noclip: OFF", UDim2.new(0, 20, 0, 200), darkRed)
local infJumpBtn = createButton("Infinite Jump: OFF", UDim2.new(0, 20, 0, 260), darkRed)

---------------------------------------------------------
-- Safe & Instant Notification System (No Yielding)
---------------------------------------------------------
local function showNotification(text, duration)
    local notifLabel = Instance.new("TextLabel")
    notifLabel.Size = UDim2.new(1, 0, 0.1, 0)
    notifLabel.Position = UDim2.new(0, 0, 0.05, 0) -- يظهر بأعلى الشاشة بشكل فخم
    notifLabel.BackgroundTransparency = 1
    notifLabel.Font = Enum.Font.SourceSansBlack -- خط عريض جداً
    notifLabel.TextSize = 40
    notifLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
    notifLabel.TextStrokeTransparency = 0.2
    notifLabel.TextStrokeColor3 = Color3.fromRGB(50, 0, 0)
    notifLabel.Text = text
    notifLabel.Parent = mainGui
    
    -- Fade out animation
    task.spawn(function()
        task.wait(duration)
        for i = 0, 1, 0.1 do
            notifLabel.TextTransparency = i
            notifLabel.TextStrokeTransparency = i + 0.2
            task.wait(0.05)
        end
        notifLabel:Destroy()
    end)
end

-- تشغيل الكلمات الترحيبية بشكل متتالي وبدون تجميد السكربت
task.spawn(function()
    showNotification("منور ي بطل 🔥", 4)
    task.wait(5)
    showNotification("المطور فراس 🔥", 4)
end)

---------------------------------------------------------
-- Core Features
---------------------------------------------------------

-- 1. Speed Configuration (Up to 100)
local speeds = {16, 35, 70, 100}
local currentSpeedIndex = 1

speedBtn.MouseButton1Click:Connect(function()
    currentSpeedIndex = currentSpeedIndex + 1
    if currentSpeedIndex > #speeds then currentSpeedIndex = 1 end
    local targetSpeed = speeds[currentSpeedIndex]
    speedBtn.Text = "Speed: " .. targetSpeed
    
    if player.Character and player.Character:FindFirstChildOfClass("Humanoid") then
        player.Character:FindFirstChildOfClass("Humanoid").WalkSpeed = targetSpeed
    end
end)

player.CharacterAdded:Connect(function(char)
    local humanoid = char:WaitForChild("Humanoid")
    task.wait(0.5)
    humanoid.WalkSpeed = speeds[currentSpeedIndex]
end)

-- 2. Working Fly System
local flying = false
local speed = 65
local bg, bp

flyBtn.MouseButton1Click:Connect(function()
    flying = not flying
    if flying then
        flyBtn.Text = "Fly: ON"
        flyBtn.BackgroundColor3 = brightRed
        
        local character = player.Character
        local torso = character and character:FindFirstChild("HumanoidRootPart")
        if not torso then return end
        
        bg = Instance.new("BodyGyro", torso)
        bg.maxTorque = Vector3.new(9e9, 9e9, 9e9)
        bg.cframe = torso.CFrame
        
        bp = Instance.new("BodyPosition", torso)
        bp.maxForce = Vector3.new(9e9, 9e9, 9e9)
        bp.position = torso.Position
        
        task.spawn(function()
            local camera = workspace.CurrentCamera
            while flying and character and torso and bg and bp do
                RunService.RenderStepped:Wait()
                local direction = Vector3.new(0,0,0)
                if UserInputService:IsKeyDown(Enum.KeyCode.W) then direction = direction + camera.CFrame.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.S) then direction = direction - camera.CFrame.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.A) then direction = direction - camera.CFrame.RightVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.D) then direction = direction + camera.CFrame.RightVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.Space) then direction = direction + Vector3.new(0,1,0) end
                if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then direction = direction - Vector3.new(0,1,0) end
                
                bp.position = bp.position + (direction * (speed / 30))
                bg.cframe = camera.CFrame
            end
        end)
    else
        flyBtn.Text = "Fly: OFF"
        flyBtn.BackgroundColor3 = darkRed
        if bg then bg:Destroy() end
        if bp then bp:Destroy() end
    end
end)

-- 3. Noclip Feature
local noclip = false
noclipBtn.MouseButton1Click:Connect(function()
    noclip = not noclip
    if noclip then
        noclipBtn.Text = "Noclip: ON"
        noclipBtn.BackgroundColor3 = brightRed
    else
        noclipBtn.Text = "Noclip: OFF"
        noclipBtn.BackgroundColor3 = darkRed
    end
end)

RunService.Stepped:Connect(function()
    if noclip and player.Character then
        for _, part in pairs(player.Character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
end)

-- 4. Infinite Jump Feature
local infJump = false
infJumpBtn.MouseButton1Click:Connect(function()
    infJump = not infJump
    if infJump then
        infJumpBtn.Text = "Infinite Jump: ON"
        infJumpBtn.BackgroundColor3 = brightRed
    else
        infJumpBtn.Text = "Infinite Jump: OFF"
        infJumpBtn.BackgroundColor3 = darkRed
    end
end)

UserInputService.JumpRequest:Connect(function()
    if infJump and player.Character and player.Character:FindFirstChildOfClass("Humanoid") then
        player.Character:FindFirstChildOfClass("Humanoid"):ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)
