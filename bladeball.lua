--[[
    BLADE BALL MOD MENU v3.0
    loadstring(game:HttpGet("https://raw.githubusercontent.com/YOUR_USER/YOUR_REPO/main/bladeball.lua"))()
]]

--// SERVICES
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")
local HttpService = game:GetService("HttpService")

local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()

--// CONFIG
local Config = {
    AutoParry = { enabled = false, mode = "Hold", key = Enum.KeyCode.F, distance = 10 },
    AutoDodge = { enabled = false, mode = "Hold", key = Enum.KeyCode.Q },
    AutoBlock = { enabled = false, mode = "Hold", key = Enum.KeyCode.E },
    AutoAbility = { enabled = false, mode = "Hold", key = Enum.KeyCode.R },
    AutoSpam = { enabled = false, mode = "Hold", key = Enum.KeyCode.T, rate = 8, legit = true },
    GodMode = { enabled = false, mode = "Hold", key = Enum.KeyCode.H },
    SpeedHack = { enabled = false, mode = "Hold", key = Enum.KeyCode.V, speed = 2 },
    FlyHack = { enabled = false, mode = "Hold", key = Enum.KeyCode.F2, speed = 2 },
    NoClip = { enabled = false, mode = "Hold", key = Enum.KeyCode.N },
    InfiniteJump = { enabled = false, mode = "Hold", key = Enum.KeyCode.J },
    EmoteSpam = { enabled = false, mode = "Hold", key = Enum.KeyCode.X, emote = 1 },
    SwordChanger = { enabled = false, mode = "Hold", key = Enum.KeyCode.C, sword = 1 },
    AntiAFK = { enabled = false, mode = "Always", key = Enum.KeyCode.None },
    Teleport = { enabled = false, mode = "Hold", key = Enum.KeyCode.T },
    FreeCamera = { enabled = false, mode = "Hold", key = Enum.KeyCode.F3 },
    ESP = { enabled = false, mode = "Hold", key = Enum.KeyCode.Z, distance = 500 },
    Tracers = { enabled = false, mode = "Hold", key = Enum.KeyCode.V },
    Chams = { enabled = false, mode = "Hold", key = Enum.KeyCode.B },
    Fullbright = { enabled = false, mode = "Hold", key = Enum.KeyCode.G },
    AutoCurve = true,
    CurveMode = 1,
    SilentParry = false,
}

--// KEYBIND STATE
local BindState = {}
for name, data in pairs(Config) do
    if type(data) == "table" and data.mode then
        BindState[name] = false
    end
end

local function UpdateBinds()
    for name, data in pairs(Config) do
        if type(data) == "table" and data.mode then
            if data.mode == "Always" then
                BindState[name] = data.enabled
            elseif data.mode == "Toggle" then
                if data.enabled then BindState[name] = true end
            elseif data.mode == "Hold" then
                if data.key and data.key ~= Enum.KeyCode.None then
                    BindState[name] = UserInputService:IsKeyDown(data.key)
                end
            end
        end
    end
end

--// GUI
local gui = Instance.new("ScreenGui")
gui.Name = "BladeBallModMenu"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
pcall(function() gui.Parent = game:GetService("CoreGui") end)
if not gui.Parent then gui.Parent = LocalPlayer:WaitForChild("PlayerGui") end

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 520, 0, 480)
main.Position = UDim2.new(0, 200, 0, 150)
main.BackgroundColor3 = Color3.fromRGB(30, 30, 46)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 6)
corner.Parent = main

local titleBar = Instance.new("Frame")
titleBar.Size = UDim2.new(1, 0, 0, 28)
titleBar.BackgroundColor3 = Color3.fromRGB(24, 24, 36)
titleBar.BorderSizePixel = 0
titleBar.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -80, 1, 0)
title.Position = UDim2.new(0, 10, 0, 0)
title.BackgroundTransparency = 1
title.Text = "Blade Ball Mod Menu v3.0"
title.TextColor3 = Color3.fromRGB(137, 180, 250)
title.Font = Enum.Font.GothamBold
title.TextSize = 14
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = titleBar

local fpsLabel = Instance.new("TextLabel")
fpsLabel.Size = UDim2.new(0, 70, 1, 0)
fpsLabel.Position = UDim2.new(1, -70, 0, 0)
fpsLabel.BackgroundTransparency = 1
fpsLabel.Text = "FPS: --"
fpsLabel.TextColor3 = Color3.fromRGB(166, 227, 161)
fpsLabel.Font = Enum.Font.Gotham
fpsLabel.TextSize = 12
fpsLabel.TextXAlignment = Enum.TextXAlignment.Right
fpsLabel.Parent = titleBar

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 24, 0, 24)
closeBtn.Position = UDim2.new(1, -26, 0, 2)
closeBtn.BackgroundColor3 = Color3.fromRGB(243, 139, 168)
closeBtn.BorderSizePixel = 0
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(30, 30, 46)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 12
closeBtn.Parent = titleBar
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 3)

-- Tab bar
local tabBar = Instance.new("Frame")
tabBar.Size = UDim2.new(1, 0, 0, 30)
tabBar.Position = UDim2.new(0, 0, 0, 28)
tabBar.BackgroundColor3 = Color3.fromRGB(24, 24, 36)
tabBar.BorderSizePixel = 0
tabBar.Parent = main

local tabContent = Instance.new("Frame")
tabContent.Size = UDim2.new(1, -10, 1, -64)
tabContent.Position = UDim2.new(0, 5, 0, 60)
tabContent.BackgroundTransparency = 1
tabContent.Parent = main

local tabs = {}
local currentTab = nil
local tabNames = {"Combat", "Visuals", "Exploit", "Movement", "Scripts"}

for i, name in ipairs(tabNames) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 100, 1, 0)
    btn.Position = UDim2.new(0, (i-1)*102, 0, 0)
    btn.BackgroundColor3 = i == 1 and Color3.fromRGB(30,30,46) or Color3.fromRGB(24,24,36)
    btn.BorderSizePixel = 0
    btn.Text = name
    btn.TextColor3 = i == 1 and Color3.fromRGB(137,180,250) or Color3.fromRGB(108,112,137)
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 12
    btn.Parent = tabBar
    tabs[i] = btn

    btn.MouseButton1Click:Connect(function()
        for j, b in pairs(tabs) do
            b.BackgroundColor3 = j == i and Color3.fromRGB(30,30,46) or Color3.fromRGB(24,24,36)
            b.TextColor3 = j == i and Color3.fromRGB(137,180,250) or Color3.fromRGB(108,112,137)
        end
        currentTab = i
        RefreshContent()
    end)
end
currentTab = 1

-- Content builder
local contentItems = {}
local function ClearContent()
    for _, item in pairs(contentItems) do item:Destroy() end
    contentItems = {}
end

local function AddLabel(text, y)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, 0, 0, 18)
    lbl.Position = UDim2.new(0, 0, 0, y)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = Color3.fromRGB(205, 214, 244)
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = tabContent
    table.insert(contentItems, lbl)
    return y + 20
end

local function AddToggle(text, key, y)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 16, 0, 16)
    btn.Position = UDim2.new(0, 0, 0, y)
    btn.BackgroundColor3 = Color3.fromRGB(17, 17, 27)
    btn.BorderSizePixel = 0
    btn.Text = ""
    btn.Parent = tabContent
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 2)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -20, 0, 16)
    lbl.Position = UDim2.new(0, 20, 0, y)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = Color3.fromRGB(205, 214, 244)
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = tabContent

    local state = Config[key] and Config[key].enabled or false
    local function Update()
        btn.BackgroundColor3 = state and Color3.fromRGB(137,180,250) or Color3.fromRGB(17,17,27)
    end
    Update()

    btn.MouseButton1Click:Connect(function()
        state = not state
        if Config[key] then Config[key].enabled = state end
        if Config[key] and Config[key].mode == "Toggle" then
            BindState[key] = state
        end
        Update()
    end)

    table.insert(contentItems, btn)
    table.insert(contentItems, lbl)
    return y + 20
end

local function AddKeybind(text, key, y)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0, 150, 0, 18)
    lbl.Position = UDim2.new(0, 0, 0, y)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = Color3.fromRGB(205, 214, 244)
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = tabContent

    local modeBtn = Instance.new("TextButton")
    modeBtn.Size = UDim2.new(0, 70, 0, 18)
    modeBtn.Position = UDim2.new(0, 155, 0, y)
    modeBtn.BackgroundColor3 = Color3.fromRGB(49, 50, 68)
    modeBtn.BorderSizePixel = 0
    modeBtn.Text = Config[key] and Config[key].mode or "Hold"
    modeBtn.TextColor3 = Color3.fromRGB(249, 226, 175)
    modeBtn.Font = Enum.Font.Gotham
    modeBtn.TextSize = 11
    modeBtn.Parent = tabContent
    Instance.new("UICorner", modeBtn).CornerRadius = UDim.new(0, 2)

    local modes = {"Always", "Hold", "Toggle"}
    modeBtn.MouseButton1Click:Connect(function()
        if Config[key] then
            local idx = table.find(modes, Config[key].mode) or 2
            Config[key].mode = modes[idx % 3 + 1]
            modeBtn.Text = Config[key].mode
        end
    end)

    local keyBtn = Instance.new("TextButton")
    keyBtn.Size = UDim2.new(0, 80, 0, 18)
    keyBtn.Position = UDim2.new(0, 230, 0, y)
    keyBtn.BackgroundColor3 = Color3.fromRGB(49, 50, 68)
    keyBtn.BorderSizePixel = 0
    keyBtn.Text = Config[key] and Config[key].key and Config[key].key.Name or "None"
    keyBtn.TextColor3 = Color3.fromRGB(137, 180, 250)
    keyBtn.Font = Enum.Font.Gotham
    keyBtn.TextSize = 11
    keyBtn.Parent = tabContent
    Instance.new("UICorner", keyBtn).CornerRadius = UDim.new(0, 2)

    local waiting = false
    keyBtn.MouseButton1Click:Connect(function()
        waiting = true
        keyBtn.Text = "..."
    end)

    UserInputService.InputBegan:Connect(function(input, gpe)
        if waiting and not gpe then
            if Config[key] then
                Config[key].key = input.KeyCode
                keyBtn.Text = input.KeyCode.Name
            end
            waiting = false
        end
    end)

    table.insert(contentItems, lbl)
    table.insert(contentItems, modeBtn)
    table.insert(contentItems, keyBtn)
    return y + 22
end

local function AddSlider(text, key, min, max, y)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0, 120, 0, 18)
    lbl.Position = UDim2.new(0, 0, 0, y)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = Color3.fromRGB(205, 214, 244)
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = tabContent

    local val = Config[key] or min
    local valLbl = Instance.new("TextLabel")
    valLbl.Size = UDim2.new(0, 50, 0, 18)
    valLbl.Position = UDim2.new(0, 120, 0, y)
    valLbl.BackgroundTransparency = 1
    valLbl.Text = tostring(val)
    valLbl.TextColor3 = Color3.fromRGB(249, 226, 175)
    valLbl.Font = Enum.Font.Gotham
    valLbl.TextSize = 11
    valLbl.TextXAlignment = Enum.TextXAlignment.Left
    valLbl.Parent = tabContent

    local track = Instance.new("Frame")
    track.Size = UDim2.new(0, 200, 0, 4)
    track.Position = UDim2.new(0, 170, 0, y + 7)
    track.BackgroundColor3 = Color3.fromRGB(17, 17, 27)
    track.BorderSizePixel = 0
    track.Parent = tabContent
    Instance.new("UICorner", track).CornerRadius = UDim.new(0, 2)

    local fill = Instance.new("Frame")
    fill.Size = UDim2.new((val - min) / (max - min), 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(137, 180, 250)
    fill.BorderSizePixel = 0
    fill.Parent = track
    Instance.new("UICorner", fill).CornerRadius = UDim.new(0, 2)

    local dragging = false
    track.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = true end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local rel = (input.Position.X - track.AbsolutePosition.X) / 200
            rel = math.clamp(rel, 0, 1)
            val = math.floor(min + rel * (max - min) + 0.5)
            if Config[key] then Config[key] = val end
            fill.Size = UDim2.new(rel, 0, 1, 0)
            valLbl.Text = tostring(val)
        end
    end)

    table.insert(contentItems, lbl)
    table.insert(contentItems, valLbl)
    table.insert(contentItems, track)
    return y + 22
end

local function AddCombo(text, key, items, y)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0, 120, 0, 18)
    lbl.Position = UDim2.new(0, 0, 0, y)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = Color3.fromRGB(205, 214, 244)
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = tabContent

    local idx = Config[key] or 1
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 200, 0, 18)
    btn.Position = UDim2.new(0, 120, 0, y)
    btn.BackgroundColor3 = Color3.fromRGB(49, 50, 68)
    btn.BorderSizePixel = 0
    btn.Text = items[idx] or items[1]
    btn.TextColor3 = Color3.fromRGB(137, 180, 250)
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 11
    btn.Parent = tabContent
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 2)

    btn.MouseButton1Click:Connect(function()
        idx = idx % #items + 1
        if Config[key] then Config[key] = idx end
        btn.Text = items[idx]
    end)

    table.insert(contentItems, lbl)
    table.insert(contentItems, btn)
    return y + 22
end

local emoteNames = {"Default","Dance","Dance2","Dance3","Laugh","Cheer","Wave","Point","Sit","Lay","Salute","Shrug","Facepalm","Flex","Clap","Beg","Cry","Angry","Sleep","Float","Spin","Backflip","Frontflip","Breakdance"}
local swordNames = {"Default","Classic","Neon","Flaming","Ice","Void","Golden","Rainbow","Galaxy","Shadow","Crystal","Plasma","Toxic","Phantom","Inferno","Frost","Thunder","Celestial"}
local curveNames = {"Front","Backwards","Left","Right","Up","Random"}

function RefreshContent()
    ClearContent()
    local y = 0

    if currentTab == 1 then -- Combat
        y = AddLabel("=== AUTO-PARRY ===", y)
        y = AddToggle("Auto Parry", "AutoParry", y)
        y = AddKeybind("  Bind", "AutoParry", y)
        y = AddSlider("  Distance", "AutoParry", 1, 30, y)
        y = AddToggle("Auto Curve", "AutoCurve", y)
        y = AddCombo("  Curve Mode", "CurveMode", curveNames, y)
        y = AddToggle("Silent Parry", "SilentParry", y)
        y = y + 5
        y = AddLabel("=== AUTO-DODGE ===", y)
        y = AddToggle("Auto Dodge", "AutoDodge", y)
        y = AddKeybind("  Bind", "AutoDodge", y)
        y = y + 5
        y = AddLabel("=== AUTO-BLOCK ===", y)
        y = AddToggle("Auto Block", "AutoBlock", y)
        y = AddKeybind("  Bind", "AutoBlock", y)
        y = y + 5
        y = AddLabel("=== AUTO-ABILITY ===", y)
        y = AddToggle("Auto Ability", "AutoAbility", y)
        y = AddKeybind("  Bind", "AutoAbility", y)
        y = y + 5
        y = AddLabel("=== AUTO-SPAM ===", y)
        y = AddToggle("Auto Spam", "AutoSpam", y)
        y = AddKeybind("  Bind", "AutoSpam", y)
        y = AddSlider("  Rate", "AutoSpam", 1, 20, y)

    elseif currentTab == 2 then -- Visuals
        y = AddLabel("=== PLAYER ESP ===", y)
        y = AddToggle("ESP", "ESP", y)
        y = AddKeybind("  Bind", "ESP", y)
        y = AddSlider("  Distance", "ESP", 50, 2000, y)
        y = y + 5
        y = AddLabel("=== TRACERS ===", y)
        y = AddToggle("Tracers", "Tracers", y)
        y = AddKeybind("  Bind", "Tracers", y)
        y = y + 5
        y = AddLabel("=== CHAMS ===", y)
        y = AddToggle("Chams", "Chams", y)
        y = AddKeybind("  Bind", "Chams", y)
        y = y + 5
        y = AddLabel("=== FULLBRIGHT ===", y)
        y = AddToggle("Fullbright", "Fullbright", y)
        y = AddKeybind("  Bind", "Fullbright", y)

    elseif currentTab == 3 then -- Exploit
        y = AddLabel("=== GOD MODE ===", y)
        y = AddToggle("God Mode", "GodMode", y)
        y = AddKeybind("  Bind", "GodMode", y)
        y = y + 5
        y = AddLabel("=== EMOTE SPAM ===", y)
        y = AddToggle("Emote Spam", "EmoteSpam", y)
        y = AddKeybind("  Bind", "EmoteSpam", y)
        y = AddCombo("  Emote", "EmoteSpam", emoteNames, y)
        y = y + 5
        y = AddLabel("=== SWORD CHANGER ===", y)
        y = AddToggle("Sword Changer", "SwordChanger", y)
        y = AddKeybind("  Bind", "SwordChanger", y)
        y = AddCombo("  Sword", "SwordChanger", swordNames, y)
        y = y + 5
        y = AddLabel("=== ANTI-AFK ===", y)
        y = AddToggle("Anti-AFK", "AntiAFK", y)
        y = y + 5
        y = AddLabel("=== TELEPORT TO BALL ===", y)
        y = AddToggle("Teleport", "Teleport", y)
        y = AddKeybind("  Bind", "Teleport", y)

    elseif currentTab == 4 then -- Movement
        y = AddLabel("=== SPEED HACK ===", y)
        y = AddToggle("Speed Hack", "SpeedHack", y)
        y = AddKeybind("  Bind", "SpeedHack", y)
        y = AddSlider("  Speed", "SpeedHack", 1, 5, y)
        y = y + 5
        y = AddLabel("=== FLY HACK ===", y)
        y = AddToggle("Fly Hack", "FlyHack", y)
        y = AddKeybind("  Bind", "FlyHack", y)
        y = AddSlider("  Speed", "FlyHack", 1, 5, y)
        y = y + 5
        y = AddLabel("=== NO CLIP ===", y)
        y = AddToggle("No Clip", "NoClip", y)
        y = AddKeybind("  Bind", "NoClip", y)
        y = y + 5
        y = AddLabel("=== INFINITE JUMP ===", y)
        y = AddToggle("Inf Jump", "InfiniteJump", y)
        y = AddKeybind("  Bind", "InfiniteJump", y)
        y = y + 5
        y = AddLabel("=== FREE CAMERA ===", y)
        y = AddToggle("Free Cam", "FreeCamera", y)
        y = AddKeybind("  Bind", "FreeCamera", y)

    elseif currentTab == 5 then -- Scripts
        y = AddLabel("=== EXECUTOR ===", y)
        y = AddLabel("Scripts loaded via loadstring", y)
        y = AddLabel("game:HttpGet", y)
        y = y + 10
        y = AddLabel("=== STATUS ===", y)
        y = AddLabel("Menu: K to toggle", y)
    end
end
RefreshContent()

tabs[1].BackgroundColor3 = Color3.fromRGB(30,30,46)
tabs[1].TextColor3 = Color3.fromRGB(137,180,250)

--// TOGGLE MENU WITH K
local menuOpen = true
UserInputService.InputBegan:Connect(function(input, gpe)
    if gpe then return end
    if input.KeyCode == Enum.KeyCode.K then
        menuOpen = not menuOpen
        main.Visible = menuOpen
    end
    if input.KeyCode == Enum.KeyCode.End then
        gui:Destroy()
    end
end)

closeBtn.MouseButton1Click:Connect(function()
    menuOpen = false
    main.Visible = false
end)

--// FEATURE: GET CHARACTER
local function GetChar()
    return LocalPlayer.Character
end
local function GetRoot()
    local c = GetChar()
    return c and c:FindFirstChild("HumanoidRootPart")
end
local function GetHum()
    local c = GetChar()
    return c and c:FindFirstChildOfClass("Humanoid")
end

--// FEATURE: FIND BALL
local function FindBall()
    for _, obj in pairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") and (obj.Name:lower():find("ball") or obj.Name:lower():find("projectile")) then
            return obj
        end
    end
    return nil
end

--// FEATURE: AUTO-PARRY
local parryKey = Enum.KeyCode.F
local function DoAutoParry()
    if not BindState.AutoParry then return end
    local ball = FindBall()
    local root = GetRoot()
    if not ball or not root then return end
    local dist = (ball.Position - root.Position).Magnitude
    if dist < Config.AutoParry.distance then
        if Config.AutoCurve and Config.CurveMode > 1 then
            local curves = {
                [2] = CFrame.new(0, 0, -2),
                [3] = CFrame.new(-2, 0, 0),
                [4] = CFrame.new(2, 0, 0),
                [5] = CFrame.new(0, 2, 0),
                [6] = CFrame.new(math.random(-2,2), 0, math.random(-2,2)),
            }
            local cf = curves[Config.CurveMode]
            if cf then root.CFrame = root.CFrame * cf end
        end
        VirtualInputManager:SendKeyEvent(true, parryKey, false, game)
        task.wait(0.03)
        VirtualInputManager:SendKeyEvent(false, parryKey, false, game)
    end
end

--// VIRTUAL INPUT
local VirtualInputManager = game:GetService("VirtualInputManager")

--// FEATURE: GOD MODE
local godLoop = false
local function DoGodMode()
    if not BindState.GodMode then
        if godLoop then
            godLoop = false
            local hum = GetHum()
            if hum then hum.MaxHealth = 100; hum.Health = 100 end
        end
        return
    end
    godLoop = true
    local hum = GetHum()
    if hum then
        hum.MaxHealth = math.huge
        hum.Health = math.huge
    end
end

--// FEATURE: AUTO-SPAM (legit)
local lastSpam = 0
local function DoAutoSpam()
    if not BindState.AutoSpam then return end
    local now = tick()
    local rate = Config.AutoSpam.rate or 8
    local interval = 1 / rate
    if Config.AutoSpam.legit then
        interval = interval + math.random() * 0.02
    end
    if now - lastSpam < interval then return end
    lastSpam = now
    local spamKey = Config.AutoSpam.key or Enum.KeyCode.T
    VirtualInputManager:SendKeyEvent(true, spamKey, false, game)
    task.wait(0.01)
    VirtualInputManager:SendKeyEvent(false, spamKey, false, game)
end

--// FEATURE: SPEED HACK
local function DoSpeed()
    local hum = GetHum()
    if not hum then return end
    if BindState.SpeedHack then
        hum.WalkSpeed = 16 * (Config.SpeedHack.speed or 2)
    else
        hum.WalkSpeed = 16
    end
end

--// FEATURE: FLY
local flyBV = nil
local function DoFly()
    if not BindState.FlyHack then
        if flyBV then flyBV:Destroy(); flyBV = nil end
        return
    end
    local root = GetRoot()
    if not root then return end
    if not flyBV then
        flyBV = Instance.new("BodyVelocity")
        flyBV.MaxForce = Vector3.new(1,1,1) * 9e9
        flyBV.Velocity = Vector3.new(0,0,0)
        flyBV.Parent = root
    end
    local speed = (Config.FlyHack.speed or 2) * 50
    local cam = Workspace.CurrentCamera
    local dir = Vector3.new(0,0,0)
    if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir = dir + cam.CFrame.LookVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir = dir - cam.CFrame.LookVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir = dir - cam.CFrame.RightVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir = dir + cam.CFrame.RightVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir = dir + Vector3.new(0,1,0) end
    if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then dir = dir - Vector3.new(0,1,0) end
    flyBV.Velocity = dir * speed
end

--// FEATURE: NO CLIP
local noclipConn = nil
local function DoNoClip()
    if not BindState.NoClip then
        if noclipConn then noclipConn:Disconnect(); noclipConn = nil end
        local c = GetChar()
        if c then
            for _, p in pairs(c:GetDescendants()) do
                if p:IsA("BasePart") then p.CanCollide = true end
            end
        end
        return
    end
    if not noclipConn then
        noclipConn = RunService.Stepped:Connect(function()
            local c = GetChar()
            if c then
                for _, p in pairs(c:GetDescendants()) do
                    if p:IsA("BasePart") then p.CanCollide = false end
                end
            end
        end)
    end
end

--// FEATURE: INFINITE JUMP
local function DoInfJump()
    if not BindState.InfiniteJump then return end
    local hum = GetHum()
    if hum and UserInputService:IsKeyDown(Enum.KeyCode.Space) then
        hum:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end

--// FEATURE: ANTI-AFK
local lastAFK = 0
local function DoAntiAFK()
    if not BindState.AntiAFK then return end
    if tick() - lastAFK > 120 then
        VirtualInputManager:SendMouseMoveEvent(math.random(1,5), math.random(1,5), game)
        lastAFK = tick()
    end
end

--// FEATURE: TELEPORT TO BALL
local function DoTeleport()
    if not BindState.Teleport then return end
    local ball = FindBall()
    local root = GetRoot()
    if ball and root then
        root.CFrame = CFrame.new(ball.Position + Vector3.new(3, 0, 3))
    end
end

--// FEATURE: EMOTE SPAM
local lastEmote = 0
local function DoEmote()
    if not BindState.EmoteSpam then return end
    if tick() - lastEmote < 1.5 then return end
    lastEmote = tick()
    local hum = GetHum()
    if hum then
        local animator = hum:FindFirstChildOfClass("Animator")
        if animator then
            local emoteIds = {
                [1] = "rbxassetid://507770239",
                [2] = "rbxassetid://507771019",
                [3] = "rbxassetid://507771776",
            }
            local id = emoteIds[Config.EmoteSpam.emote] or emoteIds[1]
            local anim = Instance.new("Animation")
            anim.AnimationId = id
            animator:LoadAnimation(anim):Play()
        end
    end
end

--// FEATURE: SWORD CHANGER
local function DoSword()
    if not BindState.SwordChanger then return end
    local char = GetChar()
    if char then
        local tool = char:FindFirstChildOfClass("Tool")
        if tool then
            local swordColors = {
                [1] = Color3.new(1,1,1),
                [2] = Color3.fromRGB(0,255,255),
                [3] = Color3.fromRGB(255,100,0),
                [4] = Color3.fromRGB(0,150,255),
                [5] = Color3.fromRGB(150,0,255),
            }
            local col = swordColors[Config.SwordChanger.sword] or swordColors[1]
            for _, p in pairs(tool:GetDescendants()) do
                if p:IsA("BasePart") then
                    p.Color = col
                    p.Material = Enum.Material.Neon
                end
            end
        end
    end
end

--// FEATURE: ESP
local espObjects = {}
local function DoESP()
    if not BindState.ESP then
        for _, obj in pairs(espObjects) do obj:Destroy() end
        espObjects = {}
        return
    end
    local maxDist = Config.ESP.distance or 500
    for _, plr in pairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character and not espObjects[plr] then
            local root = plr.Character:FindFirstChild("HumanoidRootPart")
            local myRoot = GetRoot()
            if root and myRoot and (root.Position - myRoot.Position).Magnitude < maxDist then
                local bb = Instance.new("BillboardGui")
                bb.Size = UDim2.new(0, 100, 0, 30)
                bb.StudsOffset = Vector3.new(0, 3, 0)
                bb.AlwaysOnTop = true
                bb.Parent = root
                local lbl = Instance.new("TextLabel")
                lbl.Size = UDim2.new(1, 0, 1, 0)
                lbl.BackgroundTransparency = 1
                lbl.Text = plr.Name
                lbl.TextColor3 = Color3.fromRGB(166, 227, 161)
                lbl.Font = Enum.Font.GothamBold
                lbl.TextSize = 14
                lbl.Parent = bb
                espObjects[plr] = bb
            end
        end
    end
    for plr, obj in pairs(espObjects) do
        if not plr.Character or not plr.Character:FindFirstChild("HumanoidRootPart") then
            obj:Destroy()
            espObjects[plr] = nil
        end
    end
end

--// FEATURE: FULLBRIGHT
local function DoFullbright()
    if not BindState.Fullbright then
        Workspace.CurrentCamera.Brightness = 1
        return
    end
    local cam = Workspace.CurrentCamera
    if cam then
        cam.Brightness = 2
        cam.FogEnd = 1e6
    end
end

--// MAIN LOOP
RunService.Heartbeat:Connect(function()
    UpdateBinds()
    DoAutoParry()
    DoAutoSpam()
    DoGodMode()
    DoSpeed()
    DoFly()
    DoNoClip()
    DoInfJump()
    DoAntiAFK()
    DoTeleport()
    DoEmote()
    DoSword()
    DoESP()
    DoFullbright()

    -- FPS counter
    fpsLabel.Text = "FPS: " .. math.floor(1 / RunService.Heartbeat:Wait())
end)

--// UNLOAD
gui.Destroying:Connect(function()
    if flyBV then flyBV:Destroy() end
    if noclipConn then noclipConn:Disconnect() end
    godLoop = false
end)

print("[+] Blade Ball Mod Menu loaded! Press K to toggle.")