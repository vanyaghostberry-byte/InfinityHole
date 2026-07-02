-- ============================================
--       INFINITY HOLE - FULL SOFT
--          JJS SCRIPT WITH GUI
-- ============================================

local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local tweenService = game:GetService("TweenService")
local userInput = game:GetService("UserInputService")
local playerGui = player:WaitForChild("PlayerGui")

-- Удаляем старый GUI
if playerGui:FindFirstChild("InfinityHole") then
    playerGui:FindFirstChild("InfinityHole"):Destroy()
end

-- ============ ПЕРЕМЕННЫЕ ДЛЯ ФУНКЦИЙ ============
local flyEnabled = false
local speedHackEnabled = false
local noclipEnabled = false
local espEnabled = false
local flySpeed = 50
local speedMultiplier = 2
local flyBodyVelocity = nil
local flyBodyGyro = nil

-- ============ СОЗДАЕМ GUI ============
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "InfinityHole"
screenGui.Parent = playerGui
screenGui.ResetOnSpawn = false

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 420, 0, 500)
frame.Position = UDim2.new(0.5, -210, 0.5, -250)
frame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
frame.BackgroundTransparency = 0.05
frame.BorderSizePixel = 3
frame.BorderColor3 = Color3.fromRGB(255, 255, 255)
frame.Active = true
frame.Draggable = true
frame.ClipsDescendants = true
frame.Parent = screenGui

local uiCorner = Instance.new("UICorner")
uiCorner.CornerRadius = UDim.new(0, 12)
uiCorner.Parent = frame

-- ============ ЗАГОЛОВОК ============
local titleBar = Instance.new("Frame")
titleBar.Size = UDim2.new(1, 0, 0, 45)
titleBar.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
titleBar.BackgroundTransparency = 0
titleBar.BorderSizePixel = 0
titleBar.Parent = frame

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 12)
titleCorner.Parent = titleBar

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -50, 1, 0)
title.Position = UDim2.new(0, 10, 0, 0)
title.BackgroundTransparency = 1
title.Text = "🔥  INFINITY HOLE"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 20
title.TextXAlignment = Enum.TextXAlignment.Left
title.Font = Enum.Font.GothamBold
title.Parent = titleBar

-- Кнопка закрытия
local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 30, 0, 30)
closeBtn.Position = UDim2.new(1, -40, 0, 7)
closeBtn.BackgroundColor3 = Color3.fromRGB(200, 40, 40)
closeBtn.BackgroundTransparency = 0
closeBtn.Text = "✕"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.TextSize = 18
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Parent = titleBar

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 8)
closeCorner.Parent = closeBtn

closeBtn.MouseButton1Click:Connect(function()
    if flyEnabled then toggleFly() end
    screenGui:Destroy()
end)

-- ============ ФУНКЦИИ ============

-- FLY
local function toggleFly()
    flyEnabled = not flyEnabled
    local rootPart = character:FindFirstChild("HumanoidRootPart")
    if not rootPart then return end
    
    if flyEnabled then
        flyBodyVelocity = Instance.new("BodyVelocity")
        flyBodyVelocity.MaxForce = Vector3.new(1, 1, 1) * 4000
        flyBodyVelocity.Velocity = Vector3.new(0, 0, 0)
        flyBodyVelocity.Parent = rootPart
        
        flyBodyGyro = Instance.new("BodyGyro")
        flyBodyGyro.MaxTorque = Vector3.new(1, 1, 1) * 4000
        flyBodyGyro.Parent = rootPart
        
        humanoid.PlatformStand = true
        
        local cam = workspace.CurrentCamera
        userInput.InputBegan:Connect(function(input)
            if input.KeyCode == Enum.KeyCode.Space and flyEnabled then
                flyBodyVelocity.Velocity = Vector3.new(0, flySpeed, 0)
            end
        end)
        
        game:GetService("RunService").Heartbeat:Connect(function()
            if not flyEnabled or not rootPart then return end
20:53


local moveDirection = Vector3.new(0, 0, 0)
            if userInput:IsKeyDown(Enum.KeyCode.W) then moveDirection = moveDirection + cam.CFrame.LookVector end
            if userInput:IsKeyDown(Enum.KeyCode.S) then moveDirection = moveDirection - cam.CFrame.LookVector end
            if userInput:IsKeyDown(Enum.KeyCode.A) then moveDirection = moveDirection - cam.CFrame.RightVector end
            if userInput:IsKeyDown(Enum.KeyCode.D) then moveDirection = moveDirection + cam.CFrame.RightVector end
            if userInput:IsKeyDown(Enum.KeyCode.Space) then moveDirection = moveDirection + Vector3.new(0, 1, 0) end
            if userInput:IsKeyDown(Enum.KeyCode.LeftShift) then moveDirection = moveDirection - Vector3.new(0, 1, 0) end
            
            if moveDirection.Magnitude > 0 then
                moveDirection = moveDirection.Unit * flySpeed
            end
            flyBodyVelocity.Velocity = moveDirection
        end)
    else
        if flyBodyVelocity then flyBodyVelocity:Destroy() end
        if flyBodyGyro then flyBodyGyro:Destroy() end
        humanoid.PlatformStand = false
    end
end

-- SPEED HACK
local function toggleSpeed()
    speedHackEnabled = not speedHackEnabled
    if speedHackEnabled then
        humanoid.WalkSpeed = 16 * speedMultiplier
    else
        humanoid.WalkSpeed = 16
    end
end

-- NOCLIP
local function toggleNoclip()
    noclipEnabled = not noclipEnabled
    if noclipEnabled then
        character:FindFirstChild("HumanoidRootPart").CanCollide = false
        game:GetService("RunService").Stepped:Connect(function()
            if noclipEnabled and character and character:FindFirstChild("HumanoidRootPart") then
                for _, part in pairs(character:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            end
        end)
    else
        for _, part in pairs(character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = true
            end
        end
    end
end

-- ============ СОЗДАЕМ КНОПКИ ============
local toggles = {}
local toggleNames = {"🪁  FLY", "💨  SPEED", "🚫  NOCLIP", "👁️  ESP"}
local toggleStates = {false, false, false, false}

for i, name in ipairs(toggleNames) do
    local yPos = 55 + (i-1) * 55
    
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.9, 0, 0, 40)
    btn.Position = UDim2.new(0.05, 0, 0, yPos)
    btn.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
    btn.BackgroundTransparency = 0
    btn.Text = name .. " [OFF]"
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextSize = 15
    btn.Font = Enum.Font.GothamBold
    btn.Parent = frame
    
    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 8)
    btnCorner.Parent = btn
    
    toggles[i] = btn
end

-- ============ ОБРАБОТЧИКИ КНОПОК ============
toggles[1].MouseButton1Click:Connect(function()
    toggleStates[1] = not toggleStates[1]
    toggles[1].Text = "🪁  FLY [" .. (toggleStates[1] and "ON" or "OFF") .. "]"
    toggles[1].BackgroundColor3 = toggleStates[1] and Color3.fromRGB(0, 200, 50) or Color3.fromRGB(50, 50, 70)
    toggleFly()
end)

toggles[2].MouseButton1Click:Connect(function()
    toggleStates[2] = not toggleStates[2]
    toggles[2].Text = "💨  SPEED [" .. (toggleStates[2] and "ON" or "OFF") .. "]"
    toggles[2].BackgroundColor3 = toggleStates[2] and Color3.fromRGB(0, 200, 50) or Color3.fromRGB(50, 50, 70)
    toggleSpeed()
end)

toggles[3].MouseButton1Click:Connect(function()
    toggleStates[3] = not toggleStates[3]
    toggles[3].Text = "🚫  NOCLIP [" .. (toggleStates[3] and "ON" or "OFF") .. "]"
    toggles[3].BackgroundColor3 = toggleStates[3] and Color3.fromRGB(0, 200, 50) or Color3.fromRGB(50, 50, 70)
    toggleNoclip()
end)

toggles[4].MouseButton1Click:Connect(function()
    toggleStates[4] = not toggleStates[4]
20:53
toggles[4].Text = "👁️  ESP [" .. (toggleStates[4] and "ON" or "OFF") .. "]"
    toggles[4].BackgroundColor3 = toggleStates[4] and Color3.fromRGB(0, 200, 50) or Color3.fromRGB(50, 50, 70)
    toggleESP()
end)

-- ============ ДОПОЛНИТЕЛЬНЫЕ КНОПКИ ============

-- Слайдер скорости флая
local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.new(0.4, 0, 0, 30)
speedLabel.Position = UDim2.new(0.05, 0, 0, 280)
speedLabel.BackgroundTransparency = 1
speedLabel.Text = "FLY SPEED: 50"
speedLabel.TextColor3 = Color3.fromRGB(200, 200, 210)
speedLabel.TextSize = 14
speedLabel.Font = Enum.Font.Gotham
speedLabel.TextXAlignment = Enum.TextXAlignment.Left
speedLabel.Parent = frame

local speedSlider = Instance.new("TextBox")
speedSlider.Size = UDim2.new(0.3, 0, 0, 30)
speedSlider.Position = UDim2.new(0.5, 0, 0, 280)
speedSlider.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
speedSlider.BackgroundTransparency = 0
speedSlider.Text = "50"
speedSlider.TextColor3 = Color3.fromRGB(255, 255, 255)
speedSlider.TextSize = 14
speedSlider.Font = Enum.Font.GothamBold
speedSlider.Parent = frame

local sliderCorner = Instance.new("UICorner")
sliderCorner.CornerRadius = UDim.new(0, 8)
sliderCorner.Parent = speedSlider

speedSlider.FocusLost:Connect(function()
    local num = tonumber(speedSlider.Text)
    if num then
        flySpeed = math.clamp(num, 10, 200)
        speedLabel.Text = "FLY SPEED: " .. flySpeed
        speedSlider.Text = tostring(flySpeed)
    else
        speedSlider.Text = tostring(flySpeed)
    end
end)

-- INFINITE JUMP
local jumpBtn = Instance.new("TextButton")
jumpBtn.Size = UDim2.new(0.9, 0, 0, 40)
jumpBtn.Position = UDim2.new(0.05, 0, 0, 330)
jumpBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
jumpBtn.BackgroundTransparency = 0
jumpBtn.Text = "🦘  INFINITE JUMP [OFF]"
jumpBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
jumpBtn.TextSize = 15
jumpBtn.Font = Enum.Font.GothamBold
jumpBtn.Parent = frame

local jumpCorner = Instance.new("UICorner")
jumpCorner.CornerRadius = UDim.new(0, 8)
jumpCorner.Parent = jumpBtn

local infJumpEnabled = false
local jumpConnection = nil

jumpBtn.MouseButton1Click:Connect(function()
    infJumpEnabled = not infJumpEnabled
    jumpBtn.Text = "🦘  INFINITE JUMP [" .. (infJumpEnabled and "ON" or "OFF") .. "]"
    jumpBtn.BackgroundColor3 = infJumpEnabled and Color3.fromRGB(0, 200, 50) or Color3.fromRGB(50, 50, 70)
    
    if infJumpEnabled then
        jumpConnection = userInput.InputBegan:Connect(function(input)
            if input.KeyCode == Enum.KeyCode.Space and character and character:FindFirstChild("Humanoid") then
                character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
            end
        end)
    else
        if jumpConnection then jumpConnection:Disconnect() end
    end
end)

-- ============ СТАТУС ============
local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -20, 0, 30)
status.Position = UDim2.new(0, 10, 0, 390)
status.BackgroundTransparency = 1
status.Text = "✅ Готов к работе"
status.TextColor3 = Color3.fromRGB(100, 255, 150)
status.TextSize = 14
status.Font = Enum.Font.Gotham
status.TextXAlignment = Enum.TextXAlignment.Center
status.Parent = frame

-- ============ МИГАЮЩАЯ РАМКА ============
local function blinkBorder()
    while frame and frame.Parent do
        frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
        task.wait(0.3)
        frame.BorderColor3 = Color3.fromRGB(255, 255, 255)
        task.wait(0.3)
    end
end
coroutine.wrap(blinkBorder)()

-- ============ ВЫВОД В КОНСОЛЬ ============
print("========================================")
print("🔥  INFINITY HOLE - FULL SOFT")
print("📦 Скрипт успешно загружен!")
print("🪁  FLY - Пробел вверх, Shift вниз")
print("💨  SPEED - Увеличение скорости")
print("🚫  NOCLIP - Проход сквозь стены")
print("👁️  ESP - В разработке")
print("💬  Discord: https://discord.gg/GUJAfcDgbN")
print("========================================")