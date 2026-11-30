--[[
    BLADE BALL MOD MENU v4.0 PREMIUM — Rayfield UI
    loadstring(game:HttpGet("https://raw.githubusercontent.com/Alexxboss01/bladeball/main/bladeball.lua"))()
]]

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local RS = game:GetService("ReplicatedStorage")
local LP = Players.LocalPlayer

--// INPUT
local VIM
pcall(function() VIM = game:GetService("VirtualInputManager") end)
local function KP(k) if VIM then VIM:SendKeyEvent(true,k,false,game) end; if keypress then keypress(k) end end
local function KR(k) if VIM then VIM:SendKeyEvent(false,k,false,game) end; if keyrelease then keyrelease(k) end end

--// AUTO-DETECT SWORDS
local swordList = {"Default"}
local function ScanSwords()
    swordList = {"Default"}
    if LP.Backpack then
        for _, t in pairs(LP.Backpack:GetChildren()) do
            if t:IsA("Tool") then table.insert(swordList, t.Name) end
        end
    end
    local char = LP.Character
    if char then
        for _, t in pairs(char:GetChildren()) do
            if t:IsA("Tool") then table.insert(swordList, t.Name) end
        end
    end
    for _, obj in pairs(RS:GetDescendants()) do
        if obj:IsA("Tool") then
            local n = obj.Name:lower()
            if n:find("sword") or n:find("blade") or n:find("katana") then
                table.insert(swordList, obj.Name)
            end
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
    local catalog = {507770239,507771019,507771776,507772946,507773469,507774268,507774789,507775664,507776043}
    local names = {"Dance","Dance2","Dance3","Laugh","Cheer","Wave","Point","Sit","Lay"}
    for i, id in ipairs(catalog) do
        table.insert(emoteList, names[i] or ("Emote"..i))
        table.insert(emoteIds, "rbxassetid://"..id)
    end
end
ScanEmotes()

--// STATE
local S = {
    AutoParry=false, AutoDodge=false, AutoBlock=false, AutoAbility=false,
    AutoSpam=false, GodMode=false, SpeedHack=false, FlyHack=false,
    NoClip=false, InfJump=false, EmoteSpam=false, SwordChanger=false,
    AntiAFK=false, Teleport=false, ESP=false, Fullbright=false,
    AutoCurve=true, SilentParry=false,
    ParryDist=10, SpamRate=8, SpeedMult=2, FlySpeed=2, ESPDist=500,
    EmoteIdx=1, SwordIdx=1, CurveIdx=1,
    K_Parry=Enum.KeyCode.F, K_Spam=Enum.KeyCode.T, K_God=Enum.KeyCode.H,
    K_Speed=Enum.KeyCode.V, K_Fly=Enum.KeyCode.F2, K_NoClip=Enum.KeyCode.N,
    K_Jump=Enum.KeyCode.J, K_Emote=Enum.KeyCode.X, K_Sword=Enum.KeyCode.C,
    K_Teleport=Enum.KeyCode.Y, K_ESP=Enum.KeyCode.Z, K_Bright=Enum.KeyCode.G,
    K_Dodge=Enum.KeyCode.Q, K_Block=Enum.KeyCode.E, K_Ability=Enum.KeyCode.R,
    Mode_Parry="Hold", Mode_Spam="Hold", Mode_God="Hold", Mode_Speed="Hold",
    Mode_Fly="Hold", Mode_NoClip="Hold", Mode_Jump="Hold", Mode_Emote="Hold",
    Mode_Sword="Hold", Mode_Teleport="Hold", Mode_ESP="Hold", Mode_Bright="Hold",
    Mode_Dodge="Hold", Mode_Block="Hold", Mode_Ability="Hold",
}

--// KEYBIND EVAL
local active = {}
local prev = {}
local function EvalBinds()
    local function check(feat, mode, key)
        if mode=="Always" then active[feat]=S[feat]
        elseif mode=="Hold" then active[feat]=key and key~=Enum.KeyCode.None and UserInputService:IsKeyDown(key) or false
        elseif mode=="Toggle" then
            local cur=key and key~=Enum.KeyCode.None and UserInputService:IsKeyDown(key) or false
            if cur and not prev[feat] then S[feat]=not S[feat] end
            prev[feat]=cur
            active[feat]=S[feat]
        end
    end
    check("AutoParry",S.Mode_Parry,S.K_Parry)
    check("AutoSpam",S.Mode_Spam,S.K_Spam)
    check("GodMode",S.Mode_God,S.K_God)
    check("SpeedHack",S.Mode_Speed,S.K_Speed)
    check("FlyHack",S.Mode_Fly,S.K_Fly)
    check("NoClip",S.Mode_NoClip,S.K_NoClip)
    check("InfJump",S.Mode_Jump,S.K_Jump)
    check("EmoteSpam",S.Mode_Emote,S.K_Emote)
    check("SwordChanger",S.Mode_Sword,S.K_Sword)
    check("Teleport",S.Mode_Teleport,S.K_Teleport)
    check("ESP",S.Mode_ESP,S.K_ESP)
    check("Fullbright",S.Mode_Bright,S.K_Bright)
    check("AutoDodge",S.Mode_Dodge,S.K_Dodge)
    check("AutoBlock",S.Mode_Block,S.K_Block)
    check("AutoAbility",S.Mode_Ability,S.K_Ability)
    active.AutoCurve=S.AutoCurve
    active.SilentParry=S.SilentParry
end

--// WINDOW
local Window = Rayfield:CreateWindow({
    Name = "Blade Ball Mod Menu v4.0 PREMIUM",
    LoadingTitle = "Blade Ball Premium",
    LoadingSubtitle = "by Alexxboss01",
    ConfigurationSaving = { Enabled = true, FolderName = "BBPremium", FileName = "Config" },
    KeySystem = false,
})

--// TABS
local CombatTab = Window:CreateTab("Combat", 4483362458)
local VisualTab = Window:CreateTab("Visuals", 4483362458)
local ExploitTab = Window:CreateTab("Exploit", 4483362458)
local MoveTab = Window:CreateTab("Movement", 4483362458)
local ScriptTab = Window:CreateTab("Scripts", 4483362458)

--// COMBAT
CombatTab:CreateSection("Auto-Parry")
CombatTab:CreateToggle({ Name="Auto Parry", CurrentValue=false, Callback=function(v) S.AutoParry=v end })
CombatTab:CreateSlider({ Name="Parry Distance", Range={1,30}, Increment=1, CurrentValue=10, Callback=function(v) S.ParryDist=v end })
CombatTab:CreateToggle({ Name="Auto Curve", CurrentValue=true, Callback=function(v) S.AutoCurve=v end })
CombatTab:CreateDropdown({ Name="Curve Mode", Options={"Front","Backwards","Left","Right","Up","Random"}, CurrentOption={"Front"}, Callback=function(o) S.CurveIdx=table.find({"Front","Backwards","Left","Right","Up","Random"},o[1]) or 1 end })
CombatTab:CreateToggle({ Name="Silent Parry", CurrentValue=false, Callback=function(v) S.SilentParry=v end })
CombatTab:CreateKeybind({ Name="Parry Bind", CurrentKeybind="F", HoldToInteract=false, Callback=function(k) S.K_Parry=k end })

CombatTab:CreateSection("Auto-Dodge")
CombatTab:CreateToggle({ Name="Auto Dodge", CurrentValue=false, Callback=function(v) S.AutoDodge=v end })
CombatTab:CreateKeybind({ Name="Dodge Bind", CurrentKeybind="Q", HoldToInteract=false, Callback=function(k) S.K_Dodge=k end })

CombatTab:CreateSection("Auto-Block")
CombatTab:CreateToggle({ Name="Auto Block", CurrentValue=false, Callback=function(v) S.AutoBlock=v end })
CombatTab:CreateKeybind({ Name="Block Bind", CurrentKeybind="E", HoldToInteract=false, Callback=function(k) S.K_Block=k end })

CombatTab:CreateSection("Auto-Ability")
CombatTab:CreateToggle({ Name="Auto Ability", CurrentValue=false, Callback=function(v) S.AutoAbility=v end })
CombatTab:CreateKeybind({ Name="Ability Bind", CurrentKeybind="R", HoldToInteract=false, Callback=function(k) S.K_Ability=k end })

CombatTab:CreateSection("Auto-Spam")
CombatTab:CreateToggle({ Name="Auto Spam", CurrentValue=false, Callback=function(v) S.AutoSpam=v end })
CombatTab:CreateSlider({ Name="Spam Rate", Range={1,20}, Increment=1, CurrentValue=8, Callback=function(v) S.SpamRate=v end })
CombatTab:CreateKeybind({ Name="Spam Bind", CurrentKeybind="T", HoldToInteract=false, Callback=function(k) S.K_Spam=k end })

--// VISUALS
VisualTab:CreateSection("Player ESP")
VisualTab:CreateToggle({ Name="ESP", CurrentValue=false, Callback=function(v) S.ESP=v end })
VisualTab:CreateSlider({ Name="ESP Distance", Range={50,2000}, Increment=50, CurrentValue=500, Callback=function(v) S.ESPDist=v end })
VisualTab:CreateKeybind({ Name="ESP Bind", CurrentKeybind="Z", HoldToInteract=false, Callback=function(k) S.K_ESP=k end })

VisualTab:CreateSection("Fullbright")
VisualTab:CreateToggle({ Name="Fullbright", CurrentValue=false, Callback=function(v) S.Fullbright=v end })
VisualTab:CreateKeybind({ Name="Fullbright Bind", CurrentKeybind="G", HoldToInteract=false, Callback=function(k) S.K_Bright=k end })

--// EXPLOIT
ExploitTab:CreateSection("God Mode")
ExploitTab:CreateToggle({ Name="God Mode", CurrentValue=false, Callback=function(v) S.GodMode=v end })
ExploitTab:CreateKeybind({ Name="God Bind", CurrentKeybind="H", HoldToInteract=false, Callback=function(k) S.K_God=k end })

ExploitTab:CreateSection("Emote Spam")
ExploitTab:CreateToggle({ Name="Emote Spam", CurrentValue=false, Callback=function(v) S.EmoteSpam=v end })
ExploitTab:CreateDropdown({ Name="Emote", Options=emoteList, CurrentOption={"Default"}, Callback=function(o) S.EmoteIdx=table.find(emoteList,o[1]) or 1 end })
ExploitTab:CreateKeybind({ Name="Emote Bind", CurrentKeybind="X", HoldToInteract=false, Callback=function(k) S.K_Emote=k end })

ExploitTab:CreateSection("Sword Changer")
ExploitTab:CreateToggle({ Name="Sword Changer", CurrentValue=false, Callback=function(v) S.SwordChanger=v end })
ExploitTab:CreateDropdown({ Name="Sword", Options=swordList, CurrentOption={"Default"}, Callback=function(o) S.SwordIdx=table.find(swordList,o[1]) or 1 end })
ExploitTab:CreateKeybind({ Name="Sword Bind", CurrentKeybind="C", HoldToInteract=false, Callback=function(k) S.K_Sword=k end })

ExploitTab:CreateSection("Utility")
ExploitTab:CreateToggle({ Name="Anti-AFK", CurrentValue=false, Callback=function(v) S.AntiAFK=v end })
ExploitTab:CreateToggle({ Name="Teleport to Ball", CurrentValue=false, Callback=function(v) S.Teleport=v end })
ExploitTab:CreateKeybind({ Name="TP Bind", CurrentKeybind="Y", HoldToInteract=false, Callback=function(k) S.K_Teleport=k end })

--// MOVEMENT
MoveTab:CreateSection("Speed Hack")
MoveTab:CreateToggle({ Name="Speed Hack", CurrentValue=false, Callback=function(v) S.SpeedHack=v end })
MoveTab:CreateSlider({ Name="Speed Mult", Range={1,5}, Increment=1, CurrentValue=2, Callback=function(v) S.SpeedMult=v end })
MoveTab:CreateKeybind({ Name="Speed Bind", CurrentKeybind="V", HoldToInteract=false, Callback=function(k) S.K_Speed=k end })

MoveTab:CreateSection("Fly Hack")
MoveTab:CreateToggle({ Name="Fly Hack", CurrentValue=false, Callback=function(v) S.FlyHack=v end })
MoveTab:CreateSlider({ Name="Fly Speed", Range={1,5}, Increment=1, CurrentValue=2, Callback=function(v) S.FlySpeed=v end })
MoveTab:CreateKeybind({ Name="Fly Bind", CurrentKeybind="F2", HoldToInteract=false, Callback=function(k) S.K_Fly=k end })

MoveTab:CreateSection("No Clip")
MoveTab:CreateToggle({ Name="No Clip", CurrentValue=false, Callback=function(v) S.NoClip=v end })
MoveTab:CreateKeybind({ Name="NoClip Bind", CurrentKeybind="N", HoldToInteract=false, Callback=function(k) S.K_NoClip=k end })

MoveTab:CreateSection("Infinite Jump")
MoveTab:CreateToggle({ Name="Inf Jump", CurrentValue=false, Callback=function(v) S.InfJump=v end })
MoveTab:CreateKeybind({ Name="Jump Bind", CurrentKeybind="J", HoldToInteract=false, Callback=function(k) S.K_Jump=k end })

--// SCRIPTS
ScriptTab:CreateSection("Info")
ScriptTab:CreateParagraph({ Title="Loadstring", Content="loadstring(game:HttpGet(\"https://raw.githubusercontent.com/Alexxboss01/bladeball/main/bladeball.lua\"))()" })
ScriptTab:CreateParagraph({ Title="Swords Detected", Content="Auto-scans Backpack + ReplicatedStorage every 5s" })
ScriptTab:CreateButton({ Name="Rescan Swords", Callback=function() ScanSwords(); Rayfield:Notify({ Title="Swords", Content="Rescanned: "..#swordList.." swords found", Duration=3 }) end })
ScriptTab:CreateButton({ Name="Unload", Callback=function() Rayfield:Destroy() end })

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
    if now-lastSpam < 1/math.max(1,S.SpamRate) then return end
    lastSpam=now
    KP(S.K_Spam); task.wait(0.01); KR(S.K_Spam)
end

local function DoParry()
    if not active.AutoParry then return end
    local b,r=Ball(),Root()
    if not b or not r then return end
    if (b.Position-r.Position).Magnitude < S.ParryDist then
        if S.AutoCurve and S.CurveIdx>1 then
            local offs={[2]=Vector3.new(0,0,-2),[3]=Vector3.new(-2,0,0),[4]=Vector3.new(2,0,0),[5]=Vector3.new(0,2,0),[6]=Vector3.new(math.random(-2,2),0,math.random(-2,2))}
            local o=offs[S.CurveIdx]
            if o then r.CFrame=r.CFrame*CFrame.new(o) end
        end
        KP(S.K_Parry); task.wait(0.03); KR(S.K_Parry)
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
    if h then h.WalkSpeed=active.SpeedHack and 16*S.SpeedMult or 16 end
end

local flyBV=nil
local function DoFly()
    if not active.FlyHack then if flyBV then flyBV:Destroy(); flyBV=nil end; return end
    local r=Root()
    if not r then return end
    if not flyBV then flyBV=Instance.new("BodyVelocity"); flyBV.MaxForce=Vector3.new(1,1,1)*9e9; flyBV.Velocity=Vector3.new(0,0,0); flyBV.Parent=r end
    local sp=S.FlySpeed*50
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
        if an and emoteIds[S.EmoteIdx] then
            local a=Instance.new("Animation")
            a.AnimationId=emoteIds[S.EmoteIdx]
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
            local col=cols[S.SwordIdx] or cols[1]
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
            if r and (r.Position-mr.Position).Magnitude<S.ESPDist then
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
end)

--// RESCAN
task.spawn(function()
    while true do task.wait(5); ScanSwords() end
end)

Rayfield:Notify({ Title="Blade Ball Premium", Content="Loaded! Press K to toggle menu.", Duration=5 })