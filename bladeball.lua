--[[
    BLADE BALL MOD MENU v4.0 — PREMIUM
    loadstring(game:HttpGet("https://raw.githubusercontent.com/Alexxboss01/bladeball/main/bladeball.lua"))()
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local RS = game:GetService("ReplicatedStorage")
local CoreGui = game:GetService("CoreGui")
local LP = Players.LocalPlayer

--// INPUT
local VIM
pcall(function() VIM = game:GetService("VirtualInputManager") end)
local function KP(k) if VIM then VIM:SendKeyEvent(true,k,false,game) end; if keypress then keypress(k) end end
local function KR(k) if VIM then VIM:SendKeyEvent(false,k,false,game) end; if keyrelease then keyrelease(k) end end

--// CONFIG
local C = {
    AutoParry=false, AutoDodge=false, AutoBlock=false, AutoAbility=false,
    AutoSpam=false, GodMode=false, SpeedHack=false, FlyHack=false,
    NoClip=false, InfJump=false, EmoteSpam=false, SwordChanger=false,
    AntiAFK=false, Teleport=false, ESP=false, Fullbright=false,
    AutoCurve=true, SilentParry=false,
    M_AutoParry=1, M_AutoDodge=1, M_AutoBlock=1, M_AutoAbility=1,
    M_AutoSpam=1, M_GodMode=1, M_SpeedHack=1, M_FlyHack=1,
    M_NoClip=1, M_InfJump=1, M_EmoteSpam=1, M_SwordChanger=1,
    M_AntiAFK=0, M_Teleport=1, M_ESP=1, M_Fullbright=1,
    K_AutoParry=Enum.KeyCode.F, K_AutoDodge=Enum.KeyCode.Q, K_AutoBlock=Enum.KeyCode.E,
    K_AutoAbility=Enum.KeyCode.R, K_AutoSpam=Enum.KeyCode.T, K_GodMode=Enum.KeyCode.H,
    K_SpeedHack=Enum.KeyCode.V, K_FlyHack=Enum.KeyCode.F2, K_NoClip=Enum.KeyCode.N,
    K_InfJump=Enum.KeyCode.J, K_EmoteSpam=Enum.KeyCode.X, K_SwordChanger=Enum.KeyCode.C,
    K_AntiAFK=Enum.KeyCode.None, K_Teleport=Enum.KeyCode.Y, K_ESP=Enum.KeyCode.Z,
    K_Fullbright=Enum.KeyCode.G,
    S_ParryDist=10, S_SpamRate=8, S_SpeedMult=2, S_FlySpeed=2, S_ESPDist=500,
    C_Emote=1, C_Sword=1, C_Curve=1,
}

--// AUTO-DETECT SWORDS
local swordList = {"Default"}
local function ScanSwords()
    swordList = {"Default"}
    for _, t in pairs(LP.Backpack:GetChildren()) do
        if t:IsA("Tool") then table.insert(swordList, t.Name) end
    end
    local char = LP.Character
    if char then
        for _, t in pairs(char:GetChildren()) do
            if t:IsA("Tool") then table.insert(swordList, t.Name) end
        end
    end
    for _, obj in pairs(RS:GetDescendants()) do
        if obj:IsA("Tool") and obj.Name:lower():find("sword") or obj.Name:lower():find("blade") then
            table.insert(swordList, obj.Name)
        end
    end
end
ScanSwords()

--// AUTO-DETECT EMOTES
local emoteList = {"Default"}
local emoteIds = {}
local function ScanEmotes()
    emoteList = {"Default"}
    emoteIds = {}
    local catalog = {507770239,507771019,507771776,507771776,507772946,507773469,507774268,507774789,507775664,507776043}
    local names = {"Dance","Dance2","Dance3","Laugh","Cheer","Wave","Point","Sit","Lay","Salute"}
    for i, id in ipairs(catalog) do
        table.insert(emoteList, names[i] or ("Emote"..i))
        table.insert(emoteIds, "rbxassetid://"..id)
    end
end
ScanEmotes()

--// KEYBINDS
local active = {}
local prevState = {}
local function EvalBinds()
    for name, _ in pairs(C) do
        if name:sub(1,2)=="M_" then
            local feat = name:sub(3)
            local mode = C[name]
            local key = C["K_"..feat]
            if mode==0 then active[feat]=C[feat]
            elseif mode==1 then active[feat]= key and key~=Enum.KeyCode.None and UserInputService:IsKeyDown(key) or false
            elseif mode==2 then
                local cur = key and key~=Enum.KeyCode.None and UserInputService:IsKeyDown(key) or false
                if cur and not prevState[feat] then C[feat]=not C[feat] end
                prevState[feat]=cur
                active[feat]=C[feat]
            end
        end
    end
end

--// GUI
local gui = Instance.new("ScreenGui")
gui.Name = "BBPremium"
gui.ResetOnSpawn = false
pcall(function() gui.Parent = CoreGui end)
if not gui.Parent then gui.Parent = LP:WaitForChild("PlayerGui") end

local main = Instance.new("Frame")
main.Size = UDim2.new(0,600,0,560)
main.Position = UDim2.new(0,200,0,120)
main.BackgroundColor3 = Color3.fromRGB(30,30,46)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
main.Parent = gui
Instance.new("UICorner",main).CornerRadius=UDim.new(0,8)

local bar = Instance.new("Frame")
bar.Size=UDim2.new(1,0,0,32)
bar.BackgroundColor3=Color3.fromRGB(24,24,36)
bar.BorderSizePixel=0
bar.Parent=main

local title = Instance.new("TextLabel")
title.Size=UDim2.new(1,-80,1,0)
title.Position=UDim2.new(0,12,0,0)
title.BackgroundTransparency=1
title.Text="Blade Ball Mod Menu v4.0 PREMIUM"
title.TextColor3=Color3.fromRGB(137,180,250)
title.Font=Enum.Font.GothamBold
title.TextSize=16
title.TextXAlignment=Enum.TextXAlignment.Left
title.Parent=bar

local fpsLbl = Instance.new("TextLabel")
fpsLbl.Size=UDim2.new(0,70,1,0)
fpsLbl.Position=UDim2.new(1,-70,0,0)
fpsLbl.BackgroundTransparency=1
fpsLbl.Text="FPS: --"
fpsLbl.TextColor3=Color3.fromRGB(166,227,161)
fpsLbl.Font=Enum.Font.Gotham
fpsLbl.TextSize=12
fpsLbl.TextXAlignment=Enum.TextXAlignment.Right
fpsLbl.Parent=bar

local closeBtn = Instance.new("TextButton")
closeBtn.Size=UDim2.new(0,24,0,24)
closeBtn.Position=UDim2.new(1,-26,0,4)
closeBtn.BackgroundColor3=Color3.fromRGB(243,139,168)
closeBtn.BorderSizePixel=0
closeBtn.Text="X"
closeBtn.TextColor3=Color3.fromRGB(30,30,46)
closeBtn.Font=Enum.Font.GothamBold
closeBtn.TextSize=12
closeBtn.Parent=bar
Instance.new("UICorner",closeBtn).CornerRadius=UDim.new(0,3)

local tabBar = Instance.new("Frame")
tabBar.Size=UDim2.new(1,0,0,32)
tabBar.Position=UDim2.new(0,0,0,32)
tabBar.BackgroundColor3=Color3.fromRGB(24,24,36)
tabBar.BorderSizePixel=0
tabBar.Parent=main

local content = Instance.new("ScrollingFrame")
content.Size=UDim2.new(1,-10,1,-70)
content.Position=UDim2.new(0,5,0,66)
content.BackgroundTransparency=1
content.BorderSizePixel=0
content.ScrollBarThickness=5
content.ScrollBarImageColor3=Color3.fromRGB(137,180,250)
content.CanvasSize=UDim2.new(0,0,0,0)
content.Parent=main

local tabs={}
local tabNames={"Combat","Visuals","Exploit","Movement","Scripts"}
local curTab=1
for i,name in ipairs(tabNames) do
    local b=Instance.new("TextButton")
    b.Size=UDim2.new(0,118,1,0)
    b.Position=UDim2.new(0,(i-1)*120,0,0)
    b.BackgroundColor3=i==1 and Color3.fromRGB(30,30,46) or Color3.fromRGB(24,24,36)
    b.BorderSizePixel=0
    b.Text=name
    b.TextColor3=i==1 and Color3.fromRGB(137,180,250) or Color3.fromRGB(108,112,137)
    b.Font=Enum.Font.GothamBold
    b.TextSize=14
    b.Parent=tabBar
    tabs[i]=b
    b.MouseButton1Click:Connect(function()
        curTab=i
        for j,tb in pairs(tabs) do
            tb.BackgroundColor3=j==i and Color3.fromRGB(30,30,46) or Color3.fromRGB(24,24,36)
            tb.TextColor3=j==i and Color3.fromRGB(137,180,250) or Color3.fromRGB(108,112,137)
        end
        Build()
    end)
end

--// BUILDERS
local items={}
local function Clear() for _,it in pairs(items) do it:Destroy() end; items={} end
local function Row(h)
    local r=Instance.new("Frame")
    r.Size=UDim2.new(1,0,0,h)
    r.BackgroundTransparency=1
    r.Parent=content
    table.insert(items,r)
    return r
end
local function Lbl(r,text,x,w)
    local l=Instance.new("TextLabel")
    l.Size=UDim2.new(0,w or 160,1,0)
    l.Position=UDim2.new(0,x or 0,0,0)
    l.BackgroundTransparency=1
    l.Text=text
    l.TextColor3=Color3.fromRGB(205,214,244)
    l.Font=Enum.Font.Gotham
    l.TextSize=14
    l.TextXAlignment=Enum.TextXAlignment.Left
    l.Parent=r
    return l
end

local dragSlider=nil
local function Toggle(r,feat,x)
    local b=Instance.new("TextButton")
    b.Size=UDim2.new(0,20,0,20)
    b.Position=UDim2.new(0,x or 0,0.5,-10)
    b.BackgroundColor3=C[feat] and Color3.fromRGB(137,180,250) or Color3.fromRGB(17,17,27)
    b.BorderSizePixel=0
    b.Text=""
    b.Parent=r
    Instance.new("UICorner",b).CornerRadius=UDim.new(0,3)
    b.MouseButton1Click:Connect(function()
        C[feat]=not C[feat]
        b.BackgroundColor3=C[feat] and Color3.fromRGB(137,180,250) or Color3.fromRGB(17,17,27)
    end)
end

local function Keybind(r,feat,x)
    local modes={"Always","Hold","Toggle"}
    local mb=Instance.new("TextButton")
    mb.Size=UDim2.new(0,70,0,20)
    mb.Position=UDim2.new(0,x or 340,0.5,-10)
    mb.BackgroundColor3=Color3.fromRGB(49,50,68)
    mb.BorderSizePixel=0
    mb.Text=modes[C["M_"..feat]+1]
    mb.TextColor3=Color3.fromRGB(249,226,175)
    mb.Font=Enum.Font.Gotham
    mb.TextSize=11
    mb.Parent=r
    Instance.new("UICorner",mb).CornerRadius=UDim.new(0,3)
    mb.MouseButton1Click:Connect(function()
        C["M_"..feat]=(C["M_"..feat]+1)%3
        mb.Text=modes[C["M_"..feat]+1]
    end)
    local kb=Instance.new("TextButton")
    kb.Size=UDim2.new(0,80,0,20)
    kb.Position=UDim2.new(0,(x or 340)+74,0.5,-10)
    kb.BackgroundColor3=Color3.fromRGB(49,50,68)
    kb.BorderSizePixel=0
    kb.Text=C["K_"..feat] and C["K_"..feat].Name or "None"
    kb.TextColor3=Color3.fromRGB(137,180,250)
    kb.Font=Enum.Font.Gotham
    kb.TextSize=11
    kb.Parent=r
    Instance.new("UICorner",kb).CornerRadius=UDim.new(0,3)
    local waiting=false
    kb.MouseButton1Click:Connect(function() waiting=true; kb.Text="..." end)
    local conn
    conn=UserInputService.InputBegan:Connect(function(inp,gpe)
        if waiting and not gpe then
            C["K_"..feat]=inp.KeyCode
            kb.Text=inp.KeyCode.Name
            waiting=false
        end
    end)
end

local function Slider(r,feat,min,max,x)
    Lbl(r,"",0,1)
    local vl=Instance.new("TextLabel")
    vl.Size=UDim2.new(0,50,1,0)
    vl.Position=UDim2.new(0,x or 160,0,0)
    vl.BackgroundTransparency=1
    vl.Text=tostring(C[feat])
    vl.TextColor3=Color3.fromRGB(249,226,175)
    vl.Font=Enum.Font.GothamBold
    vl.TextSize=12
    vl.Parent=r
    local tr=Instance.new("Frame")
    tr.Size=UDim2.new(0,180,0,6)
    tr.Position=UDim2.new(0,(x or 160)+52,0.5,-3)
    tr.BackgroundColor3=Color3.fromRGB(17,17,27)
    tr.BorderSizePixel=0
    tr.Parent=r
    Instance.new("UICorner",tr).CornerRadius=UDim.new(0,3)
    local fl=Instance.new("Frame")
    fl.Size=UDim2.new((C[feat]-min)/(max-min),0,1,0)
    fl.BackgroundColor3=Color3.fromRGB(137,180,250)
    fl.BorderSizePixel=0
    fl.Parent=tr
    Instance.new("UICorner",fl).CornerRadius=UDim.new(0,3)
    tr.InputBegan:Connect(function(i)
        if i.UserInputType==Enum.UserInputType.MouseButton1 then dragSlider={feat=feat,min=min,max=max,track=tr,fill=fl,vl=vl} end
    end)
end

UserInputService.InputChanged:Connect(function(i)
    if dragSlider and i.UserInputType==Enum.UserInputType.MouseMovement then
        local d=dragSlider
        local rel=math.clamp((i.Position.X-d.track.AbsolutePosition.X)/180,0,1)
        C[d.feat]=math.floor(d.min+rel*(d.max-d.min)+0.5)
        d.fill.Size=UDim2.new(rel,0,1,0)
        d.vl.Text=tostring(C[d.feat])
    end
end)
UserInputService.InputEnded:Connect(function(i)
    if i.UserInputType==Enum.UserInputType.MouseButton1 then dragSlider=nil end
end)

local function Combo(r,feat,names,x)
    local idx=C[feat] or 1
    local b=Instance.new("TextButton")
    b.Size=UDim2.new(0,180,0,20)
    b.Position=UDim2.new(0,x or 160,0.5,-10)
    b.BackgroundColor3=Color3.fromRGB(49,50,68)
    b.BorderSizePixel=0
    b.Text=names[idx] or names[1]
    b.TextColor3=Color3.fromRGB(137,180,250)
    b.Font=Enum.Font.Gotham
    b.TextSize=11
    b.Parent=r
    Instance.new("UICorner",b).CornerRadius=UDim.new(0,3)
    b.MouseButton1Click:Connect(function()
        idx=idx%#names+1
        C[feat]=idx
        b.Text=names[idx]
    end)
end

local curveNames={"Front","Backwards","Left","Right","Up","Random"}

function Build()
    Clear()
    local y=0
    local function sec(t)
        local r=Row(22)
        Lbl(r,t,0,600).TextColor3=Color3.fromRGB(137,180,250)
        Lbl(r,t,0,600).Font=Enum.Font.GothamBold
        y=y+24
    end
    local function tog(feat,label)
        local r=Row(28)
        Toggle(r,feat,4)
        Lbl(r,label,30,200)
        Keybind(r,feat,380)
        y=y+30
    end
    local function sld(feat,label,mn,mx)
        local r=Row(28)
        Lbl(r,label,4,150)
        Slider(r,feat,mn,mx,160)
        y=y+30
    end
    local function cmb(feat,label,names)
        local r=Row(28)
        Lbl(r,label,4,150)
        Combo(r,feat,names,160)
        y=y+30
    end

    if curTab==1 then
        sec("=== AUTO-PARRY ===")
        tog("AutoParry","Auto Parry")
        sld("S_ParryDist","Distance",1,30)
        tog("AutoCurve","Auto Curve")
        cmb("C_Curve","Curve Mode",curveNames)
        tog("SilentParry","Silent Parry")
        sec("=== AUTO-DODGE ===")
        tog("AutoDodge","Auto Dodge")
        sec("=== AUTO-BLOCK ===")
        tog("AutoBlock","Auto Block")
        sec("=== AUTO-ABILITY ===")
        tog("AutoAbility","Auto Ability")
        sec("=== AUTO-SPAM ===")
        tog("AutoSpam","Auto Spam")
        sld("S_SpamRate","Spam Rate",1,20)
    elseif curTab==2 then
        sec("=== PLAYER ESP ===")
        tog("ESP","Player ESP")
        sld("S_ESPDist","Distance",50,2000)
        sec("=== FULLBRIGHT ===")
        tog("Fullbright","Fullbright")
    elseif curTab==3 then
        sec("=== GOD MODE ===")
        tog("GodMode","God Mode")
        sec("=== EMOTE SPAM ===")
        tog("EmoteSpam","Emote Spam")
        cmb("C_Emote","Emote",emoteList)
        sec("=== SWORD CHANGER ===")
        tog("SwordChanger","Sword Changer")
        cmb("C_Sword","Sword",swordList)
        sec("=== ANTI-AFK ===")
        tog("AntiAFK","Anti-AFK")
        sec("=== TELEPORT ===")
        tog("Teleport","TP to Ball")
    elseif curTab==4 then
        sec("=== SPEED HACK ===")
        tog("SpeedHack","Speed Hack")
        sld("S_SpeedMult","Speed Mult",1,5)
        sec("=== FLY HACK ===")
        tog("FlyHack","Fly Hack")
        sld("S_FlySpeed","Fly Speed",1,5)
        sec("=== NO CLIP ===")
        tog("NoClip","No Clip")
        sec("=== INFINITE JUMP ===")
        tog("InfJump","Inf Jump")
    else
        sec("=== INFO ===")
        local r=Row(28); Lbl(r,"K = Toggle Menu | END = Unload",4,600); y=y+30
        local r2=Row(28); Lbl(r2,"loadstring(game:HttpGet(",4,600); y=y+30
        local r3=Row(28); Lbl(r3,"  https://raw.githubusercontent.com",4,600); y=y+30
        local r4=Row(28); Lbl(r4,"  /Alexxboss01/bladeball/main/bladeball.lua",4,600); y=y+30
        local r5=Row(28); Lbl(r5,"))()",4,600); y=y+30
        local r6=Row(28); Lbl(r6,"Swords auto-detected: "..#swordList,4,600).TextColor3=Color3.fromRGB(166,227,161); y=y+30
    end
    content.CanvasSize=UDim2.new(0,0,0,y)
end
Build()

--// TOGGLE
local open=true
UserInputService.InputBegan:Connect(function(inp,gpe)
    if gpe then return end
    if inp.KeyCode==Enum.KeyCode.K then open=not open; main.Visible=open end
    if inp.KeyCode==Enum.KeyCode.End then gui:Destroy() end
end)
closeBtn.MouseButton1Click:Connect(function() open=false; main.Visible=false end)

--// HELPERS
local function Char() return LP.Character end
local function Root() local c=Char() return c and c:FindFirstChild("HumanoidRootPart") end
local function Hum() local c=Char() return c and c:FindFirstChildOfClass("Humanoid") end

local cachedBall,ballTime=nil,0
local function Ball()
    if tick()-ballTime<0.5 then return cachedBall end
    ballTime=tick()
    cachedBall=nil
    for _,o in pairs(Workspace:GetDescendants()) do
        if o:IsA("BasePart") and (o.Name:lower():find("ball") or o.Name:lower():find("projectile")) then
            cachedBall=o; return o
        end
    end
    return nil
end

--// FEATURES
local lastSpam=0
local function DoSpam()
    if not active.AutoSpam then return end
    local now=tick()
    if now-lastSpam < 1/math.max(1,C.S_SpamRate) then return end
    lastSpam=now
    KP(C.K_AutoSpam); task.wait(0.01); KR(C.K_AutoSpam)
end

local function DoParry()
    if not active.AutoParry then return end
    local b,r=Ball(),Root()
    if not b or not r then return end
    if (b.Position-r.Position).Magnitude < C.S_ParryDist then
        if C.AutoCurve and C.C_Curve>1 then
            local offs={[2]=Vector3.new(0,0,-2),[3]=Vector3.new(-2,0,0),[4]=Vector3.new(2,0,0),[5]=Vector3.new(0,2,0),[6]=Vector3.new(math.random(-2,2),0,math.random(-2,2))}
            local o=offs[C.C_Curve]
            if o then r.CFrame=r.CFrame*CFrame.new(o) end
        end
        KP(C.K_AutoParry); task.wait(0.03); KR(C.K_AutoParry)
    end
end

local godOn=false
local function DoGod()
    if active.GodMode then
        if not godOn then godOn=true; local h=Hum(); if h then h.MaxHealth=math.huge; h.Health=math.huge end end
    else
        if godOn then godOn=false; local h=Hum(); if h then h.MaxHealth=100; h.Health=100 end end
    end
end

local function DoSpeed()
    local h=Hum()
    if h then h.WalkSpeed=active.SpeedHack and 16*C.S_SpeedMult or 16 end
end

local flyBV=nil
local function DoFly()
    if not active.FlyHack then if flyBV then flyBV:Destroy(); flyBV=nil end; return end
    local r=Root()
    if not r then return end
    if not flyBV then flyBV=Instance.new("BodyVelocity"); flyBV.MaxForce=Vector3.new(1,1,1)*9e9; flyBV.Velocity=Vector3.new(0,0,0); flyBV.Parent=r end
    local sp=C.S_FlySpeed*50
    local cam=Workspace.CurrentCamera
    local d=Vector3.new(0,0,0)
    if UserInputService:IsKeyDown(Enum.KeyCode.W) then d=d+cam.CFrame.LookVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.S) then d=d-cam.CFrame.LookVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.A) then d=d-cam.CFrame.RightVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.D) then d=d+cam.CFrame.RightVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.Space) then d=d+Vector3.new(0,1,0) end
    if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then d=d-Vector3.new(0,1,0) end
    flyBV.Velocity=d*sp
end

local noclipConn=nil
local function DoNoclip()
    if not active.NoClip then if noclipConn then noclipConn:Disconnect(); noclipConn=nil end; return end
    if not noclipConn then
        noclipConn=RunService.Stepped:Connect(function()
            local c=Char()
            if c then for _,p in pairs(c:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide=false end end end
        end)
    end
end

local function DoJump()
    if active.InfJump and UserInputService:IsKeyDown(Enum.KeyCode.Space) then
        local h=Hum()
        if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end

local lastAFK=0
local function DoAFK()
    if active.AntiAFK and tick()-lastAFK>120 then
        KP(Enum.KeyCode.Space); task.wait(0.05); KR(Enum.KeyCode.Space)
        lastAFK=tick()
    end
end

local function DoTP()
    if active.Teleport then
        local b,r=Ball(),Root()
        if b and r then r.CFrame=CFrame.new(b.Position+Vector3.new(3,0,3)) end
    end
end

local lastEmote=0
local function DoEmote()
    if not active.EmoteSpam or tick()-lastEmote<1.5 then return end
    lastEmote=tick()
    local h=Hum()
    if h then
        local an=h:FindFirstChildOfClass("Animator")
        if an and emoteIds[C.C_Emote] then
            local a=Instance.new("Animation")
            a.AnimationId=emoteIds[C.C_Emote]
            pcall(function() an:LoadAnimation(a):Play() end)
        end
    end
end

local function DoSword()
    if not active.SwordChanger then return end
    local c=Char()
    if c then
        local t=c:FindFirstChildOfClass("Tool")
        if t then
            local cols={Color3.new(1,1,1),Color3.fromRGB(0,255,255),Color3.fromRGB(255,100,0),Color3.fromRGB(0,150,255),Color3.fromRGB(150,0,255)}
            local col=cols[C.C_Sword] or cols[1]
            for _,p in pairs(t:GetDescendants()) do
                if p:IsA("BasePart") then p.Color=col; p.Material=Enum.Material.Neon end
            end
        end
    end
end

local espMap={}
local function DoESP()
    if not active.ESP then for _,o in pairs(espMap) do o:Destroy() end; espMap={}; return end
    local mr=Root()
    if not mr then return end
    for _,pl in pairs(Players:GetPlayers()) do
        if pl~=LP and pl.Character and not espMap[pl] then
            local r=pl.Character:FindFirstChild("HumanoidRootPart")
            if r and (r.Position-mr.Position).Magnitude<C.S_ESPDist then
                local bb=Instance.new("BillboardGui")
                bb.Size=UDim2.new(0,120,0,24)
                bb.StudsOffset=Vector3.new(0,3,0)
                bb.AlwaysOnTop=true
                bb.Parent=r
                local l=Instance.new("TextLabel")
                l.Size=UDim2.new(1,0,1,0)
                l.BackgroundTransparency=1
                l.Text=pl.Name
                l.TextColor3=Color3.fromRGB(166,227,161)
                l.Font=Enum.Font.GothamBold
                l.TextSize=14
                l.Parent=bb
                espMap[pl]=bb
            end
        end
    end
    for pl,o in pairs(espMap) do
        if not pl.Character or not pl.Character:FindFirstChild("HumanoidRootPart") then o:Destroy(); espMap[pl]=nil end
    end
end

local function DoBright()
    local cam=Workspace.CurrentCamera
    if cam then cam.Brightness=active.Fullbright and 2 or 1; if active.Fullbright then cam.FogEnd=1e6 end end
end

--// MAIN LOOP
RunService.Heartbeat:Connect(function()
    EvalBinds()
    DoParry(); DoSpam(); DoGod(); DoSpeed(); DoFly()
    DoNoclip(); DoJump(); DoAFK(); DoTP()
    DoEmote(); DoSword(); DoESP(); DoBright()
    fpsLbl.Text="FPS: "..math.floor(1/RunService.Heartbeat:Wait())
end)

--// RESCAN SWORDS PERIODICALLY
task.spawn(function()
    while true do task.wait(5); ScanSwords() end
end)

print("[+] Blade Ball Mod Menu v4.0 PREMIUM loaded! Press K to toggle.")