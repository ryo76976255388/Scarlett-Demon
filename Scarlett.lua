# Scarlett-Demon
-- ============================================
-- SCARLETT EVADE V2.0 - DELTA MOBILE EDITION
-- ============================================
-- By: Nippon @ Scarlett Demon
-- Compatible: Delta, Arceus X, Hydrogen
-- ============================================

-- Jangan pake getgenv(), pake _G aja
_G.ScarlettLoaded = true
_G.ScarlettVersion = "2.0 Delta"

-- Services
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- Tunggu sampai player masuk
repeat wait() until LocalPlayer and LocalPlayer.Character

-- Pake PlayerGui, bukan CoreGui (biar work di Delta)
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ScarlettDemonGUI"
ScreenGui.Parent = LocalPlayer:FindFirstChild("PlayerGui") or LocalPlayer.PlayerGui
ScreenGui.ResetOnSpawn = false

-- Theme
local Theme = {
    Background = Color3.fromRGB(5, 5, 15),
    Accent = Color3.fromRGB(147, 112, 219),
    Text = Color3.fromRGB(255, 255, 255),
    Button = Color3.fromRGB(30, 30, 50)
}

-- Main Frame
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 500, 0, 400)
MainFrame.Position = UDim2.new(0.5, -250, 0.5, -200)
MainFrame.BackgroundColor3 = Theme.Background
MainFrame.BackgroundTransparency = 0.1
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

-- Corner
local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 8)
Corner.Parent = MainFrame

-- Title Bar
local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 30)
TitleBar.BackgroundColor3 = Color3.fromRGB(20, 20, 40)
TitleBar.BorderSizePixel = 0
TitleBar.Parent = MainFrame

local TitleBarCorner = Instance.new("UICorner")
TitleBarCorner.CornerRadius = UDim.new(0, 8)
TitleBarCorner.Parent = TitleBar

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -40, 1, 0)
Title.Position = UDim2.new(0, 10, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "🔥 SCARLETT EVADE - DELTA"
Title.TextColor3 = Theme.Accent
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TitleBar

-- Close Button
local CloseButton = Instance.new("TextButton")
CloseButton.Size = UDim2.new(0, 30, 0, 30)
CloseButton.Position = UDim2.new(1, -30, 0, 0)
CloseButton.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
CloseButton.Text = "X"
CloseButton.TextColor3 = Color3.new(1, 1, 1)
CloseButton.Font = Enum.Font.GothamBold
CloseButton.TextSize = 16
CloseButton.BorderSizePixel = 0
CloseButton.Parent = TitleBar

CloseButton.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- ============================================
-- 🌌 GALAXY BACKGROUND (VERSI RINGAN)
-- ============================================
local Stars = {}

for i = 1, 50 do
    local star = Instance.new("Frame")
    star.Name = "Star" .. i
    star.Size = UDim2.new(0, math.random(1, 2), 0, math.random(1, 2))
    star.Position = UDim2.new(0, math.random(0, 500), 0, math.random(0, 400))
    star.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    star.BackgroundTransparency = math.random(0.3, 0.7)
    star.BorderSizePixel = 0
    star.Parent = MainFrame
    
    table.insert(Stars, {
        Object = star,
        Speed = math.random(1, 2),
        Direction = Vector2.new(math.random(-1, 1), math.random(-1, 1))
    })
end

-- Animasi bintang pake spawn (lebih ringan dari Tween)
spawn(function()
    while ScreenGui and ScreenGui.Parent do
        wait(0.2)
        for _, star in pairs(Stars) do
            if star.Object and star.Object.Parent then
                local pos = star.Object.Position
                local newX = (pos.X.Offset + star.Direction.X * star.Speed) % 500
                local newY = (pos.Y.Offset + star.Direction.Y * star.Speed) % 400
                star.Object.Position = UDim2.new(0, newX, 0, newY)
            end
        end
    end
end)

-- ============================================
-- 👤 PROFILE
-- ============================================
local ProfileFrame = Instance.new("Frame")
ProfileFrame.Size = UDim2.new(1, 0, 1, -30)
ProfileFrame.Position = UDim2.new(0, 0, 0, 30)
ProfileFrame.BackgroundTransparency = 1
ProfileFrame.Parent = MainFrame

local ProfileImage = Instance.new("ImageLabel")
ProfileImage.Size = UDim2.new(0, 80, 0, 80)
ProfileImage.Position = UDim2.new(0.5, -40, 0.1, 0)
ProfileImage.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
ProfileImage.BackgroundTransparency = 0.3
ProfileImage.Image = "https://www.roblox.com/headshot-thumbnail/image?userId=" .. LocalPlayer.UserId .. "&width=420&height=420&format=png"
ProfileImage.Parent = ProfileFrame

local ProfileCorner = Instance.new("UICorner")
ProfileCorner.CornerRadius = UDim.new(0, 40)
ProfileCorner.Parent = ProfileImage

-- Welcome Text
local WelcomeText = Instance.new("TextLabel")
WelcomeText.Text = "Welcome, " .. LocalPlayer.Name
WelcomeText.Size = UDim2.new(1, 0, 0, 30)
WelcomeText.Position = UDim2.new(0, 0, 0, 100)
WelcomeText.BackgroundTransparency = 1
WelcomeText.TextColor3 = Theme.Text
WelcomeText.Font = Enum.Font.GothamBold
WelcomeText.TextSize = 18
WelcomeText.Parent = ProfileFrame

-- ============================================
-- 🎮 FEATURES BUTTONS
-- ============================================
local Features = {
    {Name = "🔁 Auto Slide", Color = Color3.fromRGB(50, 150, 250)},
    {Name = "👁️ ESP Knock", Color = Color3.fromRGB(250, 50, 50)},
    {Name = "🤲 Auto Carry", Color = Color3.fromRGB(50, 200, 50)},
    {Name = "🤖 ESP Nexbot", Color = Color3.fromRGB(200, 50, 250)}
}

local FeatureButtons = {}

for i, feature in ipairs(Features) do
    local btn = Instance.new("TextButton")
    btn.Name = feature.Name
    btn.Text = feature.Name .. " [OFF]"
    btn.Size = UDim2.new(0, 200, 0, 40)
    btn.Position = UDim2.new(0.5, -100, 0.3 + (i-1) * 0.12, 0)
    btn.BackgroundColor3 = Theme.Button
    btn.TextColor3 = Theme.Text
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 14
    btn.BorderSizePixel = 0
    btn.Parent = ProfileFrame
    
    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 6)
    btnCorner.Parent = btn
    
    FeatureButtons[feature.Name] = {
        Button = btn,
        Enabled = false,
        Color = feature.Color
    }
end

-- ============================================
-- 🎯 FITUR 1: AUTO SLIDE (VERSI DELTA)
-- ============================================
local SlideConnection = nil

FeatureButtons["🔁 Auto Slide"].Button.MouseButton1Click:Connect(function()
    local btn = FeatureButtons["🔁 Auto Slide"]
    btn.Enabled = not btn.Enabled
    
    if btn.Enabled then
        btn.Button.BackgroundColor3 = btn.Color
        btn.Button.Text = "🔁 Auto Slide [ON]"
        
        SlideConnection = RunService.Heartbeat:Connect(function()
            local char = LocalPlayer.Character
            if char then
                local humanoid = char:FindFirstChild("Humanoid")
                local root = char:FindFirstChild("HumanoidRootPart")
                
                if humanoid and root and humanoid.MoveDirection.Magnitude > 0 then
                    local vel = root.Velocity
                    local dir = humanoid.MoveDirection
                    root.Velocity = Vector3.new(
                        vel.X + dir.X * 80,
                        vel.Y,
                        vel.Z + dir.Z * 80
                    )
                end
            end
        end)
    else
        btn.Button.BackgroundColor3 = Theme.Button
        btn.Button.Text = "🔁 Auto Slide [OFF]"
        if SlideConnection then
            SlideConnection:Disconnect()
            SlideConnection = nil
        end
    end
end)

-- ============================================
-- 👁️ FITUR 2: ESP KNOCK (VERSI RINGAN)
-- ============================================
local ESPObjects = {}

function CreateESP(player)
    if ESPObjects[player] then
        pcall(function() ESPObjects[player]:Destroy() end)
    end
    
    local Billboard = Instance.new("BillboardGui")
    Billboard.Name = "ESP_" .. player.Name
    Billboard.Size = UDim2.new(0, 100, 0, 30)
    Billboard.StudsOffset = Vector3.new(0, 3, 0)
    Billboard.AlwaysOnTop = true
    Billboard.Adornee = player.Character and player.Character:FindFirstChild("Head")
    Billboard.Parent = player.Character and player.Character.Head
    
    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(1, 0, 1, 0)
    Frame.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
    Frame.BackgroundTransparency = 0.3
    Frame.BorderSizePixel = 0
    Frame.Parent = Billboard
    
    local Text = Instance.new("TextLabel")
    Text.Text = "🆘 " .. player.Name
    Text.Size = UDim2.new(1, 0, 1, 0)
    Text.BackgroundTransparency = 1
    Text.TextColor3 = Color3.new(1, 1, 1)
    Text.Font = Enum.Font.GothamBold
    Text.TextSize = 14
    Text.Parent = Frame
    
    ESPObjects[player] = Billboard
end

FeatureButtons["👁️ ESP Knock"].Button.MouseButton1Click:Connect(function()
    local btn = FeatureButtons["👁️ ESP Knock"]
    btn.Enabled = not btn.Enabled
    
    if btn.Enabled then
        btn.Button.BackgroundColor3 = btn.Color
        btn.Button.Text = "👁️ ESP Knock [ON]"
        
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer then
                CreateESP(player)
            end
        end
    else
        btn.Button.BackgroundColor3 = Theme.Button
        btn.Button.Text = "👁️ ESP Knock [OFF]"
        
        for _, esp in pairs(ESPObjects) do
            pcall(function() esp:Destroy() end)
        end
        ESPObjects = {}
    end
end)

-- Update ESP when new player joins
Players.PlayerAdded:Connect(function(player)
    if FeatureButtons["👁️ ESP Knock"].Enabled then
        player.CharacterAdded:Connect(function()
            wait(1)
            CreateESP(player)
        end)
    end
end)

-- ============================================
-- 🤖 FITUR 3: AUTO CARRY (SEDERHANA)
-- ============================================
local CarryConnection = nil

FeatureButtons["🤲 Auto Carry"].Button.MouseButton1Click:Connect(function()
    local btn = FeatureButtons["🤲 Auto Carry"]
    btn.Enabled = not btn.Enabled
    
    if btn.Enabled then
        btn.Button.BackgroundColor3 = btn.Color
        btn.Button.Text = "🤲 Auto Carry [ON]"
        
        CarryConnection = RunService.Heartbeat:Connect(function()
            local char = LocalPlayer.Character
            if char then
                local root = char:FindFirstChild("HumanoidRootPart")
                if root then
                    for _, player in pairs(Players:GetPlayers()) do
                        if player ~= LocalPlayer and player.Character then
                            local targetRoot = player.Character:FindFirstChild("HumanoidRootPart")
                            if targetRoot then
                                local dist = (targetRoot.Position - root.Position).Magnitude
                                if dist < 20 then
                                    -- Check if knocked (game specific)
                                    local knocked = player.Character:FindFirstChild("Knocked") or 
                                                   player.Character:FindFirstChild("Down") or
                                                   player.Character:FindFirstChild("Ragdoll")
                                    if knocked then
                                        targetRoot.CFrame = root.CFrame * CFrame.new(0, 2, -4)
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end)
    else
        btn.Button.BackgroundColor3 = Theme.Button
        btn.Button.Text = "🤲 Auto Carry [OFF]"
        if CarryConnection then
            CarryConnection:Disconnect()
            CarryConnection = nil
        end
    end
end)

-- ============================================
-- 🤖 FITUR 4: ESP NEXBOT (SEDERHANA)
-- ============================================
local NexbotConnection = nil

FeatureButtons["🤖 ESP Nexbot"].Button.MouseButton1Click:Connect(function()
    local btn = FeatureButtons["🤖 ESP Nexbot"]
    btn.Enabled = not btn.Enabled
    
    if btn.Enabled then
        btn.Button.BackgroundColor3 = btn.Color
        btn.Button.Text = "🤖 ESP Nexbot [ON]"
        
        NexbotConnection = RunService.Stepped:Connect(function()
            for _, obj in pairs(workspace:GetChildren()) do
                if obj:IsA("Model") and obj:FindFirstChild("Head") then
                    local name = obj.Name:lower()
                    if name:find("nexbot") or name:find("bot") or name:find("enemy") then
                        local Billboard = Instance.new("BillboardGui")
                        Billboard.Name = "NexbotESP"
                        Billboard.Size = UDim2.new(0, 80, 0, 25)
                        Billboard.StudsOffset = Vector3.new(0, 2, 0)
                        Billboard.AlwaysOnTop = true
                        Billboard.Adornee = obj.Head
                        Billboard.Parent = obj.Head
                        
                        local Frame = Instance.new("Frame")
                        Frame.Size = UDim2.new(1, 0, 1, 0)
                        Frame.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
                        Frame.BackgroundTransparency = 0.4
                        Frame.BorderSizePixel = 0
                        Frame.Parent = Billboard
                        
                        local Text = Instance.new("TextLabel")
                        Text.Text = "🤖 NEXBOT"
                        Text.Size = UDim2.new(1, 0, 1, 0)
                        Text.BackgroundTransparency = 1
                        Text.TextColor3 = Color3.new(1, 1, 1)
                        Text.Font = Enum.Font.GothamBold
                        Text.TextSize = 12
                        Text.Parent = Frame
                        
                        -- Auto destroy after 2 seconds
                        game:GetService("Debris"):AddItem(Billboard, 2)
                    end
                end
            end
        end)
    else
        btn.Button.BackgroundColor3 = Theme.Button
        btn.Button.Text = "🤖 ESP Nexbot [OFF]"
        if NexbotConnection then
            NexbotConnection:Disconnect()
            NexbotConnection = nil
        end
    end
end)

-- ============================================
-- 🔧 UTILITY BUTTONS
-- ============================================
local UtilityFrame = Instance.new("Frame")
UtilityFrame.Size = UDim2.new(1, 0, 0, 40)
UtilityFrame.Position = UDim2.new(0, 0, 1, -40)
UtilityFrame.BackgroundTransparency = 1
UtilityFrame.Parent = ProfileFrame

local RejoinBtn = Instance.new("TextButton")
RejoinBtn.Size = UDim2.new(0, 100, 0, 30)
RejoinBtn.Position = UDim2.new(0.5, -110, 0, 5)
RejoinBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
RejoinBtn.Text = "🔄 Rejoin"
RejoinBtn.TextColor3 = Theme.Text
RejoinBtn.Font = Enum.Font.GothamBold
RejoinBtn.TextSize = 12
RejoinBtn.BorderSizePixel = 0
RejoinBtn.Parent = UtilityFrame

local RejoinCorner = Instance.new("UICorner")
RejoinCorner.CornerRadius = UDim.new(0, 4)
RejoinCorner.Parent = RejoinBtn

RejoinBtn.MouseButton1Click:Connect(function()
    game:GetService("TeleportService"):Teleport(game.PlaceId, LocalPlayer)
end)

local DestroyBtn = Instance.new("TextButton")
DestroyBtn.Size = UDim2.new(0, 100, 0, 30)
DestroyBtn.Position = UDim2.new(0.5, 10, 0, 5)
DestroyBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
DestroyBtn.Text = "🗑️ Destroy"
DestroyBtn.TextColor3 = Theme.Text
DestroyBtn.Font = Enum.Font.GothamBold
DestroyBtn.TextSize = 12
DestroyBtn.BorderSizePixel = 0
DestroyBtn.Parent = UtilityFrame

local DestroyCorner = Instance.new("UICorner")
DestroyCorner.CornerRadius = UDim.new(0, 4)
DestroyCorner.Parent = DestroyBtn

DestroyBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- ============================================
-- 🛡️ ANTI AFK (UNTUK MOBILE)
-- ============================================
LocalPlayer.Idled:Connect(function()
    local VirtualUser = game:GetService("VirtualUser")
    VirtualUser:Button2Down(Vector2.new(0, 0), Camera.CFrame)
    wait(1)
    VirtualUser:Button2Up(Vector2.new(0, 0), Camera.CFrame)
end)

-- ============================================
-- ✅ INITIALIZE
-- ============================================
print("🔥 SCARLETT EVADE - DELTA EDITION LOADED!")
print("👤 User: " .. LocalPlayer.Name)
print("📱 Platform: Mobile/Delta")

-- Notifikasi
local Notification = Instance.new("TextLabel")
Notification.Size = UDim2.new(0, 300, 0, 50)
Notification.Position = UDim2.new(0.5, -150, 0.5, -25)
Notification.BackgroundColor3 = Theme.Accent
Notification.BackgroundTransparency = 0.2
Notification.Text = "✅ SCARLETT EVADE LOADED!"
Notification.TextColor3 = Theme.Text
Notification.Font = Enum.Font.GothamBold
Notification.TextSize = 16
Notification.ZIndex = 10
Notification.Parent = ScreenGui

local NotifCorner = Instance.new("UICorner")
NotifCorner.CornerRadius = UDim.new(0, 8)
NotifCorner.Parent = Notification

-- Auto destroy notif
wait(3)
Notification:Destroy()
