-- Rynex Fly - Mobil & Kamera Odaklı
local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local root = character:WaitForChild("HumanoidRootPart")
local humanoid = character:WaitForChild("Humanoid")
local camera = workspace.CurrentCamera

local flying = false
local speed = 50

-- UI OLUŞTURMA
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "RynexFlyMenu"
screenGui.Parent = player:WaitForChild("PlayerGui")
screenGui.ResetOnSpawn = false

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 160, 0, 120)
frame.Position = UDim2.new(0.1, 0, 0.2, 0)
frame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
frame.BorderSizePixel = 2
frame.Active = true
frame.Draggable = true
frame.Parent = screenGui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 25)
title.Text = "Rynex Fly" -- Başlık değiştirildi
title.TextColor3 = Color3.new(1, 1, 1)
title.BackgroundColor3 = Color3.fromRGB(80, 0, 150) -- Rynex için morumsu bir renk
title.Parent = frame

local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(0.8, 0, 0, 35)
toggleBtn.Position = UDim2.new(0.1, 0, 0.3, 0)
toggleBtn.Text = "Uçuş: KAPALI"
toggleBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
toggleBtn.Parent = frame

local speedBtn = Instance.new("TextButton")
speedBtn.Size = UDim2.new(0.8, 0, 0, 35)
speedBtn.Position = UDim2.new(0.1, 0, 0.65, 0)
speedBtn.Text = "Hız: " .. speed
speedBtn.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
speedBtn.TextColor3 = Color3.new(1, 1, 1)
speedBtn.Parent = frame

-- UÇUŞ MEKANİZMASI
local bv, bg

local function startFlying()
    bv = Instance.new("BodyVelocity")
    bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
    bv.Velocity = Vector3.new(0, 0, 0)
    bv.Parent = root
    
    bg = Instance.new("BodyGyro")
    bg.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
    bg.P = 10000
    bg.Parent = root
    
    humanoid.PlatformStand = true
end

local function stopFlying()
    if bv then bv:Destroy() end
    if bg then bg:Destroy() end
    humanoid.PlatformStand = false
end

-- BUTONLAR
toggleBtn.MouseButton1Click:Connect(function()
    flying = not flying
    if flying then
        toggleBtn.Text = "Uçuş: AÇIK"
        toggleBtn.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
        startFlying()
    else
        toggleBtn.Text = "Uçuş: KAPALI"
        toggleBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
        stopFlying()
    end
end)

speedBtn.MouseButton1Click:Connect(function()
    speed = speed + 25
    if speed > 200 then speed = 25 end
    speedBtn.Text = "Hız: " .. speed
end)

-- HAREKET DÖNGÜSÜ
game:GetService("RunService").RenderStepped:Connect(function()
    if flying and bv and bg then
        local moveDir = humanoid.MoveDirection
        
        if moveDir.Magnitude > 0 then
            -- Joystick ile hareket ediliyorsa kameranın baktığı yöne git
            bv.Velocity = camera.CFrame.LookVector * (moveDir.Magnitude * speed)
        else
            -- Dururken havada sabit kal
            bv.Velocity = Vector3.new(0, 0.1, 0)
        end
        
        -- Karakter her zaman kameranın baktığı yöne hizalanır
        bg.CFrame = camera.CFrame
    end
end)
