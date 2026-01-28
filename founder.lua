--[[
    🔥 7 DAYS TO LIVE SURVIVAL HUB 🔥
    💀 Auto Kill Monsters | Auto Heal Hunger | God Mode | ESP | Speed
    📱 Mobile Optimized | Founder Scripts 2024
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local TweenService = game:GetService("TweenService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- Anti-AFK
local vu = game:GetService("VirtualUser")
LocalPlayer.Idled:Connect(function()
    vu:CaptureController()
    vu:ClickButton2(Vector2.new())
end)

-- Переменные
local AutoKillMonsters = false
local AutoKillAnimals = false
local GodMode = false
local ESPEnabled = false
local SpeedEnabled = false
local InfiniteStamina = false
local monsters = {}
local animals = {}

-- Главный GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "SurvivalHub"
ScreenGui.Parent = PlayerGui
ScreenGui.ResetOnSpawn = false

local MainFrame = Instance.new("Frame")
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
MainFrame.BorderSizePixel = 0
MainFrame.Position = UDim2.new(0.05, 0, 0.1, 0)
MainFrame.Size = UDim2.new(0, 380, 0, 500)
MainFrame.Active = true
MainFrame.Draggable = true

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 15)
UICorner.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Parent = MainFrame
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0, 15, 0, 10)
Title.Size = UDim2.new(1, -30, 0, 50)
Title.Font = Enum.Font.GothamBold
Title.Text = "🔥 7 DAYS TO LIVE HUB 🔥"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextScaled = true
Title.TextXAlignment = Enum.TextXAlignment.Left

local CloseBtn = Instance.new("TextButton")
CloseBtn.Parent = MainFrame
CloseBtn.BackgroundColor3 = Color3.fromRGB(255, 40, 40)
CloseBtn.Position = UDim2.new(1, -50, 0, 15)
CloseBtn.Size = UDim2.new(0, 40, 0, 40)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.TextScaled = true
local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 10)
CloseCorner.Parent = CloseBtn

-- Табы
local TabFrame = Instance.new("Frame")
TabFrame.Parent = MainFrame
TabFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
TabFrame.Position = UDim2.new(0, 0, 0, 70)
TabFrame.Size = UDim2.new(1, 0, 0, 55)

local function createTab(name, posX)
    local TabBtn = Instance.new("TextButton")
    TabBtn.Name = name
    TabBtn.Parent = TabFrame
    TabBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
    TabBtn.Position = UDim2.new(0, posX, 0, 5)
    TabBtn.Size = UDim2.new(0, 90, 0, 45)
    TabBtn.Font = Enum.Font.GothamSemibold
    TabBtn.Text = name
    TabBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
    TabBtn.TextScaled = true
    local TabCorner = Instance.new("UICorner")
    TabCorner.CornerRadius = UDim.new(0, 10)
    TabCorner.Parent = TabBtn
    return TabBtn
end

local CombatTab = createTab("⚔️ Combat", 10)
local SurvivalTab = createTab("🍖 Survival", 110)
local PlayerTab = createTab("👤 Player", 210)
local VisualTab = createTab("👁️ Visuals", 310)

-- Контент фрейм
local ContentFrame = Instance.new("Frame")
ContentFrame.Parent = MainFrame
ContentFrame.BackgroundTransparency = 1
ContentFrame.Position = UDim2.new(0, 10, 0, 135)
ContentFrame.Size = UDim2.new(1, -20, 1, -145)

-- Combat Content
local CombatContent = Instance.new("ScrollingFrame")
CombatContent.Name = "Combat"
CombatContent.Parent = ContentFrame
CombatContent.BackgroundTransparency = 1
CombatContent.Size = UDim2.new(1, 0, 1, 0)
CombatContent.ScrollBarThickness = 6
CombatContent.CanvasSize = UDim2.new(0, 0, 0, 300)

local function createButton(parent, text, posY, callback, color)
    local Btn = Instance.new("TextButton")
    Btn.Parent = parent
    Btn.BackgroundColor3 = color or Color3.fromRGB(0, 150, 0)
    Btn.BorderSizePixel = 0
    Btn.Position = UDim2.new(0, 10, 0, posY)
    Btn.Size = UDim2.new(1, -20, 0, 55)
    Btn.Font = Enum.Font.GothamBold
    Btn.Text = text
    Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    Btn.TextScaled = true
    local BtnCorner = Instance.new("UICorner")
    BtnCorner.CornerRadius = UDim.new(0, 10)
    BtnCorner.Parent = Btn
    Btn.MouseButton1Click:Connect(callback)
    return Btn
end

-- COMBAT BUTTONS
local AutoKillMonstersBtn = createButton(CombatContent, "💀 AUTO KILL MONSTERS: OFF", 10, function()
    AutoKillMonsters = not AutoKillMonsters
    AutoKillMonstersBtn.Text = "💀 AUTO KILL MONSTERS: " .. (AutoKillMonsters and "ON" or "OFF")
    AutoKillMonstersBtn.BackgroundColor3 = AutoKillMonsters and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(200, 0, 0)
end, Color3.fromRGB(200, 0, 0))

local AutoKillAnimalsBtn = createButton(CombatContent, "🐺 AUTO KILL ANIMALS: OFF", 75, function()
    AutoKillAnimals = not AutoKillAnimals
    AutoKillAnimalsBtn.Text = "🐺 AUTO KILL ANIMALS: " .. (AutoKillAnimals and "ON" or "OFF")
    AutoKillAnimalsBtn.BackgroundColor3 = AutoKillAnimals and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(150, 100, 0)
end, Color3.fromRGB(150, 100, 0))

-- SURVIVAL CONTENT
local SurvivalContent = Instance.new("ScrollingFrame")
SurvivalContent.Name = "Survival"
SurvivalContent.Parent = ContentFrame
SurvivalContent.BackgroundTransparency = 1
SurvivalContent.Visible = false
SurvivalContent.Size = UDim2.new(1, 0, 1, 0)
SurvivalContent.ScrollBarThickness = 6
SurvivalContent.CanvasSize = UDim2.new(0, 0, 0, 250)

local HealHungerBtn = createButton(SurvivalContent, "🍖 RESTORE HUNGER/THIRST", 10, function()
    -- Поиск и восстановление Hunger/Thirst
    local character = LocalPlayer.Character
    if character then
        for _, v in pairs(character:GetDescendants()) do
            if v.Name:lower():find("hunger") or v.Name:lower():find("thirst") or v.Name:lower():find("health") or v.Name:lower():find("stamina") then
                if v:IsA("NumberValue") or v:IsA("IntValue") then
                    v.Value = 100
                end
            end
        end
        -- Remote Events для еды
        for _, v in pairs(ReplicatedStorage:GetDescendants()) do
            if v.Name:lower():find("eat") or v.Name:lower():find("drink") or v.Name:lower():find("heal") then
                if v:IsA("RemoteEvent") then
                    pcall(function() v:FireServer() end)
                end
            end
        end
    end
    print("🍖 Hunger/Thirst восстановлено!")
end, Color3.fromRGB(0, 200, 0))

-- PLAYER CONTENT
local PlayerContent = Instance.new("ScrollingFrame")
PlayerContent.Name = "Player"
PlayerContent.Parent = ContentFrame
PlayerContent.BackgroundTransparency = 1
PlayerContent.Visible = false
PlayerContent.Size = UDim2.new(1, 0, 1, 0)
PlayerContent.ScrollBarThickness = 6
PlayerContent.CanvasSize = UDim2.new(0, 0, 0, 400)

local GodModeBtn = createButton(PlayerContent, "🛡️ GOD MODE: OFF", 10, function()
    GodMode = not GodMode
    local char = LocalPlayer.Character
    if char and char:FindFirstChild("Humanoid") then
        char.Humanoid.MaxHealth = GodMode and math.huge or 100
        char.Humanoid.Health = GodMode and math.huge or 100
    end
    GodModeBtn.Text = "🛡️ GOD MODE: " .. (GodMode and "ON" or "OFF")
    GodModeBtn.BackgroundColor3 = GodMode and Color3.fromRGB(255, 215, 0) or Color3.fromRGB(255, 100, 100)
end, Color3.fromRGB(255, 100, 100))

local SpeedBtn = createButton(PlayerContent, "⚡ SPEED HACK: OFF (50)", 75, function()
    SpeedEnabled = not SpeedEnabled
    local char = LocalPlayer.Character
    if char and char:FindFirstChild("Humanoid") then
        char.Humanoid.WalkSpeed = SpeedEnabled and 50 or 16
    end
    SpeedBtn.Text = "⚡ SPEED HACK: " .. (SpeedEnabled and "ON (50)" or "OFF (16)")
    SpeedBtn.BackgroundColor3 = SpeedEnabled and Color3.fromRGB(0, 255, 255) or Color3.fromRGB(100, 150, 255)
end, Color3.fromRGB(100, 150, 255))

local StaminaBtn = createButton(PlayerContent, "💨 INFINITE STAMINA: OFF", 140, function()
    InfiniteStamina = not InfiniteStamina
    StaminaBtn.Text = "💨 INFINITE STAMINA: " .. (InfiniteStamina and "ON" or "OFF")
    StaminaBtn.BackgroundColor3 = InfiniteStamina and Color3.fromRGB(0, 255, 150) or Color3.fromRGB(100, 200, 100)
end, Color3.fromRGB(100, 200, 100))

-- VISUAL CONTENT
local VisualContent = Instance.new("ScrollingFrame")
VisualContent.Name = "Visuals"
VisualContent.Parent = ContentFrame
VisualContent.BackgroundTransparency = 1
VisualContent.Visible = false
VisualContent.Size = UDim2.new(1, 0, 1, 0)
VisualContent.ScrollBarThickness = 6

local ESPBtn = createButton(VisualContent, "👁️ MONSTER ESP: OFF", 10, function()
    ESPEnabled = not ESPEnabled
    if ESPEnabled then
        spawn(function()
            while ESPEnabled do
                for _, obj in pairs(Workspace:GetDescendants()) do
                    if obj:FindFirstChild("Humanoid") and obj:FindFirstChild("HumanoidRootPart") then
                        local humanoid = obj.Humanoid
                        if humanoid.MaxHealth > 100 or obj.Name:lower():find("monster") or obj.Name:lower():find("zombie") or obj.Name:lower():find("wolf") then
                            if not obj:FindFirstChild("ESP") then
                                local esp = Instance.new("BillboardGui")
                                esp.Name = "ESP"
                                esp.Parent = obj.Head or obj.HumanoidRootPart
                                esp.Size = UDim2.new(0, 200, 0, 50)
                                esp.StudsOffset = Vector3.new(0, 3, 0)
                                
                                local label = Instance.new("TextLabel")
                                label.Parent = esp
                                label.BackgroundTransparency = 1
                                label.Size = UDim2.new(1, 0, 1, 0)
                                label.Font = Enum.Font.GothamBold
                                label.Text = obj.Name .. "\n[" .. math.floor((obj.HumanoidRootPart.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude) .. "m]"
                                label.TextColor3 = Color3.fromRGB(255, 0, 0)
                                label.TextStrokeTransparency = 0
                                label.TextScaled = true
                                
                                local highlight = Instance.new("Highlight")
                                highlight.Parent = obj
                                highlight.FillColor = Color3.fromRGB(255, 50, 50)
                                highlight.FillTransparency = 0.3
                                highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                            end
                        end
                    end
                end
                wait(0.5)
            end
        end)
    else
        for _, obj in pairs(Workspace:GetDescendants()) do
            if obj:FindFirstChild("ESP") then obj.ESP:Destroy() end
            if obj:FindFirstChild("Highlight") then obj.Highlight:Destroy() end
        end
    end
    ESPBtn.Text = "👁️ MONSTER ESP: " .. (ESPEnabled and "ON" or "OFF")
    ESPBtn.BackgroundColor3 = ESPEnabled and Color3.fromRGB(255, 255, 0) or Color3.fromRGB(255, 255, 100)
end, Color3.fromRGB(255, 255, 100))

-- TAB SWITCHING
local tabs = {CombatContent, SurvivalContent, PlayerContent, VisualContent}
local tabButtons = {CombatTab, SurvivalTab, PlayerContent.Parent:FindFirstChild("PlayerTab") or PlayerTab, VisualContent}

for i, tabBtn in pairs({CombatTab, SurvivalTab, PlayerTab, VisualTab}) do
    tabBtn.MouseButton1Click:Connect(function()
        for j, content in pairs(tabs) do
            content.Visible = (i == j)
        end
        for _, btn in pairs(TabFrame:GetChildren()) do
            if btn:IsA("TextButton") then
                btn.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
            end
        end
        tabBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 255)
    end)
end

CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- ОСНОВНЫЕ ФУНКЦИИ

-- СКАНИРОВАНИЕ МОБОВ
local function scanMobs()
    monsters = {}
    animals = {}
    for _, obj in pairs(Workspace:GetDescendants()) do
        if obj:FindFirstChild("Humanoid") and obj:FindFirstChild("HumanoidRootPart") and obj ~= LocalPlayer.Character then
            local humanoid = obj.Humanoid
            local name = obj.Name:lower()
            
            -- Монстры (агрессивные)
            if name:find("monster") or name:find("zombie") or name:find("demon") or 
               name:find("bear") or name:find("wolf") or humanoid.MaxHealth > 100 then
                table.insert(monsters, obj)
            -- Животные
            elseif name:find("deer") or name:find("rabbit") or name:find("chicken") or
                   name:find("cow") or name:find("pig") or name:find("sheep") then
                table.insert(animals, obj)
            end
        end
    end
end

-- AUTO KILL LOOP
spawn(function()
    while true do
        if AutoKillMonsters or AutoKillAnimals then
            scanMobs()
            
            -- Убиваем монстров
            if AutoKillMonsters then
                for _, monster in pairs(monsters) do
                    if monster and monster.Parent and monster:FindFirstChild("Humanoid") then
                        monster.Humanoid.Health = 0
                        -- Дроп лута к игроку
                        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                            monster.HumanoidRootPart.CFrame = LocalPlayer.Character.HumanoidRootPart.CFrame
                        end
                    end
                end
            end
            
            -- Убиваем животных
            if AutoKillAnimals then
                for _, animal in pairs(animals) do
                    if animal and animal.Parent and animal:FindFirstChild("Humanoid") then
                        animal.Humanoid.Health = 0
                    end
                end
            end
        end
        
        -- God Mode
        if GodMode and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            LocalPlayer.Character.Humanoid.MaxHealth = math.huge
            LocalPlayer.Character.Humanoid.Health = math.huge
        end
        
        -- Infinite Stamina
        if InfiniteStamina then
            for _, v in pairs(LocalPlayer.Character:GetDescendants()) do
                if v.Name:lower():find("stamina") then
                    if v:IsA("NumberValue") then v.Value = 100 end
                end
            end
        end
        
        wait(0.1)
    end
end)

-- Авто респавн
LocalPlayer.CharacterAdded:Connect(function()
    wait(2)
    if SpeedEnabled then
        LocalPlayer.Character.Humanoid.WalkSpeed = 50
    end
    if GodMode then
        LocalPlayer.Character.Humanoid.MaxHealth = math.huge
        LocalPlayer.Character.Humanoid.Health = math.huge
    end
end)

-- HOTKEYS
UserInputService.InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.Insert then
        ScreenGui.Enabled = not ScreenGui.Enabled
    elseif input.KeyCode == Enum.KeyCode.H then
        HealHungerBtn.MouseButton1Click:Fire()
    end
end)

print("🔥 7 DAYS TO LIVE HUB LOADED!")
print("🎮 INSERT - Toggle GUI | H - Quick Heal Hunger")
