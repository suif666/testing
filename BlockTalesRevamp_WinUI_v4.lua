--[[
══════════════════════════════════════════════════════════════
  Block Tales Revamp — WinUI v4 诊断版（自检结果写入可复制 Code 组件）
  功能同 v2 + 加载时自动按键自检
  自检结果会显示在【战斗页 → 自检结果】的 Code 框里，点击即可复制
  【把 Code 框里的内容复制发给我，用于最终定位】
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
--  自检结果收集器（写入 UI Code 组件，可复制）
-- ═══════════════════════════════════════════
local diagLines = {}
local function Diag(title, content)
    local line = "[" .. tostring(title) .. "] " .. tostring(content)
    table.insert(diagLines, line)
    print(line)
end
local DiagCode
local function FlushDiag()
    if DiagCode then
        pcall(function()
            DiagCode:Set(table.concat(diagLines, "\n"))
        end)
    end
end

-- ═══════════════════════════════════════════
--  ★ 按键自检区（加载后自动执行，诊断用）
-- ═══════════════════════════════════════════
local function SelfTest_Keys()
    task.wait(2)
    local VIM = game:GetService("VirtualInputManager")
    local results = {}

    -- 测试 A：Roblox 标准签名（键在前，状态在后）
    local okA, errA = pcall(function()
        VIM:SendKeyEvent(Enum.KeyCode.Space, true, false, game)
        task.wait(0.08)
        VIM:SendKeyEvent(Enum.KeyCode.Space, false, false, game)
    end)
    results[#results+1] = ("A(标准 Space,true): %s %s"):format(okA and "OK" or "失败", okA and "" or tostring(errA))

    -- 测试 B：原脚本参数顺序（状态在前，键在后）
    local okB, errB = pcall(function()
        VIM:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
        task.wait(0.08)
        VIM:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
    end)
    results[#results+1] = ("B(原脚本序 true,Space): %s %s"):format(okB and "OK" or "失败", okB and "" or tostring(errB))

    -- 测试 C：getgenv 注入的 VIM（部分执行器环境）
    local okC, errC = pcall(function()
        local vim2 = g.VirtualInputManager or g.VIM
        if vim2 then
            vim2:SendKeyEvent(Enum.KeyCode.Space, true, false, game)
            task.wait(0.08)
            vim2:SendKeyEvent(Enum.KeyCode.Space, false, false, game)
        else
            error("getgenv 无 VIM")
        end
    end)
    results[#results+1] = ("C(getgenv VIM): %s %s"):format(okC and "OK" or "失败", okC and "" or tostring(errC))

    -- 测试 D：VirtualUser 鼠标点击（某些游戏攻击=左键点击）
    local okD, errD = pcall(function()
        local vu = game:GetService("VirtualUser")
        vu:Button1Down(Vector2.new(0, 0))
        task.wait(0.08)
        vu:Button1Up(Vector2.new(0, 0))
    end)
    results[#results+1] = ("D(VirtualUser点击): %s %s"):format(okD and "OK" or "失败", okD and "" or tostring(errD))

    -- 测试 E：mouse1click（执行器注入 API）
    local okE, errE = pcall(function()
        if g.mouse1click then
            g.mouse1click()
        else
            error("无 mouse1click")
        end
    end)
    results[#results+1] = ("E(mouse1click): %s %s"):format(okE and "OK" or "失败", okE and "" or tostring(errE))

    -- 测试 F：原脚本完整 5 参（R:SendKeyEvent(isDown,Space,false,game)）
    local okF, errF = pcall(function()
        VIM:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
        task.wait(0.08)
        VIM:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
    end)
    results[#results+1] = ("F(原脚本5参): %s %s"):format(okF and "OK" or "失败", okF and "" or tostring(errF))

    for _, r in ipairs(results) do
        Diag("按键自检", r)
        Notify("按键自检", r, 4)
        task.wait(0.8)
    end
    Diag("按键自检", "全部完成。测试期间游戏里应有空格按下动作（角色跳/攻击）")
    FlushDiag()
    Notify("按键自检", "结果已写入 战斗页→自检结果 框（点击可复制），请发给我", 6)
end

-- ═══════════════════════════════════════════
--  ★ MeterDiv / exclamation 探测（诊断用）
-- ═══════════════════════════════════════════
local function SelfTest_Detection()
    task.wait(4)
    -- HUD 路径探测
    local hud = PlayerGui:FindFirstChild("HUD")
    local meter, div
    if hud then
        local dtn = hud:FindFirstChild("DOITNOW") or hud:FindFirstChild("DOITNOW3")
        if dtn then
            meter = dtn:FindFirstChild("Meter")
            if meter then div = meter:FindFirstChild("Div") end
        end
    end
    Diag("探测", ("HUD=%s DOITNOW=%s Meter=%s Div=%s"):format(
        tostring(hud and hud.Name), tostring(hud and (hud:FindFirstChild("DOITNOW") or hud:FindFirstChild("DOITNOW3")) and "有"),
        tostring(meter and meter.Name), tostring(div and div.Name)))
    Notify("探测", ("HUD=%s DOITNOW=%s Meter=%s Div=%s"):format(
        tostring(hud and hud.Name), tostring(hud and (hud:FindFirstChild("DOITNOW") or hud:FindFirstChild("DOITNOW3")) and "有"),
        tostring(meter and meter.Name), tostring(div and div.Name)), 6)
    if div then
        local ok, c = pcall(function()
            if div:IsA("BasePart") then return div.Color end
            return div.BackgroundColor3
        end)
        Diag("探测", ("Div 颜色: %s"):format(ok and tostring(c) or "获取失败"))
        Notify("探测", ("Div 颜色: %s"):format(ok and tostring(c) or "获取失败"), 5)
    end
    -- HUD 全部子对象名（诊断路径）
    if hud then
        local names = {}
        for _, ch in ipairs(hud:GetChildren()) do names[#names+1] = ch.Name end
        Diag("探测", "HUD 子对象: " .. table.concat(names, ", "))
        Notify("探测", "HUD 子对象: " .. table.concat(names, ", "), 8)
    end
    -- 敌人 exclamation 探测
    local env = workspace:FindFirstChild("Enemies")
    if env then
        local found = 0
        for _, e in ipairs(env:GetChildren()) do
            for _, d in ipairs(e:GetDescendants()) do
                if d.Name == "exclamation" then found = found + 1 end
            end
        end
        Diag("探测", ("敌人 exclamation 数量: %d"):format(found))
        Notify("探测", ("敌人 exclamation 数量: %d"):format(found), 5)
    else
        Diag("探测", "workspace 无 Enemies 文件夹（或尚未生成）")
    end
    -- workspace 顶层名（诊断敌人位置）
    local topNames = {}
    for _, ch in ipairs(workspace:GetChildren()) do
        if ch:IsA("Model") or ch:IsA("Folder") then topNames[#topNames+1] = ch.Name end
    end
    Diag("探测", "workspace 模型/文件夹: " .. table.concat(topNames, ", "))
    FlushDiag()
end

task.spawn(SelfTest_Keys)
task.spawn(SelfTest_Detection)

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

-- 按键（标准签名：键在前）
local function SendKey(isDown)
    pcall(function()
        VirtualInputManager:SendKeyEvent(Enum.KeyCode.Space, isDown, false, game)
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

local MeterDiv
local function GetMeterDiv()
    if MeterDiv and MeterDiv.Parent then return MeterDiv end
    pcall(function()
        MeterDiv = PlayerGui:WaitForChild("HUD", 5)
            :WaitForChild("DOITNOW", 5)
            :WaitForChild("Meter", 5)
            :WaitForChild("Div", 5)
    end)
    return MeterDiv
end

local function MeterDivIsRed()
    local meter = GetMeterDiv()
    if not meter then return false end
    local ok, c = pcall(function()
        if meter:IsA("BasePart") then return meter.Color end
        return meter:GetAttribute("Color") or meter.BackgroundColor3
    end)
    if not ok then return false end
    local r, g = 0, 0
    pcall(function() r, g = c.R, c.G end)
    return r > 0.55 and g < 0.45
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

-- ═══ 自检结果（点击 Code 框即可复制全部内容）═══
Combat:Section({ Title = "自检结果", Icon = "clipboard" })
DiagCode = Combat:Code({
    Title = "诊断输出（点击复制）",
    Code = "自检运行中...\n约 2~8 秒后这里会显示按键测试与探测结果\n完成后点击本框即可复制全部内容发给我",
    Locked = false,
})

local AutoGuard_Conn
local function EnableAutoGuard()
    S.AutoGuard = true
    Notify("Auto Guard", "You must enable the card Training Wheels in order for auto guard to work!")
    if not AutoGuard_Conn then
        AutoGuard_Conn = PlayerGui.DescendantAdded:Connect(function(desc)
            if not S.AutoGuard then return end
            if desc.Name == "exclamation" then
                SpacePress()
                Notify("Auto Guard", "Space pressed for " .. tostring(desc.Parent and desc.Parent.Name or "object"))
            end
        end)
    end
end
local function DisableAutoGuard()
    S.AutoGuard = false
    if AutoGuard_Conn then AutoGuard_Conn:Disconnect() AutoGuard_Conn = nil end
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
Combat:Toggle({
    Title = "Auto Launcher", Desc = "手持 Launcher 且带 exclamation 时自动发射",
    Value = false, Callback = function(v) S.AutoLauncher = v end,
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
        local red = MeterDivIsRed()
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
