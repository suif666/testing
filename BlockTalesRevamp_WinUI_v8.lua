--[[
══════════════════════════════════════════════════════════════
  Block Tales Revamp — WinUI v7（照抄原脚本实证触发逻辑）
  基于用户控制台日志（插桩版原脚本运行输出）逐条对齐：
  ★ 按键 = VIM:SendKeyEvent(isDown, Space, false, game)
    —— 日志实证 BTKEY_R=userdata|VirtualInputManager
  ★ AutoSword MeterDiv = PlayerGui.HUD.Battle.DOITNOW.Meter.Div
    —— 原脚本日志 [AutoSword] MeterDiv turned RED 触发的路径
    （Fishing.DOITNOW 是 AutoFish 的，别混）
  ★ Auto Guard = 监听 workspace.Terrain.DescendantAdded
    —— 新附件 → 延迟 → 按空格（原脚本日志 Connected Terrain.DescendantAdded）
  ★ Auto Launcher = 监听 Workspace.BattleDump.DescendantAdded
    —— 新招式零件 → 按空格（原脚本日志 BattleDump folder found）
══════════════════════════════════════════════════════════════
]]

local g = (getgenv and getgenv()) or _G
local WindUI = g and g.WindUI
if not WindUI then
    local urls = {
        "https://raw.githubusercontent.com/suif666/testing/main/WindUI-Boreal.lua",
        "https://gcore.jsdelivr.net/gh/suif666/suif@2f7140bc37b525d1cdd154db7cb0b05c0379de01/WindUI-Boreal.lua",
    }
    for _, u in ipairs(urls) do
        local ok, src = pcall(function() return game:HttpGet(u) end)
        if ok and type(src) == "string" and #src > 0 then
            local fn, cerr = loadstring(src)
            if fn then
                local ran, mod = pcall(fn)
                if ran and type(mod) == "table" then WindUI = mod break end
            end
        end
    end
end
if not WindUI then
    error("无法加载 WindUI 库，请先运行 Suture Hub 或手动加载")
end
g.WindUI = WindUI

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")
local Character = Player.Character or Player.CharacterAdded:Wait()
local HRP = Character:WaitForChild("HumanoidRootPart")
local Humanoid = Character:WaitForChild("Humanoid")

local function RefreshCharacter()
    Character = Player.Character or Player.CharacterAdded:Wait()
    HRP = Character:WaitForChild("HumanoidRootPart")
    Humanoid = Character:WaitForChild("Humanoid")
end
Player.CharacterAdded:Connect(function()
    task.wait(0.5)
    RefreshCharacter()
end)

local function Notify(title, content, duration)
    pcall(function()
        WindUI:Notify({ Title = tostring(title), Content = tostring(content), Duration = duration or 8 })
    end)
    print("[" .. tostring(title) .. "] " .. tostring(content))
end

-- ═══════════════════════════════════════════
--  自检结果收集器 + 刷新（销毁重建 Code 框，不依赖 Set）
-- ═══════════════════════════════════════════
local diagLines = {}
local function Diag(title, content)
    local line = "[" .. tostring(title) .. "] " .. tostring(content)
    table.insert(diagLines, line)
    print(line)
end

local function FlushDiag()
    -- 销毁旧 Code 框，重建新框（内容直接写入，点击可复制）
    pcall(function()
        local combat = _G.__BTCombat
        if not combat then return end
        if _G.__BTDiagCode then
            pcall(function() _G.__BTDiagCode:Destroy() end)
            _G.__BTDiagCode = nil
        end
        _G.__BTDiagCode = combat:Code({
            Title = "诊断输出（点击复制）",
            Code = table.concat(diagLines, "\n") .. "\n\n（点击本框复制全部内容）",
            Locked = false,
        })
    end)
end

-- ═══════════════════════════════════════════
--  ★ 运行自检（按键测试 + 探测）—— 按钮/加载均可调用
-- ═══════════════════════════════════════════
local function RunSelfTest()
    diagLines = {}
    Diag("自检", "===== 开始自检 " .. os.date("%H:%M:%S") .. " =====")

    -- ── 按键测试 ──
    local VIM = game:GetService("VirtualInputManager")

    local function TestKey(label, fn)
        local ok, err = pcall(fn)
        Diag("按键", ("%s: %s %s"):format(label, ok and "OK" or "失败", ok and "" or tostring(err)))
        Notify("按键自检", ("%s: %s"):format(label, ok and "OK" or "失败"), 3)
        task.wait(0.6)
    end

    TestKey("A 修正序 isDown,Space（脚本使用）", function()
        VIM:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
        task.wait(0.08)
        VIM:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
    end)

    TestKey("B 标准序 Space,isDown（预期失败）", function()
        VIM:SendKeyEvent(Enum.KeyCode.Space, true, false, game)
        task.wait(0.08)
        VIM:SendKeyEvent(Enum.KeyCode.Space, false, false, game)
    end)

    TestKey("C getgenv VIM", function()
        local vim2 = g.VirtualInputManager or g.VIM
        if not vim2 then error("getgenv 无 VIM") end
        vim2:SendKeyEvent(Enum.KeyCode.Space, true, false, game)
        task.wait(0.08)
        vim2:SendKeyEvent(Enum.KeyCode.Space, false, false, game)
    end)

    TestKey("D VirtualUser点击", function()
        local vu = game:GetService("VirtualUser")
        vu:Button1Down(Vector2.new(0, 0))
        task.wait(0.08)
        vu:Button1Up(Vector2.new(0, 0))
    end)

    TestKey("E mouse1click", function()
        if not g.mouse1click then error("无 mouse1click") end
        g.mouse1click()
    end)

    TestKey("F 原脚本5参", function()
        VIM:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
        task.wait(0.08)
        VIM:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
    end)

    Diag("按键", "测试完成。注意游戏里空格/点击是否有反应")

    -- ── 探测 ──
    local hud = PlayerGui:FindFirstChild("HUD")
    local function ListChildren(obj, depth)
        local names = {}
        if obj then
            for _, ch in ipairs(obj:GetChildren()) do
                names[#names+1] = ch.Name
            end
        end
        return table.concat(names, ", ")
    end
    Diag("探测", "HUD 子对象: " .. ListChildren(hud))
    local battle = hud and hud:FindFirstChild("Battle")
    local fishing = hud and hud:FindFirstChild("Fishing")
    Diag("探测", "HUD.Battle 子对象: " .. ListChildren(battle))
    Diag("探测", "HUD.Fishing 子对象: " .. ListChildren(fishing))

    -- DOITNOW/DOITNOW3/Meter/Div 存在性
    local function ProbeDtn(root, label)
        if not root then Diag("探测", label .. ": 不存在"); return end
        local dtn = root:FindFirstChild("DOITNOW3") or root:FindFirstChild("DOITNOW")
        if not dtn then Diag("探测", label .. ": 无 DOITNOW/DOITNOW3（子对象见上）"); return end
        local meter = dtn:FindFirstChild("Meter")
        local div = meter and meter:FindFirstChild("Div")
        Diag("探测", ("%s: DOITNOW=%s Meter=%s Div=%s"):format(label, dtn.Name, tostring(meter and meter.Name), tostring(div and div.Name)))
        if div then
            local c1, c2, c3 = nil, nil, nil
            pcall(function() c1 = div.ImageColor3 end)
            pcall(function() c2 = div.BackgroundColor3 end)
            pcall(function() c3 = div:GetAttribute("Color") end)
            Diag("探测", ("%s.Div: ImageColor3=%s Bg=%s AttrColor=%s"):format(label, tostring(c1), tostring(c2), tostring(c3)))
        end
    end
    ProbeDtn(battle, "HUD.Battle")
    ProbeDtn(fishing, "HUD.Fishing")

    local env = workspace:FindFirstChild("Enemies")
    if env then
        local found = 0
        for _, e in ipairs(env:GetChildren()) do
            for _, d in ipairs(e:GetDescendants()) do
                if d.Name == "exclamation" then found = found + 1 end
            end
        end
        Diag("探测", ("敌人 exclamation 数量: %d"):format(found))
    else
        Diag("探测", "workspace 无 Enemies 文件夹（或尚未生成）")
    end
    local topNames = {}
    for _, ch in ipairs(workspace:GetChildren()) do
        if ch:IsA("Model") or ch:IsA("Folder") then topNames[#topNames+1] = ch.Name end
    end
    Diag("探测", "workspace 模型/文件夹: " .. table.concat(topNames, ", "))

    Diag("自检", "===== 自检完成 =====")
    FlushDiag()
    Notify("自检", "完成！结果已写入上方 Code 框，点击即可复制", 6)
end

-- ═══════════════════════════════════════════
--  以下 = v2 完整功能（按键统一用测试 A 标准签名）
-- ═══════════════════════════════════════════
local VirtualInputManager = game:GetService("VirtualInputManager")

local function FindItem(name)
    local found
    local function deep(obj)
        if found then return end
        for _, child in ipairs(obj:GetChildren()) do
            if child.Name == name then found = child return end
            if child:IsA("Folder") or child:IsA("Model") then deep(child) end
        end
    end
    deep(Character)
    if not found then deep(workspace) end
    return found
end

local function FindDescendants(name)
    local list = {}
    local function deep(obj)
        for _, child in ipairs(obj:GetDescendants()) do
            if child.Name == name then table.insert(list, child) end
        end
    end
    deep(Character)
    deep(workspace)
    return list
end

local function GetEnemies()
    local list = {}
    local env = workspace:FindFirstChild("Enemies")
    local arena = workspace:FindFirstChild("Arena")
    local function collect(obj)
        if not obj then return end
        for _, child in ipairs(obj:GetChildren()) do
            if child:IsA("Model") and child:FindFirstChild("Humanoid")
                and not child:FindFirstChildOfClass("Humanoid"):IsDead() then
                table.insert(list, child)
            end
        end
    end
    collect(env)
    collect(arena)
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= Player and p.Character and p.Character:FindFirstChild("Humanoid") then
            table.insert(list, p.Character)
        end
    end
    return list
end

local function DistTo(enemy)
    local root = enemy and enemy:FindFirstChild("HumanoidRootPart")
    if root and HRP then return (HRP.Position - root.Position).Magnitude end
    return math.huge
end

-- 按键（★ 实证修正：原脚本调用顺序 SendKeyEvent(isDown, Space, false, game)
--   你的执行器签名 = (bool isDown, KeyCode key)，A 标准序实测报错、B 序 OK）
local function SendKey(isDown)
    pcall(function()
        VirtualInputManager:SendKeyEvent(isDown, Enum.KeyCode.Space, false, game)
    end)
end
local function SpacePress()
    SendKey(true)
    task.wait(0.05)
    SendKey(false)
end
local function SpaceDown() SendKey(true) end
local function SpaceUp() SendKey(false) end

local function EnemyRaisingWeapon(enemy)
    if not enemy then return false end
    for _, desc in ipairs(enemy:GetDescendants()) do
        if desc.Name == "exclamation" and desc.Parent and desc.Parent:IsA("BasePart") then
            return true
        end
    end
    return false
end

-- ★ Auto Sword 的 MeterDiv（实证挖掘）：
--   原脚本颜色判断 = e.DOITNOW.Meter.Div.ImageColor3 == Color3(红)
--   路径数组出现两种：{HUD,Battle,DOITNOW,Meter,Div} 与 {HUD,Battle,DOITNOW3}
--   → 自动探测：Battle.DOITNOW3 → Battle.DOITNOW → Fishing.DOITNOW（谁存在用谁）
local SwordMeterDiv
local function GetSwordMeterDiv()
    if SwordMeterDiv and SwordMeterDiv.Parent then return SwordMeterDiv end
    SwordMeterDiv = nil
    pcall(function()
        local hud = PlayerGui:FindFirstChild("HUD")
        if not hud then return end
        local battle = hud:FindFirstChild("Battle")
        if battle then
            local dtn = battle:FindFirstChild("DOITNOW3") or battle:FindFirstChild("DOITNOW")
            if dtn then
                local meter = dtn:FindFirstChild("Meter")
                if meter then SwordMeterDiv = meter:FindFirstChild("Div") end
            end
        end
        if not SwordMeterDiv then
            local fishing = hud:FindFirstChild("Fishing")
            if fishing then
                local dtn = fishing:FindFirstChild("DOITNOW") or fishing:FindFirstChild("DOITNOW3")
                if dtn then
                    local meter = dtn:FindFirstChild("Meter")
                    if meter then SwordMeterDiv = meter:FindFirstChild("Div") end
                end
            end
        end
    end)
    return SwordMeterDiv
end

local FishMeterDiv
local function GetFishMeterDiv()
    if FishMeterDiv and FishMeterDiv.Parent then return FishMeterDiv end
    pcall(function()
        FishMeterDiv = PlayerGui:WaitForChild("HUD", 5)
            :WaitForChild("Fishing", 5)
            :WaitForChild("DOITNOW", 5)
            :WaitForChild("Meter", 5)
            :WaitForChild("Div", 5)
    end)
    return FishMeterDiv
end

-- 通用：MeterDiv 是否变红（多字段判断—— ImageColor3 优先，其次 BackgroundColor3/Color/属性）
local function MeterDivIsRed(meter)
    if not meter then return false end
    local c
    local ok = pcall(function()
        if meter:IsA("GuiObject") then
            c = meter.ImageColor3
        else
            c = meter.Color
        end
    end)
    if not ok or c == nil then
        ok = pcall(function() c = meter.BackgroundColor3 end)
    end
    if not ok or c == nil then
        ok = pcall(function() c = meter:GetAttribute("Color") end)
    end
    if not ok or type(c) ~= "userdata" then return false end
    local r, g, b = 0, 0, 0
    pcall(function() r, g, b = c.R, c.G, c.B end)
    return r > 0.55 and g < 0.45 and b < 0.5
end

local function ItemReadyToFire(item)
    if not item then return false end
    if item:FindFirstChild("exclamation") then return true end
    for _, d in ipairs(item:GetDescendants()) do
        if d.Name == "exclamation" then return true end
    end
    return false
end

local function NearFishingSpot()
    local spots = FindDescendants("FishingSpot")
    if #spots == 0 then
        spots = {}
        for _, d in ipairs(workspace:GetDescendants()) do
            if d.Name:lower():find("fish") and d:IsA("BasePart") then table.insert(spots, d) end
        end
    end
    for _, spot in ipairs(spots) do
        local pos = spot:IsA("BasePart") and spot.Position or (spot.PrimaryPart and spot.PrimaryPart.Position)
        if pos and HRP and (HRP.Position - pos).Magnitude < 40 then return true end
    end
    return false
end

-- Godmode（ReplicatedStorage.Moves DMGTable 注入）
local function GetMoves()
    local m = ReplicatedStorage:FindFirstChild("Moves")
    if not m then m = Character:FindFirstChild("Moves") end
    return m
end

local function CountDMGTableElements(dmg)
    if type(dmg) ~= "string" then return nil end
    local t = dmg:match("^%s*%[(.-)%]%s*$")
    if not t then t = dmg:gsub("^%s*%[", ""):gsub("%]%s*$", "") end
    if t == nil or t == "" then return nil end
    local n = 0
    for _ in t:gmatch(",") do n = n + 1 end
    return n + 1
end

local function EnableGodmode()
    local moves = GetMoves()
    if not moves then Notify("Godmode", "Moves folder not found.") return end
    S._GodmodeMoves = {}
    local injected, skipped = 0, 0
    for _, move in ipairs(moves:GetChildren()) do
        if move:IsA("Folder") then
            local ok1, oldDMG = pcall(function() return move:GetAttribute("DMGTable") end)
            local ok2, oldDmg = pcall(function() return move:GetAttribute("Damage") end)
            local saved = {
                DMGTable = (ok1 and oldDMG ~= nil) and oldDMG or nil,
                Damage = (ok2 and oldDmg ~= nil) and oldDmg or nil,
            }
            local count = CountDMGTableElements(ok1 and oldDMG or nil)
            if not count then
                Notify("Godmode", ("Could not determine element count for DMGTable string on move '%s'"):format(move.Name))
                skipped = skipped + 1
            else
                local zeros = {}
                for i = 1, count do zeros[i] = 0 end
                local target = "[" .. table.concat(zeros, ",") .. "]"
                local setok, err = pcall(function()
                    move:SetAttribute("DMGTable", target)
                    move:SetAttribute("Damage", 0)
                end)
                if setok then
                    S._GodmodeMoves[move.Name] = saved
                    injected = injected + 1
                else
                    Notify("Godmode", ("Error: %s"):format(tostring(err)))
                end
            end
        end
    end
    Notify("Godmode", ("Finished processing moves for Godmode ON. (injected=%d, skipped=%d)"):format(injected, skipped))
end

local function DisableGodmode()
    local moves = GetMoves()
    if not moves then return end
    for _, move in ipairs(moves:GetChildren()) do
        if move:IsA("Folder") then
            local saved = S._GodmodeMoves[move.Name]
            if saved then
                pcall(function()
                    if saved.DMGTable ~= nil then move:SetAttribute("DMGTable", saved.DMGTable) end
                    if saved.Damage ~= nil then move:SetAttribute("Damage", saved.Damage) end
                end)
            end
        end
    end
    S._GodmodeMoves = {}
end

local S = {
    AutoGuard = false, AutoGuardDelay = 0.5,
    AutoSword = false, SwordReleaseDelay = 1.0, SwordFlyingOnly = false,
    AutoLauncher = false, AutoDynamite = false,
    AutoSuperball = false, SuperballDistance = 25,
    AutoLinebounce = false, LinebounceDelay = 1.0,
    AutoFish = false, FishNotify = true, FishDebug = false,
    ArenaTarget = nil, ArenaAttack = false,
    SpeedBoost = false, SpeedMult = 4,
    Godmode = false, Flying = false, ForceGround = false,
    TpBack = false, _TpBackPos = nil,
    _GuardCd = 0, _SwordCd = 0, _LauncherCd = 0, _DynCd = 0, _SuperCd = 0, _LineCd = 0, _FishCd = 0,
    _GodmodeMoves = {}, _FlyingSaved = {},
    _SwordHeld = false,
}

-- UI
local win = WindUI:CreateWindow({
    Title = "Block Tales Revamp", Icon = "swords", Author = "WinUI v3 诊断版",
    Folder = "BlockTalesRevamp", Size = UDim2.fromOffset(560, 440),
    MinSize = Vector2.new(520, 360), MaxSize = Vector2.new(800, 560),
    ToggleKey = Enum.KeyCode.RightShift, Transparent = true, Theme = "Dark",
    Resizable = true, SideBarWidth = 170, HideSearchBar = false,
})

local Combat = win:Tab({ Title = "战斗", Icon = "swords" })
local Misc = win:Tab({ Title = "杂项", Icon = "sparkles" })

-- ═══ 自检区（按钮触发；结果写入 Code 框，点击可复制）═══
Combat:Section({ Title = "自检（定位用）", Icon = "clipboard" })
Combat:Button({
    Title = "运行按键自检", Desc = "测试 6 种按键方式 + 探测 HUD/敌人标记，结果写入下方 Code 框",
    Callback = function()
        task.spawn(RunSelfTest)
    end,
})
_G.__BTCombat = Combat
_G.__BTDiagCode = Combat:Code({
    Title = "诊断输出（点击复制）",
    Code = "点击上方【运行按键自检】按钮开始测试\n约 10 秒后这里会显示完整结果，点击本框即可复制",
    Locked = false,
})

-- ★ Auto Guard（实证 + 过滤优化）：
--   原脚本监听 Terrain.DescendantAdded 新附件 → 延迟 → 按空格
--   ★ 过滤（用户反馈太频繁）：
--     · 附件在敌人模型内（父级链含 Humanoid）= 敌人武器 → 响应
--     · 附件带 exclamation / 名字含 exclamation = 攻击预警 → 响应
--     · 其他（地形/装饰附件）→ 忽略
--   ★ pending_action 防重复（原脚本机制）：同一附件只处理一次
local AutoGuard_Conn
local AutoGuard_ExclaConn
local AutoGuard_Pending = {}
local function AutoGuard_IsRelevant(desc)
    if not desc then return false end
    -- 名字含 exclamation 直接响应
    if desc.Name:lower():find("exclamation") then return true end
    -- 带 exclamation 子对象
    local ok, ex = pcall(function() return desc:FindFirstChild("exclamation") end)
    if ok and ex then return true end
    -- 父级链含 Humanoid（敌人模型内附件）
    local p = desc.Parent
    while p and p ~= workspace do
        if p:IsA("Model") and p:FindFirstChildOfClass("Humanoid") then
            return true
        end
        p = p.Parent
    end
    return false
end
local function AutoGuard_Press(what)
    if not S.AutoGuard then return end
    local name = tostring(what and what.Name or what)
    if AutoGuard_Pending[name] then return end
    AutoGuard_Pending[name] = true
    if os.clock() < S._GuardCd then return end
    S._GuardCd = os.clock() + S.AutoGuardDelay
    task.delay(S.AutoGuardDelay, function()
        AutoGuard_Pending[name] = nil
        if S.AutoGuard then
            SpacePress()
            Notify("Auto Guard", "Space pressed for " .. name)
        end
    end)
end
local function EnableAutoGuard()
    S.AutoGuard = true
    Notify("Auto Guard", "You must enable the card Training Wheels in order for auto guard to work!")
    Notify("Auto Guard", "Action ENABLED. Delay: " .. S.AutoGuardDelay .. " s.")
    if not AutoGuard_Conn then
        local terrain = workspace:FindFirstChild("Terrain")
        if terrain then
            AutoGuard_Conn = terrain.DescendantAdded:Connect(function(desc)
                if not S.AutoGuard then return end
                if desc:IsA("Attachment") and AutoGuard_IsRelevant(desc) then
                    AutoGuard_Press(desc)
                end
            end)
            Notify("Auto Guard", "Connected Terrain.DescendantAdded (filtered).")
        end
        AutoGuard_ExclaConn = workspace.DescendantAdded:Connect(function(desc)
            if not S.AutoGuard then return end
            if desc.Name:lower():find("exclamation") or (desc:IsA("Attachment") and desc:FindFirstChild("exclamation")) then
                AutoGuard_Press(desc)
            end
        end)
    end
end
local function DisableAutoGuard()
    S.AutoGuard = false
    if AutoGuard_Conn then AutoGuard_Conn:Disconnect() AutoGuard_Conn = nil end
    if AutoGuard_ExclaConn then AutoGuard_ExclaConn:Disconnect() AutoGuard_ExclaConn = nil end
    AutoGuard_Pending = {}
end

Combat:Section({ Title = "自动格挡", Icon = "shield" })
Combat:Toggle({
    Title = "Auto Guard (exclamation Method)", Desc = "检测敌人武器 exclamation 预警 → 空格格挡（需 Training Wheels 卡片）",
    Value = false,
    Callback = function(v) if v then EnableAutoGuard() else DisableAutoGuard() end end,
})
Combat:Slider({
    Title = "Auto Guard Delay (seconds)", Desc = "格挡触发后的冷却时间",
    Value = { Min = 0, Max = 2, Default = 0.5 }, Suffix = "s", Step = 0.01,
    Callback = function(v) S.AutoGuardDelay = v end,
})

Combat:Section({ Title = "自动剑术", Icon = "swords" })
Combat:Toggle({
    Title = "Auto Sword Helper", Desc = "MeterDiv 变红 → 按住空格 → 延迟释放（原版机制）",
    Value = false,
    Callback = function(v)
        S.AutoSword = v
        if not v and S._SwordHeld then SpaceUp() S._SwordHeld = false end
    end,
})
Combat:Slider({
    Title = "Sword Release Delay (seconds)", Desc = "MeterDiv 变红后按住空格多久再松开",
    Value = { Min = 0, Max = 2, Default = 1.0 }, Suffix = "s", Step = 0.01,
    Callback = function(v) S.SwordReleaseDelay = v end,
})
Combat:Toggle({
    Title = "Use Sword on Flying Enemies", Desc = "对飞行中的敌人也触发剑术",
    Value = false,
    Callback = function(v) S.SwordFlyingOnly = v end,
})

Combat:Section({ Title = "自动投掷", Icon = "target" })
-- ★ Auto Launcher（实证）：监听 Workspace.BattleDump.DescendantAdded
--   新招式零件出现 → 按空格发射（原脚本日志：BattleDump folder found. Setting up listeners.）
local Launcher_Conn
local function EnableAutoLauncher()
    S.AutoLauncher = true
    Notify("AutoLauncher", "Feature ENABLED. Initializing part monitoring...")
    if not Launcher_Conn then
        local bd = workspace:FindFirstChild("BattleDump")
        if bd then
            Notify("AutoLauncher", "BattleDump folder found: " .. bd:GetFullName() .. ". Setting up listeners.")
            Launcher_Conn = bd.DescendantAdded:Connect(function(desc)
                if not S.AutoLauncher then return end
                if desc:IsA("BasePart") then
                    task.delay(0.1, function()
                        if S.AutoLauncher then
                            SpacePress()
                            Notify("Auto Launcher", "Fired!")
                        end
                    end)
                end
            end)
        end
    end
end
local function DisableAutoLauncher()
    S.AutoLauncher = false
    if Launcher_Conn then Launcher_Conn:Disconnect() Launcher_Conn = nil end
    Notify("AutoLauncher", "Feature DISABLED. Any active sequence should stop.")
end
Combat:Toggle({
    Title = "Auto Launcher", Desc = "监听 BattleDump 新零件自动发射（原版机制）",
    Value = false, Callback = function(v) if v then EnableAutoLauncher() else DisableAutoLauncher() end end,
})
Combat:Toggle({
    Title = "Auto Dynamite/Slingshot", Desc = "手持 Dynamite / Slingshot 时自动使用",
    Value = false, Callback = function(v) S.AutoDynamite = v end,
})
Combat:Toggle({
    Title = "Auto Superball", Desc = "距离内自动松开蓄力释放 Superball",
    Value = false, Callback = function(v) S.AutoSuperball = v end,
})
Combat:Slider({
    Title = "Activation Distance (studs)", Desc = "多近才释放 Superball",
    Value = { Min = 5, Max = 60, Default = 25 }, Suffix = " studs",
    Callback = function(v) S.SuperballDistance = v end,
})
Combat:Toggle({
    Title = "Auto Linebounce (after Superball)", Desc = "Superball 后自动触发回弹序列",
    Value = false, Callback = function(v) S.AutoLinebounce = v end,
})
Combat:Slider({
    Title = "Linebounce Delay/Interval (s)", Desc = "回弹触发间隔",
    Value = { Min = 0.2, Max = 3, Default = 1.0 }, Suffix = "s", Step = 0.01,
    Callback = function(v) S.LinebounceDelay = v end,
})

Combat:Section({ Title = "自动钓鱼", Icon = "fish" })
Combat:Toggle({ Title = "Auto Fish", Desc = "靠近钓鱼点时自动收杆", Value = false, Callback = function(v) S.AutoFish = v end })
Combat:Toggle({ Title = "Toggle Notifications", Desc = "钓鱼事件通知", Value = true, Callback = function(v) S.FishNotify = v end })
Combat:Toggle({ Title = "Toggle Debug Messages (Dev Console)", Desc = "在开发者控制台打印调试信息", Value = false, Callback = function(v) S.FishDebug = v end })

Combat:Section({ Title = "竞技场敌人目标", Icon = "crosshair" })
local EnemyDropdown = Combat:Dropdown({
    Title = "Target Enemy", Desc = "选择要攻击的敌人",
    Values = { "自动选择最近" }, Value = "自动选择最近",
    SearchBarEnabled = true,
    Callback = function(v)
        if v == "自动选择最近" then S.ArenaTarget = nil
        else
            for _, e in ipairs(GetEnemies()) do
                if e.Name == v then S.ArenaTarget = e break end
            end
        end
    end,
})
Combat:Toggle({ Title = "Arena Auto Attack", Desc = "持续攻击选中的目标", Value = false, Callback = function(v) S.ArenaAttack = v end })

Misc:Section({ Title = "上帝模式", Icon = "heart" })
Misc:Toggle({
    Title = "Godmode", Desc = "ReplicatedStorage.Moves 遍历注入 DMGTable 全 0 + Damage=0",
    Value = false,
    Callback = function(v) if v then S.Godmode = true; EnableGodmode() else S.Godmode = false; DisableGodmode() end end,
})

Misc:Section({ Title = "飞行控制", Icon = "bird" })
Misc:Toggle({
    Title = "Flying Enemies", Desc = "让敌人进入飞行状态",
    Value = false,
    Callback = function(v)
        if v then
            S.Flying = true
            for _, e in ipairs(GetEnemies()) do
                S._FlyingSaved[e.Name] = S._FlyingSaved[e.Name] or pcall(function() return e:GetAttribute("Flying") end) and e:GetAttribute("Flying") or nil
                pcall(function() e:SetAttribute("Flying", true) end)
            end
            Notify("Flying Enemies", "Enabling flying for all enemies.")
        else
            S.Flying = false
            Notify("Flying Enemies", "Restoring original flying states.")
            for _, e in ipairs(GetEnemies()) do pcall(function() e:SetAttribute("Flying", S._FlyingSaved[e.Name]) end) end
        end
    end,
})
Misc:Toggle({
    Title = "Force Ground Enemies", Desc = "强制敌人落地（Flying=false）",
    Value = false,
    Callback = function(v)
        if v then
            S.ForceGround = true
            for _, e in ipairs(GetEnemies()) do pcall(function() e:SetAttribute("Flying", false) end) end
            Notify("Force Ground", "Enabling 'Force Ground Enemies'. Setting 'Flying' to false.")
        else
            S.ForceGround = false
            Notify("Force Ground", "Disabling 'Force Ground Enemies'. Restoring original 'Flying' state.")
            for _, e in ipairs(GetEnemies()) do pcall(function() e:SetAttribute("Flying", S._FlyingSaved[e.Name]) end) end
        end
    end,
})

Misc:Section({ Title = "传送器", Icon = "map-pin" })
local function ScanAndFill(dropdown, name, label)
    local items = FindDescendants(name)
    local names = { label .. "（无）" }
    local map = {}
    for _, it in ipairs(items) do
        local root = it:IsA("BasePart") and it or it:FindFirstChild("HumanoidRootPart") or it.PrimaryPart
        if root then
            local key = name .. " #" .. #names
            table.insert(names, key)
            map[key] = root
        end
    end
    dropdown:Set(names)
    return map
end

local BUXMap, CardMap, ItemMap = {}, {}, {}
local BUXDropdown = Misc:Dropdown({ Title = "Select BUX", Values = { "BUX（无）" }, Value = "BUX（无）", SearchBarEnabled = true, Callback = function() end })
Misc:Button({
    Title = "Teleport to Selected BUX", Desc = "传送到选中的 BUX 位置",
    Callback = function()
        local sel = BUXDropdown:Get()
        local target = BUXMap[sel]
        if target and HRP then
            if S.TpBack then S._TpBackPos = HRP.CFrame end
            HRP.CFrame = CFrame.new(target.Position + Vector3.new(0, 5, 0))
        end
    end,
})
local CardDropdown = Misc:Dropdown({ Title = "Select Card", Values = { "Card（无）" }, Value = "Card（无）", SearchBarEnabled = true, Callback = function() end })
Misc:Button({
    Title = "Teleport to Selected Card", Desc = "传送到选中的卡牌位置",
    Callback = function()
        local sel = CardDropdown:Get()
        local target = CardMap[sel]
        if target and HRP then
            if S.TpBack then S._TpBackPos = HRP.CFrame end
            HRP.CFrame = CFrame.new(target.Position + Vector3.new(0, 5, 0))
        end
    end,
})
local ItemDropdown = Misc:Dropdown({ Title = "Select Item", Values = { "Item（无）" }, Value = "Item（无）", SearchBarEnabled = true, Callback = function() end })
Misc:Button({
    Title = "Teleport to Selected Item", Desc = "传送到选中的物品位置",
    Callback = function()
        local sel = ItemDropdown:Get()
        local target = ItemMap[sel]
        if target and HRP then
            if S.TpBack then S._TpBackPos = HRP.CFrame end
            HRP.CFrame = CFrame.new(target.Position + Vector3.new(0, 5, 0))
        end
    end,
})

Misc:Section({ Title = "传送设置", Icon = "rotate-3d" })
Misc:Toggle({ Title = "TP Back", Desc = "传送后自动返回原位置", Value = false, Callback = function(v) S.TpBack = v end })
Misc:Button({
    Title = "Return to Last Position", Desc = "手动返回上次传送前的位置",
    Callback = function() if S._TpBackPos then HRP.CFrame = S._TpBackPos end end,
})

Misc:Section({ Title = "加速", Icon = "rocket" })
Misc:Toggle({
    Title = "Speed Boost", Desc = "TranslateBy 循环加速（WASD 方向）",
    Value = false,
    Callback = function(v)
        S.SpeedBoost = v
        if v then Notify("Speed Boost", "[SpeedBoost] Enabling loop with TranslateBy. Multiplier: " .. S.SpeedMult) end
    end,
})
Misc:Slider({ Title = "Speed Multiplier", Desc = "加速倍率（0 = 关闭）", Value = { Min = 0, Max = 20, Default = 4 }, Step = 0.1, Callback = function(v) S.SpeedMult = v end })

-- 主监控循环
RunService.Heartbeat:Connect(function()
    local now = os.clock()
    if not HRP or not HRP.Parent then RefreshCharacter() return end

    if S.SpeedBoost and S.SpeedMult > 0 then
        pcall(function() HRP:TranslateBy(CFrame.new(0, 0, -S.SpeedMult)) end)
    end

    if S.AutoGuard and now > S._GuardCd then
        -- 兜底轮询（事件监听为主，这里保险）
        for _, e in ipairs(GetEnemies()) do
            if DistTo(e) < 20 and EnemyRaisingWeapon(e) then
                SpacePress()
                S._GuardCd = now + S.AutoGuardDelay
                Notify("Auto Guard", "Space pressed for " .. (e.Name or "object"))
                break
            end
        end
    end

    if S.AutoSword then
        local red = MeterDivIsRed(GetSwordMeterDiv())
        if red and not S._SwordHeld then
            S._SwordHeld = true
            S._SwordCd = now + S.SwordReleaseDelay
            SpaceDown()
            Notify("AutoSword", "MeterDiv turned RED. Starting release delay timer.")
        elseif red and S._SwordHeld and now >= S._SwordCd then
            SpaceUp()
            S._SwordHeld = false
        elseif not red and S._SwordHeld then
            SpaceUp()
            S._SwordHeld = false
        end
    end

    if S.AutoLauncher and now > S._LauncherCd then
        -- ★ 实证：BattleDump 监听（事件触发为主）+ FindItem 轮询兜底
        local launcher = FindItem("Launcher")
        if launcher and ItemReadyToFire(launcher) then
            SpacePress()
            S._LauncherCd = now + 0.5
            Notify("Auto Launcher", "Fired!")
        end
    end

    if S.AutoDynamite and now > S._DynCd then
        if FindItem("Dynamite") or FindItem("Slingshot") then
            SpacePress()
            S._DynCd = now + 0.5
        end
    end

    if S.AutoSuperball and now > S._SuperCd then
        local ball = FindItem("Superball")
        if ball then
            local nearest = math.huge
            for _, e in ipairs(GetEnemies()) do
                local d = DistTo(e)
                if d < nearest then nearest = d end
            end
            if nearest <= S.SuperballDistance then
                SpaceUp()
                S._SuperCd = now + 1.0
                S._LineCd = now + S.LinebounceDelay
                Notify("Auto Superball", "Action: Releasing Spacebar.")
            end
        end
    end

    if S.AutoLinebounce and now > S._LineCd then
        S._LineCd = now + S.LinebounceDelay
        SpacePress()
        Notify("Auto Linebounce", "Linebounce triggered after Superball.")
    end

    if S.AutoFish and now > S._FishCd then
        if NearFishingSpot() then
            SpacePress()
            S._FishCd = now + 1.5
            if S.FishNotify then Notify("Auto Fish", "Enabled, make sure you are near the Fishing Spot.") end
            if S.FishDebug then print("[AutoFish] Hook thrown at fishing spot.") end
        end
    end

    if S.ArenaAttack then
        local target = S.ArenaTarget
        if not target or not target.Parent then
            local best, bestd = nil, math.huge
            for _, e in ipairs(GetEnemies()) do
                local d = DistTo(e)
                if d < bestd then best, bestd = e, d end
            end
            target = best
        end
        if target and now > S._GuardCd then
            pcall(function()
                local root = target:FindFirstChild("HumanoidRootPart")
                if root then HRP.CFrame = CFrame.lookAt(HRP.Position, root.Position) end
            end)
            SpacePress()
            S._GuardCd = now + 0.8
        end
    end
end)

Notify("Block Tales Revamp", "WinUI v3 诊断版已加载。约 2 秒后自动按键自检，请留意通知")
print("[BlockTalesRevamp] WinUI v3 诊断版 loaded.")
