# Scarlett-Demon
-- SCARLETT DEMON - MAP EVADE SCRIPT
-- Galaxy Theme GUI with Full Features
-- Created by Nippon
-- Version 2.0

-- ==================== ANTI DETECT ====================
getgenv().ScarlettLoaded = true
getgenv().ScarlettVersion = "2.0"
getgenv().ScarlettAuthor = "Nippon"

-- ==================== SERVICES ====================
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- ==================== THEME ====================
local Theme = {
    Background = Color3.fromRGB(5, 5, 15),
    Accent = Color3.fromRGB(147, 112, 219),
    Accent2 = Color3.fromRGB(100, 70, 200),
    Text = Color3.fromRGB(255, 255, 255),
    Text2 = Color3.fromRGB(200, 200, 255),
    Button = Color3.fromRGB(30, 30, 50),
    ButtonHover = Color3.fromRGB(60, 60, 100),
    Success = Color3.fromRGB(50, 200, 50),
    Danger = Color3.fromRGB(255, 50, 50)
}

-- ==================== LIBRARY ====================
local Library = {}
Library.Frames = {}
Library.Toggles = {}

function Library:CreateWindow(title, size)
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "ScarlettDemonGUI"
    ScreenGui.Parent = game:GetService("CoreGui")
    
    local MainFrame = Instance.new("Frame")
    MainFrame.Name = "MainFrame"
    MainFrame.Size = size or UDim2.new(0, 550, 0, 450)
    MainFrame.Position = UDim2.new(0.5, -275, 0.5, -225)
    MainFrame.BackgroundColor3 = Theme.Background
    MainFrame.BorderSizePixel = 0
    MainFrame.Parent = ScreenGui
    
    -- Drop shadow
    local Shadow = Instance.new("ImageLabel")
    Shadow.Name = "Shadow"
    Shadow.Size = UDim2.new(1, 20, 1, 20)
    Shadow.Position = UDim2.new(0, -10, 0, -10)
    Shadow.BackgroundTransparency = 1
    Shadow.Image = "rbxassetid://1316045217"
    Shadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
    Shadow.ImageTransparency = 0.6
    Shadow.ScaleType = Enum.ScaleType.Slice
    Shadow.SliceCenter = Rect.new(10, 10, 118, 118)
    Shadow.Parent = MainFrame
    
    -- Corner
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 8)
    Corner.Parent = MainFrame
    
    return {
        ScreenGui = ScreenGui,
        MainFrame = MainFrame
    }
end

-- ==================== GALAXY BACKGROUND ====================
local Stars = {}
local StarCount = 150

function CreateGalaxy(parent)
    for i = 1, StarCount do
        local star = Instance.new("Frame")
        star.Name = "Star" .. i
        star.Size = UDim2.new(0, math.random(1, 3), 0, math.random(1, 3))
        star.Position = UDim2.new(0, math.random(0, 550), 0, math.random(0, 450))
        star.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        star.BackgroundTransparency = math.random(0.2, 0.8)
        star.BorderSizePixel = 0
        star.Parent = parent
        
        -- Random twinkle effect
        local twinkleTime = math.random(3, 10)
        
        table.insert(Stars, {
            Object = star,
            Speed = math.random(1, 3),
            Direction = Vector2.new(math.random(-1, 1), math.random(-1, 1)),
            Twinkle = twinkleTime,
            OriginalTransparency = star.BackgroundTransparency
        })
    end
    
    -- Animate stars
    spawn(function()
        while wait(0.1) do
            for _, star in pairs(Stars) do
                if star.Object and star.Object.Parent then
                    -- Movement
                    local currentPos = star.Object.Position
                    local newX = (currentPos.X.Offset + star.Direction.X * star.Speed) % 550
                    local newY = (currentPos.Y.Offset + star.Direction.Y * star.Speed) % 450
                    star.Object.Position = UDim2.new(0, newX, 0, newY)
                    
                    -- Twinkle
                    if math.random(1, 100) <= 2 then
                        star.Object.BackgroundTransparency = 0
                        delay(0.1, function()
                            if star.Object then
                                star.Object.BackgroundTransparency = star.OriginalTransparency
                            end
                        end)
                    end
                end
            end
        end
    end)
end

-- ==================== MAIN WINDOW ====================
local Window = Library:CreateWindow("Scarlett Demon v2.0", UDim2.new(0, 550, 0, 450))

-- Create galaxy background
CreateGalaxy(Window.MainFrame)

-- Profile image URLs
local ProfileURLs = {
    MenuOpen = "https://files.catbox.moe/sle5f0.jpg",
    MenuClosed = "https://files.catbox.moe/npyffi.jpg"
}

-- ==================== VARIABLES ====================
local MenuVisible = false
local CurrentTab = "Home"
local Features = {
    AutoSlide = false,
    ESPKnock = false,
    AutoCarry = false,
    ESPNexbot = false
}

-- ==================== COMPONENTS ====================
local Components = {}

-- MAIN MENU BUTTON
Components.MenuButton = Instance.new("TextButton")
Components.MenuButton.Name = "MenuButton"
Components.MenuButton.Text = "⚡ MENU ⚡"
Components.MenuButton.Size = UDim2.new(0, 140, 0, 45)
Components.MenuButton.Position = UDim2.new(0.5, -70, 0, 20)
Components.MenuButton.BackgroundColor3 = Theme.Accent
Components.MenuButton.TextColor3 = Theme.Text
Components.MenuButton.Font = Enum.Font.GothamBold
Components.MenuButton.TextSize = 16
Components.MenuButton.BorderSizePixel = 0
Components.MenuButton.AutoButtonColor = false
Components.MenuButton.Parent = Window.MainFrame

-- Button hover effect
Components.MenuButton.MouseEnter:Connect(function()
    TweenService:Create(Components.MenuButton, TweenInfo.new(0.2), {BackgroundColor3 = Theme.Accent2}):Play()
end)

Components.MenuButton.MouseLeave:Connect(function()
    TweenService:Create(Components.MenuButton, TweenInfo.new(0.2), {BackgroundColor3 = Theme.Accent}):Play()
end)

-- MENU CONTAINER
Components.MenuContainer = Instance.new("Frame")
Components.MenuContainer.Name = "MenuContainer"
Components.MenuContainer.Size = UDim2.new(1, 0, 1, 0)
Components.MenuContainer.BackgroundTransparency = 1
Components.MenuContainer.Visible = false
Components.MenuContainer.Parent = Window.MainFrame

-- PROFILE IMAGE
Components.ProfileImage = Instance.new("ImageLabel")
Components.ProfileImage.Name = "ProfileImage"
Components.ProfileImage.Size = UDim2.new(0, 120, 0, 120)
Components.ProfileImage.Position = UDim2.new(0.5, -60, 0.1, 0)
Components.ProfileImage.BackgroundTransparency = 1
Components.ProfileImage.Image = ProfileURLs.MenuOpen
Components.ProfileImage.Parent = Components.MenuContainer

-- Profile circle mask
local ProfileMask = Instance.new("UICorner")
ProfileMask.CornerRadius = UDim.new(0, 60)
ProfileMask.Parent = Components.ProfileImage

-- WELCOME TEXT
Components.WelcomeText = Instance.new("TextLabel")
Components.WelcomeText.Name = "WelcomeText"
Components.WelcomeText.Text = "Welcome, " .. LocalPlayer.Name
Components.WelcomeText.Size = UDim2.new(0, 300, 0, 35)
Components.WelcomeText.Position = UDim2.new(0.5, -150, 0.3, 0)
Components.WelcomeText.BackgroundTransparency = 1
Components.WelcomeText.TextColor3 = Theme.Text
Components.WelcomeText.Font = Enum.Font.GothamBlack
Components.WelcomeText.TextSize = 20
Components.WelcomeText.Parent = Components.MenuContainer

-- TITLE TEXT
Components.TitleText = Instance.new("TextLabel")
Components.TitleText.Name = "TitleText"
Components.TitleText.Text = "S C A R L E T T  D E M O N"
Components.TitleText.Size = UDim2.new(0, 400, 0, 45)
Components.TitleText.Position = UDim2.new(0.5, -200, 0.4, 0)
Components.TitleText.BackgroundTransparency = 1
Components.TitleText.TextColor3 = Color3.fromRGB(255, 100, 200)
Components.TitleText.Font = Enum.Font.GothamBlack
Components.TitleText.TextSize = 24
Components.TitleText.TextStrokeTransparency = 0.5
Components.TitleText.TextStrokeColor3 = Color3.fromRGB(255, 0, 255)
Components.TitleText.Parent = Components.MenuContainer

-- SUBTITLE TEXT
Components.SubtitleText = Instance.new("TextLabel")
Components.SubtitleText.Name = "SubtitleText"
Components.SubtitleText.Text = "by nippon"
Components.SubtitleText.Size = UDim2.new(0, 300, 0, 30)
Components.SubtitleText.Position = UDim2.new(0.5, -150, 0.48, 0)
Components.SubtitleText.BackgroundTransparency = 1
Components.SubtitleText.TextColor3 = Theme.Text2
Components.SubtitleText.Font = Enum.Font.Gotham
Components.SubtitleText.TextSize = 16
Components.SubtitleText.Parent = Components.MenuContainer

-- ==================== NAVIGATION BUTTONS ====================
local NavButtons = {}
local NavPositions = {0.2, 0.4, 0.6}
local NavNames = {"🏠 HOME", "⚔️ HACKS", "📞 CONTACT"}
local NavTabs = {"Home", "Hacks", "Contact"}

for i = 1, 3 do
    local btn = Instance.new("TextButton")
    btn.Name = NavTabs[i] .. "Button"
    btn.Text = NavNames[i]
    btn.Size = UDim2.new(0, 150, 0, 45)
    btn.Position = UDim2.new(NavPositions[i], -75, 0.6, 0)
    btn.BackgroundColor3 = Theme.Button
    btn.TextColor3 = Theme.Text
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 15
    btn.BorderSizePixel = 0
    btn.AutoButtonColor = false
    btn.Parent = Components.MenuContainer
    
    -- Hover effect
    btn.MouseEnter:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Theme.ButtonHover}):Play()
    end)
    
    btn.MouseLeave:Connect(function()
        if CurrentTab ~= NavTabs[i] then
            TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Theme.Button}):Play()
        end
    end)
    
    NavButtons[NavTabs[i]] = btn
end

-- CLOSE BUTTON
Components.CloseButton = Instance.new("TextButton")
Components.CloseButton.Name = "CloseButton"
Components.CloseButton.Text = "✕"
Components.CloseButton.Size = UDim2.new(0, 40, 0, 40)
Components.CloseButton.Position = UDim2.new(1, -50, 0, 10)
Components.CloseButton.BackgroundColor3 = Theme.Danger
Components.CloseButton.TextColor3 = Theme.Text
Components.CloseButton.Font = Enum.Font.GothamBlack
Components.CloseButton.TextSize = 20
Components.CloseButton.BorderSizePixel = 0
Components.CloseButton.AutoButtonColor = false
Components.CloseButton.Parent = Components.MenuContainer

-- MINIMIZE BUTTON (-)
Components.MinimizeButton = Instance.new("TextButton")
Components.MinimizeButton.Name = "MinimizeButton"
Components.MinimizeButton.Text = "—"
Components.MinimizeButton.Size = UDim2.new(0, 40, 0, 40)
Components.MinimizeButton.Position = UDim2.new(1, -95, 0, 10)
Components.MinimizeButton.BackgroundColor3 = Theme.Button
Components.MinimizeButton.TextColor3 = Theme.Text
Components.MinimizeButton.Font = Enum.Font.GothamBlack
Components.MinimizeButton.TextSize = 20
Components.MinimizeButton.BorderSizePixel = 0
Components.MinimizeButton.AutoButtonColor = false
Components.MinimizeButton.Parent = Components.MenuContainer

-- ==================== TAB FRAMES ====================
local Tabs = {}

-- HOME TAB
Tabs.Home = Instance.new("Frame")
Tabs.Home.Name = "HomeTab"
Tabs.Home.Size = UDim2.new(1, 0, 1, 0)
Tabs.Home.Position = UDim2.new(0, 0, 0, 0)
Tabs.Home.BackgroundTransparency = 1
Tabs.Home.Visible = true
Tabs.Home.Parent = Components.MenuContainer

-- HACKS TAB
Tabs.Hacks = Instance.new("Frame")
Tabs.Hacks.Name = "HacksTab"
Tabs.Hacks.Size = UDim2.new(1, 0, 1, 0)
Tabs.Hacks.Position = UDim2.new(0, 0, 0, 0)
Tabs.Hacks.BackgroundTransparency = 1
Tabs.Hacks.Visible = false
Tabs.Hacks.Parent = Components.MenuContainer

-- CONTACT TAB
Tabs.Contact = Instance.new("Frame")
Tabs.Contact.Name = "ContactTab"
Tabs.Contact.Size = UDim2.new(1, 0, 1, 0)
Tabs.Contact.Position = UDim2.new(0, 0, 0, 0)
Tabs.Contact.BackgroundTransparency = 1
Tabs.Contact.Visible = false
Tabs.Contact.Parent = Components.MenuContainer

-- ==================== HACKS TAB BUTTONS ====================
local HackButtons = {}
local HackNames = {"🔁 Auto Inf Slide", "👁️ ESP Knock", "🤲 Auto Carry", "🤖 ESP Nexbot"}
local HackY = {0.2, 0.35, 0.5, 0.65}

for i = 1, 4 do
    local btn = Instance.new("TextButton")
    btn.Name = "Hack" .. i
    btn.Text = HackNames[i]
    btn.Size = UDim2.new(0, 220, 0, 50)
    btn.Position = UDim2.new(0.5, -110, HackY[i], 0)
    btn.BackgroundColor3 = Theme.Button
    btn.TextColor3 = Theme.Text
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 15
    btn.BorderSizePixel = 0
    btn.AutoButtonColor = false
    btn.Parent = Tabs.Hacks
    
    -- Status indicator
    local status = Instance.new("Frame")
    status.Name = "Status"
    status.Size = UDim2.new(0, 10, 0, 10)
    status.Position = UDim2.new(0, 10, 0.5, -5)
    status.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
    status.BorderSizePixel = 0
    
    local statusCorner = Instance.new("UICorner")
    statusCorner.CornerRadius = UDim.new(0, 5)
    statusCorner.Parent = status
    
    status.Parent = btn
    
    btn.MouseEnter:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Theme.ButtonHover}):Play()
    end)
    
    btn.MouseLeave:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Theme.Button}):Play()
    end)
    
    HackButtons[i] = {
        Button = btn,
        Status = status
    }
end

-- ==================== CONTACT TAB ====================
local ContactTitle = Instance.new("TextLabel")
ContactTitle.Name = "ContactTitle"
ContactTitle.Text = "dev Nippon"
ContactTitle.Size = UDim2.new(0, 300, 0, 50)
ContactTitle.Position = UDim2.new(0.5, -150, 0.35, 0)
ContactTitle.BackgroundTransparency = 1
ContactTitle.TextColor3 = Theme.Text
ContactTitle.Font = Enum.Font.GothamBlack
ContactTitle.TextSize = 28
ContactTitle.Parent = Tabs.Contact

local ContactSub = Instance.new("TextLabel")
ContactSub.Name = "ContactSub"
ContactSub.Text = "Tele @nipponsd"
ContactSub.Size = UDim2.new(0, 300, 0, 40)
ContactSub.Position = UDim2.new(0.5, -150, 0.5, 0)
ContactSub.BackgroundTransparency = 1
ContactSub.TextColor3 = Theme.Accent
ContactSub.Font = Enum.Font.GothamBold
ContactSub.TextSize = 22
ContactSub.Parent = Tabs.Contact

local ContactIcon = Instance.new("ImageLabel")
ContactIcon.Name = "ContactIcon"
ContactIcon.Size = UDim2.new(0, 80, 0, 80)
ContactIcon.Position = UDim2.new(0.5, -40, 0.6, 0)
ContactIcon.BackgroundTransparency = 1
ContactIcon.Image = "rbxassetid://6023426926"
ContactIcon.Parent = Tabs.Contact

-- ==================== FUNCTIONS ====================
function ToggleMenu()
    MenuVisible = not MenuVisible
    Components.MenuContainer.Visible = MenuVisible
    Components.MenuButton.Visible = not MenuVisible
    
    if MenuVisible then
        Components.ProfileImage.Image = ProfileURLs.MenuOpen
    else
        Components.ProfileImage.Image = ProfileURLs.MenuClosed
    end
end

function ShowTab(tabName)
    CurrentTab = tabName
    
    -- Hide all tabs
    Tabs.Home.Visible = false
    Tabs.Hacks.Visible = false
    Tabs.Contact.Visible = false
    
    -- Show selected tab
    Tabs[tabName].Visible = true
    
    -- Update button colors
    for name, btn in pairs(NavButtons) do
        if name == tabName then
            btn.BackgroundColor3 = Theme.Accent
        else
            btn.BackgroundColor3 = Theme.Button
        end
    end
end

-- ==================== FEATURE IMPLEMENTATIONS ====================

-- 1. AUTO INFINITE SLIDE
local SlideConnection = nil
local SlideSpeed = 50

function ToggleAutoSlide()
    Features.AutoSlide = not Features.AutoSlide
    local btn = HackButtons[1]
    
    if Features.AutoSlide then
        btn.Status.BackgroundColor3 = Theme.Success
        btn.Button.Text = "✅ " .. HackNames[1]
        
        SlideConnection = RunService.Heartbeat:Connect(function()
            local char = LocalPlayer.Character
            if char then
                local humanoid = char:FindFirstChild("Humanoid")
                if humanoid and humanoid.MoveDirection.Magnitude > 0 then
                    local root = char:FindFirstChild("HumanoidRootPart")
                    if root then
                        local velocity = root.Velocity
                        local moveDir = humanoid.MoveDirection
                        root.Velocity = Vector3.new(
                            velocity.X + (moveDir.X * SlideSpeed),
                            velocity.Y,
                            velocity.Z + (moveDir.Z * SlideSpeed)
                        )
                        SlideSpeed = math.min(SlideSpeed + 0.5, 150)
                    end
                else
                    SlideSpeed = 50
                end
            end
        end)
    else
        btn.Status.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
        btn.Button.Text = HackNames[1]
        if SlideConnection then
            SlideConnection:Disconnect()
            SlideConnection = nil
        end
        SlideSpeed = 50
    end
end

-- 2. ESP KNOCK
local ESPObjects = {}

function CreateESP(player, color, label)
    if ESPObjects[player] then
        -- Remove old ESP
        pcall(function() ESPObjects[player].Gui:Destroy() end)
        ESPObjects[player] = nil
    end
    
    local Billboard = Instance.new("BillboardGui")
    Billboard.Name = "ESP_" .. player.Name
    Billboard.Size = UDim2.new(0, 120, 0, 40)
    Billboard.StudsOffset = Vector3.new(0, 3, 0)
    Billboard.AlwaysOnTop = true
    Billboard.MaxDistance = 500
    
    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(1, 0, 0, 25)
    Frame.BackgroundColor3 = color
    Frame.BackgroundTransparency = 0.3
    Frame.BorderSizePixel = 0
    
    local FrameCorner = Instance.new("UICorner")
    FrameCorner.CornerRadius = UDim.new(0, 4)
    FrameCorner.Parent = Frame
    
    local Text = Instance.new("TextLabel")
    Text.Text = label .. " " .. player.Name
    Text.Size = UDim2.new(1, 0, 1, 0)
    Text.BackgroundTransparency = 1
    Text.TextColor3 = Color3.new(1, 1, 1)
    Text.Font = Enum.Font.GothamBold
    Text.TextSize = 14
    Text.Parent = Frame
    
    Frame.Parent = Billboard
    
    local function attach()
        if player.Character and player.Character:FindFirstChild("Head") then
            Billboard.Parent = player.Character.Head
            ESPObjects[player] = {
                Gui = Billboard,
                Player = player
            }
        end
    end
    
    attach()
    player.CharacterAdded:Connect(attach)
end

function ToggleESPKnock()
    Features.ESPKnock = not Features.ESPKnock
    local btn = HackButtons[2]
    
    if Features.ESPKnock then
        btn.Status.BackgroundColor3 = Theme.Success
        btn.Button.Text = "✅ " .. HackNames[2]
        
        -- Create ESP for all knocked players
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer then
                -- Check if player is knocked (game specific)
                local knockIndicator = player.Character and player.Character:FindFirstChild("Knocked")
                if knockIndicator then
                    CreateESP(player, Color3.fromRGB(255, 50, 50), "🆘 KNOCK:")
                end
            end
        end
    else
        btn.Status.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
        btn.Button.Text = HackNames[2]
        
        -- Remove all ESP
        for _, esp in pairs(ESPObjects) do
            pcall(function() esp.Gui:Destroy() end)
        end
        ESPObjects = {}
    end
end

-- 3. AUTO CARRY
function ToggleAutoCarry()
    Features.AutoCarry = not Features.AutoCarry
    local btn = HackButtons[3]
    
    if Features.AutoCarry then
        btn.Status.BackgroundColor3 = Theme.Success
        btn.Button.Text = "✅ " .. HackNames[3]
        
        -- Auto carry logic (game specific)
        spawn(function()
            while Features.AutoCarry do
                wait(0.1)
                local char = LocalPlayer.Character
                if char then
                    local root = char:FindFirstChild("HumanoidRootPart")
                    if root then
                        for _, player in pairs(Players:GetPlayers()) do
                            if player ~= LocalPlayer and player.Character then
                                local distance = (player.Character.HumanoidRootPart.Position - root.Position).Magnitude
                                local isKnocked = player.Character:FindFirstChild("Knocked")
                                
                                if distance < 15 and isKnocked then
                                    -- Carry logic here
                                    player.Character.HumanoidRootPart.CFrame = root.CFrame * CFrame.new(0, 2, -3)
                                end
                            end
                        end
                    end
                end
            end
        end)
    else
        btn.Status.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
        btn.Button.Text = HackNames[3]
    end
end

-- 4. ESP NEXBOT
function ToggleESPNexbot()
    Features.ESPNexbot = not Features.ESPNexbot
    local btn = HackButtons[4]
    
    if Features.ESPNexbot then
        btn.Status.BackgroundColor3 = Theme.Success
        btn.Button.Text = "✅ " .. HackNames[4]
        
        -- ESP Nexbot logic (game specific)
        spawn(function()
            while Features.ESPNexbot do
                wait(0.5)
                -- Find Nexbots in workspace
                for _, obj in pairs(workspace:GetChildren()) do
                    if obj.Name:lower():match("nexbot") or obj.Name:lower():match("bot") then
                        if obj:IsA("Model") and obj:FindFirstChild("Head") then
                            local Billboard = Instance.new("BillboardGui")
                            Billboard.Name = "NexbotESP"
                            Billboard.Size = UDim2.new(0, 100, 0, 30)
                            Billboard.StudsOffset = Vector3.new(0, 2, 0)
                            Billboard.AlwaysOnTop = true
                            Billboard.Parent = obj.Head
                            
                            local Frame = Instance.new("Frame")
                            Frame.Size = UDim2.new(1, 0, 1, 0)
                            Frame.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
                            Frame.BackgroundTransparency = 0.5
                            Frame.BorderSizePixel = 0
                            
                            local Text = Instance.new("TextLabel")
                            Text.Text = "🤖 NEXBOT"
                            Text.Size = UDim2.new(1, 0, 1, 0)
                            Text.BackgroundTransparency = 1
                            Text.TextColor3 = Color3.new(1, 1, 1)
                            Text.Font = Enum.Font.GothamBold
                            Text.TextSize = 14
                            Text.Parent = Frame
                            
                            Frame.Parent = Billboard
                            
                            -- Auto remove after 2 seconds
                            delay(2, function()
                                pcall(function() Billboard:Destroy() end)
                            end)
                        end
                    end
                end
            end
        end)
    else
        btn.Status.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
        btn.Button.Text = HackNames[4]
    end
end

-- ==================== EVENT CONNECTIONS ====================
Components.MenuButton.MouseButton1Click:Connect(ToggleMenu)
Components.CloseButton.MouseButton1Click:Connect(ToggleMenu)

Components.MinimizeButton.MouseButton1Click:Connect(function()
    Components.MenuContainer.Visible = false
    Components.MenuButton.Visible = true
    MenuVisible = false
    Components.ProfileImage.Image = ProfileURLs.MenuClosed
end)

NavButtons.Home.MouseButton1Click:Connect(function()
    ShowTab("Home")
end)

NavButtons.Hacks.MouseButton1Click:Connect(function()
    ShowTab("Hacks")
end)

NavButtons.Contact.MouseButton1Click:Connect(function()
    ShowTab("Contact")
end)

-- Connect hack buttons
HackButtons[1].Button.MouseButton1Click:Connect(ToggleAutoSlide)
HackButtons[2].Button.MouseButton1Click:Connect(ToggleESPKnock)
HackButtons[3].Button.MouseButton1Click:Connect(ToggleAutoCarry)
HackButtons[4].Button.MouseButton1Click:Connect(ToggleESPNexbot)

-- Keyboard toggle
UserInputService.InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.RightShift then
        ToggleMenu()
    end
end)

-- Anti-AFK
local VirtualUser = game:GetService("VirtualUser")
LocalPlayer.Idled:Connect(function()
    VirtualUser:Button2Down(Vector2.new(0, 0), Camera.CFrame)
    wait(1)
    VirtualUser:Button2Up(Vector2.new(0, 0), Camera.CFrame)
end)

-- Player join/leave events
Players.PlayerAdded:Connect(function(player)
    if Features.ESPKnock then
        player.CharacterAdded:Connect(function()
            wait(1)
            if Features.ESPKnock and player.Character:FindFirstChild("Knocked") then
                CreateESP(player, Color3.fromRGB(255, 50, 50), "🆘 KNOCK:")
            end
        end)
    end
end)

Players.PlayerRemoving:Connect(function(player)
    if ESPObjects[player] then
        pcall(function() ESPObjects[player].Gui:Destroy() end)
        ESPObjects[player] = nil
    end
end)

-- ==================== INITIALIZE ====================
ShowTab("Home")
MenuVisible = false
Components.MenuContainer.Visible = false
Components.MenuButton.Visible = true
Components.ProfileImage.Image = ProfileURLs.MenuClosed

print("=" .. string.rep("=", 50) .. "=")
print("  🔥 SCARLETT DEMON V2.0 LOADED 🔥")
print("  👤 User: " .. LocalPlayer.Name)
print("  🎮 Game: " .. game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name)
print("  ⌛ Time: " .. os.date("%H:%M:%S"))
print("=" .. string.rep("=", 50) .. "=")
print("  📌 Press MENU or RightShift to open")
print("=" .. string.rep("=", 50) .. "=")

-- Return functions for debugging
_G.Scarlett = {
    ToggleMenu = ToggleMenu,
    ShowTab = ShowTab,
    Features = Features,
    Theme = Theme
}
