--[[
    BLADE BALL MOD MENU v3.0
    loadstring(game:HttpGet("https://raw.githubusercontent.com/Alexxboss01/bladeball/main/bladeball.lua"))()
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local CoreGui = game:GetService("CoreGui")

local LP = Players.LocalPlayer
local Mouse = LP:GetMouse()

--// INPUT SIM (executor-compatible)
local VIM = pcall(function() return game:GetService("VirtualInputManager") end) and game:GetService("VirtualInputManager") or nil
local function KeyPress(key)
    if VIM then VIM:SendKeyEvent(true, key, false, game) end
    if keypress then keypress(key) end
end
local function KeyRelease(key)
    if VIM then VIM:SendKeyEvent(false, key, false, game) end
    if keyrelease then keyrelease(key) end
end

--// CONFIG (flat, no nested tables for sliders)
local C = {
    -- toggles
    AutoParry = false, AutoDodge = false, AutoBlock = false, AutoAbility = false,
    AutoSpam = false, GodMode = false, SpeedHack = false, FlyHack = false,
    NoClip = false, InfiniteJump = false, EmoteSpam = false, SwordChanger = false,
    AntiAFK = false, Teleport = false, FreeCamera = false, ESP = false,
    Tracers = false, Chams = false, Fullbright = false, AutoCurve = true, SilentParry = false,
    -- modes (0=Always,1=Hold,2=Toggle)
    M_AutoParry = 1, M_AutoDodge = 1, M_AutoBlock = 1, M_AutoAbility = 1,
    M_AutoSpam = 1, M_GodMode = 1, M_SpeedHack = 1, M_FlyHack = 1,
    M_NoClip = 1, M_InfiniteJump = 1, M_EmoteSpam = 1, M_SwordChanger = 1,
    M_AntiAFK = 0, M_Teleport = 1, M_FreeCamera = 1, M_ESP = 1,
    M_Tracers = 1, M_Chams = 1, M_Fullbright = 1,
    -- keys
    K_AutoParry = Enum.KeyCode.F, K_AutoDodge = Enum.KeyCode.Q, K_AutoBlock = Enum.KeyCode.E,
    K_AutoAbility = Enum.KeyCode.R, K_AutoSpam = Enum.KeyCode.T, K_GodMode = Enum.KeyCode.H,
    K_SpeedHack = Enum.KeyCode.V, K_FlyHack = Enum.KeyCode.F2, K_NoClip = Enum.KeyCode.N,
    K_InfiniteJump = Enum.KeyCode.J, K_EmoteSpam = Enum.KeyCode.X, K_SwordChanger = Enum.KeyCode.C,
    K_AntiAFK = Enum.KeyCode.None, K_Teleport = Enum.KeyCode.Y, K_FreeCamera = Enum.KeyCode.F3,
    K_ESP = Enum.KeyCode.Z, K_Tracers = Enum.KeyCode.B, K_Chams = Enum.KeyCode.G, K_Fullbright = Enum.KeyCode.H,
    -- sliders
    S_ParryDist = 10, S_SpamRate = 8, S_SpeedMult = 2, S_FlySpeed = 2, S_ESPDist = 500,
    -- combos
    C_Emote = 1, C_Sword = 1, C_Curve = 1,
}

--// KEYBIND STATE
local active = {}
local function EvalBinds()
    for name, _ in pairs(C) do
        if name:sub(1,2) == "M_" then
            local feat = name:sub(3)
            local mode = C[name]
            local key = C["K_"..feat]
            if mode == 0 then active[feat] = C[feat]
            elseif mode == 1 then active[feat] = key ~= Enum.KeyCode.None and UserInputService:IsKeyDown(key)
            elseif mode == 2 then active[feat] = C[feat] end
        end
    end
    -- toggle mode edge detection
    for name, _ in pairs(C) do
        if name:sub(1,2) == "M_" and C[name] == 2 then
            local feat = name:sub(3)
            local key = C["K_"..feat]
            if key ~= Enum.KeyCode.None then
                local prev = _G["prev_"..feat] or false
                local cur = UserInputService:IsKeyDown(key)
                if cur and not prev then C[feat] = not C[feat] end
                _G["prev_"..feat] = cur
            end
        end
    end
end

--// GUI
local gui = Instance.new("ScreenGui")
gui.Name = "BBModMenu"
gui.ResetOnSpawn = false
pcall(function() gui.Parent = CoreGui end)
if not gui.Parent then gui.Parent = LP:WaitForChild("PlayerGui") end

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 500, 0, 460)
main.Position = UDim2.new(0, 200, 0, 150)
main.BackgroundColor3 = Color3.fromRGB(30,30,46)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0,6)

local bar = Instance.new("Frame")
bar.Size = UDim2.new(1,0,0,28)
bar.BackgroundColor3 = Color3.fromRGB(24,24,36)
bar.BorderSizePixel = 0
bar.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,-60,1,0)
title.Position = UDim2.new(0,10,0,0)
title.BackgroundTransparency = 1
title.Text = "Blade Ball Mod Menu v3.0"
title.TextColor3 = Color3.fromRGB(137,180,250)
title.Font = Enum.Font.GothamBold
title.TextSize = 14
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = bar

local fps = Instance.new("TextLabel")
fps.Size = UDim2.new(0,60,1,0)
fps.Position = UDim2.new(1,-60,0,0)
fps.BackgroundTransparency = 1
fps.Text = "FPS: --"
fps.TextColor3 = Color3.fromRGB(166,227,161)
fps.Font = Enum.Font.Gotham
fps.TextSize = 11
fps.TextXAlignment = Enum.TextXAlignment.Right
fps.Parent = bar

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0,22,0,22)
closeBtn.Position = UDim2.new(1,-24,0,3)
closeBtn.BackgroundColor3 = Color3.fromRGB(243,139,168)
closeBtn.BorderSizePixel = 0
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(30,30,46)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 11
closeBtn.Parent = bar
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0,3)

local tabBar = Instance.new("Frame")
tabBar.Size = UDim2.new(1,0,0,28)
tabBar.Position = UDim2.new(0,0,0,28)
tabBar.BackgroundColor3 = Color3.fromRGB(24,24,36)
tabBar.BorderSizePixel = 0
tabBar.Parent = main

local content = Instance.new("ScrollingFrame")
content.Size = UDim2.new(1,-8,1,-62)
content.Position = UDim2.new(0,4,0,58)
content.BackgroundTransparency = 1
content.BorderSizePixel = 0
content.ScrollBarThickness = 4
content.CanvasSize = UDim2.new(0,0,0,0)
content.Parent = main

local tabs = {}
local tabNames = {"Combat","Visuals","Exploit","Movement","Scripts"}
local curTab = 1

for i, name in ipairs(tabNames) do
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0,98,1,0)
    b.Position = UDim2.new(0,(i-1)*100,0,0)
    b.BackgroundColor3 = i==1 and Color3.fromRGB(30,30,46) or Color3.fromRGB(24,24,36)
    b.BorderSizePixel = 0
    b.Text = name
    b.TextColor3 = i==1 and Color3.fromRGB(137,180,250) or Color3.fromRGB(108,112,137)
    b.Font = Enum.Font.Gotham
    b.TextSize = 12
    b.Parent = tabBar
    tabs[i] = b
    b.MouseButton1Click:Connect(function()
        curTab = i
        for j, tb in pairs(tabs) do
            tb.BackgroundColor3 = j==i and Color3.fromRGB(30,30,46) or Color3.fromRGB(24,24,36)
            tb.TextColor3 = j==i and Color3.fromRGB(137,180,250) or Color3.fromRGB(108,112,137)
        end
        BuildContent()
    end)
end

--// CONTENT BUILDER
local items = {}
local function Clear()
    for _, it in pairs(items) do it:Destroy() end
    items = {}
end

local function AddRow(y, h)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1,0,0,h)
    row.Position = UDim2.new(0,0,0,y)
    row.BackgroundTransparency = 1
    row.Parent = content
    table.insert(items, row)
    return row, y+h
end

local function Label(row, text, x)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(0, x or 140, 1, 0)
    l.Position = UDim2.new(0,0,0,0)
    l.BackgroundTransparency = 1
    l.Text = text
    l.TextColor3 = Color3.fromRGB(205,214,244)
    l.Font = Enum.Font.Gotham
    l.TextSize = 12
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Parent = row
    return l
end

local function Toggle(row, feat, x)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0,16,0,16)
    b.Position = UDim2.new(0,x or 0,0.5,-8)
    b.BackgroundColor3 = C[feat] and Color3.fromRGB(137,180,250) or Color3.fromRGB(17,17,27)
    b.BorderSizePixel = 0
    b.Text = ""
    b.Parent = row
    Instance.new("UICorner", b).CornerRadius = UDim.new(0,2)
    b.MouseButton1Click:Connect(function()
        C[feat] = not C[feat]
        b.BackgroundColor3 = C[feat] and Color3.fromRGB(137,180,250) or Color3.fromRGB(17,17,27)
    end)
end

local function Keybind(row, feat, x)
    local modes = {"Always","Hold","Toggle"}
    local mb = Instance.new("TextButton")
    mb.Size = UDim2.new(0,60,0,16)
    mb.Position = UDim2.new(0,x or 160,0.5,-8)
    mb.BackgroundColor3 = Color3.fromRGB(49,50,68)
    mb.BorderSizePixel = 0
    mb.Text = modes[C["M_"..feat]+1]
    mb.TextColor3 = Color3.fromRGB(249,226,175)
    mb.Font = Enum.Font.Gotham
    mb.TextSize = 10
    mb.Parent = row
    Instance.new("UICorner", mb).CornerRadius = UDim.new(0,2)
    mb.MouseButton1Click:Connect(function()
        C["M_"..feat] = (C["M_"..feat]+1)%3
        mb.Text = modes[C["M_"..feat]+1]
    end)

    local kb = Instance.new("TextButton")
    kb.Size = UDim2.new(0,70,0,16)
    kb.Position = UDim2.new(0,(x or 160)+64,0.5,-8)
    kb.BackgroundColor3 = Color3.fromRGB(49,50,68)
    kb.BorderSizePixel = 0
    kb.Text = C["K_"..feat] and C["K_"..feat].Name or "None"
    kb.TextColor3 = Color3.fromRGB(137,180,250)
    kb.Font = Enum.Font.Gotham
    kb.TextSize = 10
    kb.Parent = row
    Instance.new("UICorner", kb).CornerRadius = UDim.new(0,2)
    local waiting = false
    kb.MouseButton1Click:Connect(function() waiting = true; kb.Text = "..." end)
    UserInputService.InputBegan:Connect(function(inp, gpe)
        if waiting and not gpe then
            C["K_"..feat] = inp.KeyCode
            kb.Text = inp.KeyCode.Name
            waiting = false
        end
    end)
end

local function Slider(row, feat, min, max, x)
    Label(row, "", 0)
    local vl = Instance.new("TextLabel")
    vl.Size = UDim2.new(0,40,1,0)
    vl.Position = UDim2.new(0,x or 160,0,0)
    vl.BackgroundTransparency = 1
    vl.Text = tostring(C[feat])
    vl.TextColor3 = Color3.fromRGB(249,226,175)
    vl.Font = Enum.Font.Gotham
    vl.TextSize = 10
    vl.Parent = row

    local tr = Instance.new("Frame")
    tr.Size = UDim2.new(0,120,0,4)
    tr.Position = UDim2.new(0,(x or 160)+42,0.5,-2)
    tr.BackgroundColor3 = Color3.fromRGB(17,17,27)
    tr.BorderSizePixel = 0
    tr.Parent = row
    Instance.new("UICorner", tr).CornerRadius = UDim.new(0,2)

    local fl = Instance.new("Frame")
    fl.Size = UDim2.new((C[feat]-min)/(max-min),0,1,0)
    fl.BackgroundColor3 = Color3.fromRGB(137,180,250)
    fl.BorderSizePixel = 0
    fl.Parent = tr
    Instance.new("UICorner", fl).CornerRadius = UDim.new(0,2)

    local drag = false
    tr.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 then drag=true end end)
    UserInputService.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 then drag=false end end)
    UserInputService.InputChanged:Connect(function(i)
        if drag and i.UserInputType==Enum.UserInputType.MouseMovement then
            local rel = math.clamp((i.Position.X - tr.AbsolutePosition.X)/120, 0, 1)
            C[feat] = math.floor(min + rel*(max-min) + 0.5)
            fl.Size = UDim2.new(rel,0,1,0)
            vl.Text = tostring(C[feat])
        end
    end)
end

local function Combo(row, feat, names, x)
    local idx = C[feat] or 1
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0,140,0,16)
    b.Position = UDim2.new(0,x or 160,0.5,-8)
    b.BackgroundColor3 = Color3.fromRGB(49,50,68)
    b.BorderSizePixel = 0
    b.Text = names[idx]
    b.TextColor3 = Color3.fromRGB(137,180,250)
    b.Font = Enum.Font.Gotham
    b.TextSize = 10
    b.Parent = row
    Instance.new("UICorner", b).CornerRadius = UDim.new(0,2)
    b.MouseButton1Click:Connect(function()
        idx = idx % #names + 1
        C[feat] = idx
        b.Text = names[idx]
    end)
end

local emotes = {"Default","Dance","Dance2","Dance3","Laugh","Cheer","Wave","Point","Sit","Lay","Salute","Shrug","Facepalm","Flex","Clap","Beg","Cry","Angry","Sleep","Float","Spin","Backflip","Frontflip","Breakdance"}
local swords = {"Default","Classic","Neon","Flaming","Ice","Void","Golden","Rainbow","Galaxy","Shadow","Crystal","Plasma","Toxic","Phantom","Inferno","Frost","Thunder","Celestial"}
local curves = {"Front","Backwards","Left","Right","Up","Random"}

function BuildContent()
    Clear()
    local y = 0
    local function section(title)
        local r, ny = AddRow(y, 18)
        Label(r, title, 0).TextColor3 = Color3.fromRGB(137,180,250)
        y = ny + 2
    end
    local function tog(feat, label)
        local r, ny = AddRow(y, 20)
        Toggle(r, feat, 0)
        Label(r, label, 22)
        Keybind(r, feat, 300)
        y = ny
    end
    local function sld(feat, label, min, max)
        local r, ny = AddRow(y, 20)
        Label(r, label, 0)
        Slider(r, feat, min, max, 100)
        y = ny
    end
    local function cmb(feat, label, names)
        local r, ny = AddRow(y, 20)
        Label(r, label, 0)
        Combo(r, feat, names, 100)
        y = ny
    end

    if curTab == 1 then
        section("=== AUTO-PARRY ===")
        tog("AutoParry","Auto Parry")
        sld("S_ParryDist","Distance",1,30)
        tog("AutoCurve","Auto Curve")
        cmb("C_Curve","Curve",curves)
        tog("SilentParry","Silent")
        section("=== AUTO-DODGE ===")
        tog("AutoDodge","Auto Dodge")
        section("=== AUTO-BLOCK ===")
        tog("AutoBlock","Auto Block")
        section("=== AUTO-ABILITY ===")
        tog("AutoAbility","Auto Ability")
        section("=== AUTO-SPAM ===")
        tog("AutoSpam","Auto Spam")
        sld("S_SpamRate","Rate",1,20)
    elseif curTab == 2 then
        section("=== ESP ===")
        tog("ESP","Player ESP")
        sld("S_ESPDist","Distance",50,2000)
        section("=== TRACERS ===")
        tog("Tracers","Tracers")
        section("=== CHAMS ===")
        tog("Chams","Chams")
        section("=== FULLBRIGHT ===")
        tog("Fullbright","Fullbright")
    elseif curTab == 3 then
        section("=== GOD MODE ===")
        tog("GodMode","God Mode")
        section("=== EMOTE SPAM ===")
        tog("EmoteSpam","Emote Spam")
        cmb("C_Emote","Emote",emotes)
        section("=== SWORD CHANGER ===")
        tog("SwordChanger","Sword")
        cmb("C_Sword","Sword",swords)
        section("=== ANTI-AFK ===")
        tog("AntiAFK","Anti-AFK")
        section("=== TELEPORT ===")
        tog("Teleport","TP to Ball")
    elseif curTab == 4 then
        section("=== SPEED ===")
        tog("SpeedHack","Speed Hack")
        sld("S_SpeedMult","Mult",1,5)
        section("=== FLY ===")
        tog("FlyHack","Fly Hack")
        sld("S_FlySpeed","Speed",1,5)
        section("=== NO CLIP ===")
        tog("NoClip","No Clip")
        section("=== INF JUMP ===")
        tog("InfiniteJump","Inf Jump")
        section("=== FREE CAM ===")
        tog("FreeCamera","Free Cam")
    else
        section("=== INFO ===")
        local r = AddRow(y, 20)
        Label(r, "K = Toggle Menu | END = Unload", 0)
        y = y + 22
        local r2 = AddRow(y, 20)
        Label(r2, "loadstring(game:HttpGet", 0)
        y = y + 22
        local r3 = AddRow(y, 20)
        Label(r3, "  \"https://raw.githubusercontent.com", 0)
        y = y + 22
        local r4 = AddRow(y, 20)
        Label(r4, "  /Alexxboss01/bladeball/main/bladeball.lua", 0)
        y = y + 22
        local r5 = AddRow(y, 20)
        Label(r5, "))()", 0)
    end
    content.CanvasSize = UDim2.new(0,0,0,y)
end
BuildContent()

--// TOGGLE
local open = true
UserInputService.InputBegan:Connect(function(inp, gpe)
    if gpe then return end
    if inp.KeyCode == Enum.KeyCode.K then open = not open; main.Visible = open end
    if inp.KeyCode == Enum.KeyCode.End then gui:Destroy() end
end)
closeBtn.MouseButton1Click:Connect(function() open=false; main.Visible=false end)

--// HELPERS
local function Char() return LP.Character end
local function Root() local c=Char() return c and c:FindFirstChild("HumanoidRootPart") end
local function Hum() local c=Char() return c and c:FindFirstChildOfClass("Humanoid") end

local cachedBall = nil
local ballScanTime = 0
local function Ball()
    if tick() - ballScanTime < 1 then return cachedBall end
    ballScanTime = tick()
    cachedBall = nil
    for _, o in pairs(Workspace:GetDescendants()) do
        if o:IsA("BasePart") and (o.Name:lower():find("ball") or o.Name:lower():find("projectile")) then
            cachedBall = o
            return o
        end
    end
    return nil
end

--// FEATURES
local lastSpam = 0
local function DoSpam()
    if not active.AutoSpam then return end
    local now = tick()
    local iv = 1 / math.max(1, C.S_SpamRate)
    if now - lastSpam < iv then return end
    lastSpam = now
    KeyPress(C.K_AutoSpam)
    task.wait(0.01)
    KeyRelease(C.K_AutoSpam)
end

local function DoParry()
    if not active.AutoParry then return end
    local b, r = Ball(), Root()
    if not b or not r then return end
    if (b.Position - r.Position).Magnitude < C.S_ParryDist then
        if C.AutoCurve and C.C_Curve > 1 then
            local offs = {[2]=Vector3.new(0,0,-2),[3]=Vector3.new(-2,0,0),[4]=Vector3.new(2,0,0),[5]=Vector3.new(0,2,0),[6]=Vector3.new(math.random(-2,2),0,math.random(-2,2))}
            local o = offs[C.C_Curve]
            if o then r.CFrame = r.CFrame * CFrame.new(o) end
        end
        KeyPress(C.K_AutoParry)
        task.wait(0.03)
        KeyRelease(C.K_AutoParry)
    end
end

local godOn = false
local function DoGod()
    if active.GodMode then
        if not godOn then
            godOn = true
            local h = Hum()
            if h then h.MaxHealth = math.huge; h.Health = math.huge end
        end
    else
        if godOn then
            godOn = false
            local h = Hum()
            if h then h.MaxHealth = 100; h.Health = 100 end
        end
    end
end

local function DoSpeed()
    local h = Hum()
    if h then h.WalkSpeed = active.SpeedHack and 16 * C.S_SpeedMult or 16 end
end

local flyBV = nil
local function DoFly()
    if not active.FlyHack then
        if flyBV then flyBV:Destroy(); flyBV=nil end
        return
    end
    local r = Root()
    if not r then return end
    if not flyBV then
        flyBV = Instance.new("BodyVelocity")
        flyBV.MaxForce = Vector3.new(1,1,1)*9e9
        flyBV.Velocity = Vector3.new(0,0,0)
        flyBV.Parent = r
    end
    local sp = C.S_FlySpeed * 50
    local cam = Workspace.CurrentCamera
    local d = Vector3.new(0,0,0)
    if UserInputService:IsKeyDown(Enum.KeyCode.W) then d=d+cam.CFrame.LookVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.S) then d=d-cam.CFrame.LookVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.A) then d=d-cam.CFrame.RightVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.D) then d=d+cam.CFrame.RightVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.Space) then d=d+Vector3.new(0,1,0) end
    if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then d=d-Vector3.new(0,1,0) end
    flyBV.Velocity = d * sp
end

local noclipConn = nil
local function DoNoclip()
    if not active.NoClip then
        if noclipConn then noclipConn:Disconnect(); noclipConn=nil end
        return
    end
    if not noclipConn then
        noclipConn = RunService.Stepped:Connect(function()
            local c = Char()
            if c then for _,p in pairs(c:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide=false end end end
        end)
    end
end

local function DoJump()
    if active.InfiniteJump and UserInputService:IsKeyDown(Enum.KeyCode.Space) then
        local h = Hum()
        if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end

local lastAFK = 0
local function DoAFK()
    if active.AntiAFK and tick()-lastAFK>120 then
        KeyPress(Enum.KeyCode.Space); task.wait(0.05); KeyRelease(Enum.KeyCode.Space)
        lastAFK = tick()
    end
end

local function DoTP()
    if active.Teleport then
        local b,r = Ball(),Root()
        if b and r then r.CFrame = CFrame.new(b.Position+Vector3.new(3,0,3)) end
    end
end

local lastEmote = 0
local function DoEmote()
    if not active.EmoteSpam or tick()-lastEmote<1.5 then return end
    lastEmote = tick()
    local h = Hum()
    if h then
        local an = h:FindFirstChildOfClass("Animator")
        if an then
            local ids = {"rbxassetid://507770239","rbxassetid://507771019","rbxassetid://507771776"}
            local a = Instance.new("Animation")
            a.AnimationId = ids[C.C_Emote] or ids[1]
            pcall(function() an:LoadAnimation(a):Play() end)
        end
    end
end

local function DoSword()
    if not active.SwordChanger then return end
    local c = Char()
    if c then
        local t = c:FindFirstChildOfClass("Tool")
        if t then
            local cols = {Color3.new(1,1,1),Color3.fromRGB(0,255,255),Color3.fromRGB(255,100,0),Color3.fromRGB(0,150,255),Color3.fromRGB(150,0,255)}
            local col = cols[C.C_Sword] or cols[1]
            for _,p in pairs(t:GetDescendants()) do
                if p:IsA("BasePart") then p.Color=col; p.Material=Enum.Material.Neon end
            end
        end
    end
end

local espMap = {}
local function DoESP()
    if not active.ESP then
        for _,o in pairs(espMap) do o:Destroy() end
        espMap = {}
        return
    end
    local mr = Root()
    if not mr then return end
    for _,pl in pairs(Players:GetPlayers()) do
        if pl ~= LP and pl.Character and not espMap[pl] then
            local r = pl.Character:FindFirstChild("HumanoidRootPart")
            if r and (r.Position-mr.Position).Magnitude < C.S_ESPDist then
                local bb = Instance.new("BillboardGui")
                bb.Size = UDim2.new(0,100,0,20)
                bb.StudsOffset = Vector3.new(0,3,0)
                bb.AlwaysOnTop = true
                bb.Parent = r
                local l = Instance.new("TextLabel")
                l.Size = UDim2.new(1,0,1,0)
                l.BackgroundTransparency = 1
                l.Text = pl.Name
                l.TextColor3 = Color3.fromRGB(166,227,161)
                l.Font = Enum.Font.GothamBold
                l.TextSize = 13
                l.Parent = bb
                espMap[pl] = bb
            end
        end
    end
    for pl,o in pairs(espMap) do
        if not pl.Character or not pl.Character:FindFirstChild("HumanoidRootPart") then o:Destroy(); espMap[pl]=nil end
    end
end

local function DoBright()
    local cam = Workspace.CurrentCamera
    if cam then
        cam.Brightness = active.Fullbright and 2 or 1
        if active.Fullbright then cam.FogEnd = 1e6 end
    end
end

--// MAIN LOOP
RunService.Heartbeat:Connect(function()
    EvalBinds()
    DoParry()
    DoSpam()
    DoGod()
    DoSpeed()
    DoFly()
    DoNoclip()
    DoJump()
    DoAFK()
    DoTP()
    DoEmote()
    DoSword()
    DoESP()
    DoBright()
    fps.Text = "FPS: "..math.floor(1/RunService.Heartbeat:Wait())
end)

print("[+] Blade Ball Mod Menu loaded! Press K to toggle.")
