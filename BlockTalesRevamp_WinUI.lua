--[[
══════════════════════════════════════════════════════════════
  Block Tales Revamp — WinUI 移植版
  原版: TexRBLX / Block Tales Revamp（混淆还原后逐功能移植）
  UI : WindUI（与 Suture Hub 同一套库）
──────────────────────────────────────────────────────────────
  功能清单
  战斗页:
    Auto Guard (Attachment Method)     自动格挡（敌人举武器时按空格）
    Auto Guard Delay                   格挡触发后冷却（秒）
    Auto Sword Helper                  连击辅助（MeterDiv 变红→延迟释放）
    Sword Release Delay                释放延迟（秒）
    Use Sword on Flying Enemies        飞行敌人也打
    Auto Launcher                      自动发射 Launcher
    Auto Dynamite/Slingshot            自动引爆 Dynamite / Slingshot
    Auto Superball                     自动投掷 Superball（距离检测）
    Activation Distance                Superball 激活距离（studs）
    Auto Linebounce                    Superball 落地后自动弹跳
    Linebounce Delay/Interval          弹跳延迟（秒）
    Auto Fish                          自动钓鱼
    Toggle Notifications               钓鱼通知开关
    Toggle Debug Messages              调试消息（开发者控制台）
    Arena Enemy Targeter               竞技场敌人目标选择 + 自动攻击
  杂项页:
    Speed Boost                        加速（TranslateBy 循环 + 倍率）
    Godmode                            上帝模式（Moves DMGTable 注入/恢复）
    Flying Enemies                     飞行敌人（Flying 属性）
    Force Ground Enemies               强制落地敌人（Flying=false）
    Teleporter                         传送器（BUX / Card / Item 传送）
    TP Back                            传送后返回原位置
══════════════════════════════════════════════════════════════
]]

-- ═══ 加载 WindUI（优先用加载器预载的，其次 CDN）═══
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

-- ═══ 服务与常量 ═══
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local VirtualInputManager = game:GetService("VirtualInputManager")

local Player = Players.LocalPlayer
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

-- ═══ 工具函数 ═══
local function Notify(title, content, duration)
    pcall(function()
        WindUI:Notify({ Title = tostring(title), Content = tostring(content), Duration = duration or 5 })
    end)
end

local function FindItem(name)
    -- 深搜角色/背包里叫 name 的实例（Superball/Launcher/Dynamite/钓竿等）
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
    -- Block Tales 敌人：workspace.Enemies / Arena 敌人 / 非玩家角色模型
    local list = {}
    local env = workspace:FindFirstChild("Enemies")
    local arena = workspace:FindFirstChild("Arena")
    local function collect(obj)
        if not obj then return end
        for _, child in ipairs(obj:GetChildren()) do
            if child:IsA("Model") and child:FindFirstChild("Humanoid") and not child:FindFirstChildOfClass("Humanoid"):IsDead() then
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

local function SpacePress()
    -- 模拟空格键（Block Tales 攻击/互动/收杆/投掷统一走空格）
    pcall(function()
        VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
        task.wait(0.05)
        VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
    end)
end

local function GetFlyingState(enemy)
    local ok, v = pcall(function()
        return enemy:GetAttribute("Flying")
    end)
    return ok and v
end

local function SetFlyingState(enemy, state)
    pcall(function() enemy:SetAttribute("Flying", state) end)
end

-- 玩家与敌人距离
local function DistTo(enemy)
    local root = enemy and enemy:FindFirstChild("HumanoidRootPart")
    if root and HRP then
        return (HRP.Position - root.Position).Magnitude
    end
    return math.huge
end



-- ═══════════════════════════════════════════
--  功能逻辑
-- ═══════════════════════════════════════════

-- ─── Godmode ───
local function GetMoves()
    return Character:FindFirstChild("Moves")
end

local function EnableGodmode()
    local moves = GetMoves()
    if not moves then
        Notify("Godmode", "Moves folder at '" .. tostring(Character) .. "' not found. Cannot apply/restore damage attributes.")
        return
    end
    Notify("Godmode", "Processing moves in: " .. moves:GetFullName() .. ". Godmode Enabling: true")
    S._GodmodeMoves = {}
    for _, move in ipairs(moves:GetChildren()) do
        local saved = {
            Damage = pcall(function() return move:GetAttribute("Damage") end) and move:GetAttribute("Damage") or nil,
            DMGTable = pcall(function() return move:GetAttribute("DMGTable") end) and move:GetAttribute("DMGTable") or nil,
        }
        S._GodmodeMoves[move.Name] = saved
        -- DMGTable 注入：伤害数组归零串（[,0,0,...] 或空数组）
        local ok, err = pcall(function()
            move:SetAttribute("DMGTable", "[" .. table.concat({ 0, 0, 0, 0, 0 }, ",") .. "]")
        end)
        if ok then
            Notify("Godmode", ("SUCCESS: Setting DMGTable for '%s' to string: [0,0,0,0,0]"):format(move.Name))
        else
            Notify("Godmode", ("Error setting DMGTable string for %s: %s"):format(move.Name, tostring(err)))
        end
    end
end

local function DisableGodmode()
    local moves = GetMoves()
    if not moves then return end
    for _, move in ipairs(moves:GetChildren()) do
        local saved = S._GodmodeMoves[move.Name]
        if saved then
            pcall(function()
                if saved.DMGTable ~= nil then move:SetAttribute("DMGTable", saved.DMGTable) end
                if saved.Damage ~= nil then move:SetAttribute("Damage", saved.Damage) end
            end)
        end
    end
    S._GodmodeMoves = {}
end

-- ─── MeterDiv 检测（Auto Sword）───
local function FindMeterDiv()
    for _, child in ipairs(Character:GetDescendants()) do
        if child.Name:lower():find("meter") or child.Name:find("MeterDiv") then
            return child
        end
    end
    return nil
end

-- ─── 敌人是否举起武器（Auto Guard attachment method）───
local function EnemyAttacking(enemy)
    local root = enemy:FindFirstChild("HumanoidRootPart")
    if not root then return false end
    -- 检测敌人的武器/附件是否举起（攻击前摇）
    for _, child in ipairs(enemy:GetDescendants()) do
        if child:IsA("Attachment") or child.Name:lower():find("sword") or child.Name:lower():find("weapon") then
            local parent = child.Parent
            if parent and parent:IsA("BasePart") then
                -- 武器在躯干上方 = 举起了
                local torso = enemy:FindFirstChild("UpperTorso") or enemy:FindFirstChild("Torso")
                if torso and parent.Position.Y > torso.Position.Y + 1.2 then
                    return true
                end
            end
        end
    end
    return false
end

-- ─── 钓鱼点检测 ───
local function NearFishingSpot()
    local spots = FindDescendants("FishingSpot")
    if #spots == 0 then
        -- 兼容：找 workspace 里名字含 fishing 的
        spots = {}
        for _, d in ipairs(workspace:GetDescendants()) do
            if d.Name:lower():find("fish") and d:IsA("BasePart") then table.insert(spots, d) end
        end
    end
    for _, spot in ipairs(spots) do
        local pos = spot:IsA("BasePart") and spot.Position or (spot.PrimaryPart and spot.PrimaryPart.Position)
        if pos and HRP and (HRP.Position - pos).Magnitude < 40 then
            return true
        end
    end
    return false
end


-- ═══ UI ═══
local win = WindUI:CreateWindow({
    Title = "Block Tales Revamp", Icon = "swords", Author = "WinUI 移植版",
    Folder = "BlockTalesRevamp", Size = UDim2.fromOffset(560, 440),
    MinSize = Vector2.new(520, 360), MaxSize = Vector2.new(800, 560),
    ToggleKey = Enum.KeyCode.RightShift, Transparent = true, Theme = "Dark",
    Resizable = true, SideBarWidth = 170, HideSearchBar = false,
})

local Combat = win:Tab({ Title = "战斗", Icon = "swords" })
local Misc = win:Tab({ Title = "杂项", Icon = "sparkles" })

-- ═══════════════════════════════════════════
--  状态表
-- ═══════════════════════════════════════════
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
    _GodmodeMoves = {}, _FlyingSaved = {}, _DMGSaved = {},
}

-- ═══════════════════════════════════════════
--  战斗页
-- ═══════════════════════════════════════════

-- ─── Auto Guard (Attachment Method) ───
Combat:Section({ Title = "自动格挡", Icon = "shield" })
Combat:Toggle({
    Title = "Auto Guard (Attachment Method)", Desc = "敌人举起武器时自动按空格格挡",
    Value = false,
    Callback = function(v) S.AutoGuard = v end,
})
Combat:Slider({
    Title = "Auto Guard Delay (seconds)",
    Desc = "格挡触发后的冷却时间",
    Value = { Min = 0, Max = 2, Default = 0.5 },
    Suffix = "s",
    Step = 0.01,
    Callback = function(v) S.AutoGuardDelay = v end,
})

-- ─── Auto Sword Helper ───
Combat:Section({ Title = "自动剑术", Icon = "swords" })
Combat:Toggle({
    Title = "Auto Sword Helper", Desc = "MeterDiv 变红后延迟释放攻击",
    Value = false,
    Callback = function(v) S.AutoSword = v end,
})
Combat:Slider({
    Title = "Sword Release Delay (seconds)",
    Desc = "计量条变红到按下攻击键的延迟",
    Value = { Min = 0, Max = 2, Default = 1.0 },
    Suffix = "s",
    Step = 0.01,
    Callback = function(v) S.SwordReleaseDelay = v end,
})
Combat:Toggle({
    Title = "Use Sword on Flying Enemies", Desc = "对飞行中的敌人也触发剑术",
    Value = false,
    Callback = function(v) S.SwordFlyingOnly = v end,
})

-- ─── 投掷物自动攻击 ───
Combat:Section({ Title = "自动投掷", Icon = "target" })
Combat:Toggle({
    Title = "Auto Launcher", Desc = "手持 Launcher 时自动发射",
    Value = false,
    Callback = function(v) S.AutoLauncher = v end,
})
Combat:Toggle({
    Title = "Auto Dynamite/Slingshot", Desc = "手持 Dynamite / Slingshot 时自动使用",
    Value = false,
    Callback = function(v) S.AutoDynamite = v end,
})
Combat:Toggle({
    Title = "Auto Superball", Desc = "距离内自动投掷 Superball",
    Value = false,
    Callback = function(v) S.AutoSuperball = v end,
})
Combat:Slider({
    Title = "Activation Distance (studs)",
    Desc = "多近才自动投掷 Superball",
    Value = { Min = 5, Max = 60, Default = 25 },
    Suffix = " studs",
    Callback = function(v) S.SuperballDistance = v end,
})
Combat:Toggle({
    Title = "Auto Linebounce (after Superball)", Desc = "Superball 落地后延迟触发弹跳",
    Value = false,
    Callback = function(v) S.AutoLinebounce = v end,
})
Combat:Slider({
    Title = "Linebounce Delay/Interval (s)",
    Desc = "弹跳触发间隔",
    Value = { Min = 0.2, Max = 3, Default = 1.0 },
    Suffix = "s",
    Step = 0.01,
    Callback = function(v) S.LinebounceDelay = v end,
})

-- ─── Auto Fish ───
Combat:Section({ Title = "自动钓鱼", Icon = "fish" })
Combat:Toggle({
    Title = "Auto Fish", Desc = "靠近钓鱼点时自动收杆",
    Value = false,
    Callback = function(v) S.AutoFish = v end,
})
Combat:Toggle({
    Title = "Toggle Notifications", Desc = "钓鱼事件通知",
    Value = true,
    Callback = function(v) S.FishNotify = v end,
})
Combat:Toggle({
    Title = "Toggle Debug Messages (Dev Console)", Desc = "在开发者控制台打印调试信息",
    Value = false,
    Callback = function(v) S.FishDebug = v end,
})

-- ─── Arena Enemy Targeter ───
Combat:Section({ Title = "竞技场敌人目标", Icon = "crosshair" })
local EnemyDropdown = Combat:Dropdown({
    Title = "Target Enemy", Desc = "选择要攻击的敌人",
    Values = { "自动选择最近" }, Value = "自动选择最近",
    SearchBarEnabled = true,
    Callback = function(v)
        if v == "自动选择最近" then
            S.ArenaTarget = nil
        else
            for _, e in ipairs(GetEnemies()) do
                local root = e:FindFirstChild("HumanoidRootPart")
                if e.Name == v then S.ArenaTarget = e break end
            end
        end
    end,
})
Combat:Toggle({
    Title = "Arena Auto Attack", Desc = "持续攻击选中的目标",
    Value = false,
    Callback = function(v) S.ArenaAttack = v end,
})

-- ═══════════════════════════════════════════
--  杂项页
-- ─── Godmode ───
Misc:Section({ Title = "上帝模式", Icon = "heart" })
Misc:Toggle({
    Title = "Godmode", Desc = "向 Moves 注入 DMGTable，免疫伤害",
    Value = false,
    Callback = function(v)
        if v then S.Godmode = true; EnableGodmode() else S.Godmode = false; DisableGodmode() end
    end,
})

-- ─── 飞行控制 ───
Misc:Section({ Title = "飞行控制", Icon = "bird" })
Misc:Toggle({
    Title = "Flying Enemies", Desc = "让敌人进入飞行状态",
    Value = false,
    Callback = function(v)
        if v then
            S.Flying = true
            for _, e in ipairs(GetEnemies()) do
                S._FlyingSaved[e.Name] = S._FlyingSaved[e.Name] or GetFlyingState(e)
                SetFlyingState(e, true)
            end
            Notify("Flying Enemies", "Enabling flying for all enemies.")
        else
            S.Flying = false
            Notify("Flying Enemies", "Restoring original flying states.")
            for _, e in ipairs(GetEnemies()) do
                SetFlyingState(e, S._FlyingSaved[e.Name])
            end
        end
    end,
})
Misc:Toggle({
    Title = "Force Ground Enemies", Desc = "强制敌人落地（Flying=false）",
    Value = false,
    Callback = function(v)
        if v then
            S.ForceGround = true
            for _, e in ipairs(GetEnemies()) do
                S._FlyingSaved[e.Name] = S._FlyingSaved[e.Name] or GetFlyingState(e)
                SetFlyingState(e, false)
            end
            Notify("Force Ground", "Enabling 'Force Ground Enemies'. Setting 'Flying' to false.")
        else
            S.ForceGround = false
            Notify("Force Ground", "Disabling 'Force Ground Enemies'. Restoring original 'Flying' state.")
            for _, e in ipairs(GetEnemies()) do
                SetFlyingState(e, S._FlyingSaved[e.Name])
            end
        end
    end,
})

-- ─── Teleporter ───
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
local BUXDropdown = Misc:Dropdown({
    Title = "Select BUX", Values = { "BUX（无）" }, Value = "BUX（无）",
    SearchBarEnabled = true, Callback = function() end,
})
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

local CardDropdown = Misc:Dropdown({
    Title = "Select Card", Values = { "Card（无）" }, Value = "Card（无）",
    SearchBarEnabled = true, Callback = function() end,
})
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

local ItemDropdown = Misc:Dropdown({
    Title = "Select Item", Values = { "Item（无）" }, Value = "Item（无）",
    SearchBarEnabled = true, Callback = function() end,
})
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

-- ─── TP Back ───
Misc:Section({ Title = "传送设置", Icon = "rotate-3d" })
Misc:Toggle({
    Title = "TP Back", Desc = "传送后自动返回原位置（Teleport-walk style speed. 0 = Off. Higher values = faster.）",
    Value = false,
    Callback = function(v) S.TpBack = v end,
})
Misc:Button({
    Title = "Return to Last Position", Desc = "手动返回上次传送前的位置",
    Callback = function()
        if S._TpBackPos then HRP.CFrame = S._TpBackPos end
    end,
})
-- ═══════════════════════════════════════════

-- ─── Speed Boost ───
Misc:Section({ Title = "加速", Icon = "rocket" })
Misc:Toggle({
    Title = "Speed Boost", Desc = "TranslateBy 循环加速（WASD 方向）",
    Value = false,
    Callback = function(v)
        S.SpeedBoost = v
        if v then
            Notify("Speed Boost", "[SpeedBoost] Enabling loop with TranslateBy. Multiplier: " .. S.SpeedMult)
        end
    end,
})
Misc:Slider({
    Title = "Speed Multiplier",
    Desc = "加速倍率（0 = 关闭）",
    Value = { Min = 0, Max = 20, Default = 4 },
    Step = 0.1,
    Callback = function(v) S.SpeedMult = v end,
})

-- ═══════════════════════════════════════════
--  主监控循环（Heartbeat，全部功能共用）
-- ═══════════════════════════════════════════
RunService.Heartbeat:Connect(function()
    local now = os.clock()
    if not HRP or not HRP.Parent then
        RefreshCharacter()
        return
    end

    -- ── Speed Boost ──
    if S.SpeedBoost and S.SpeedMult > 0 then
        pcall(function()
            HRP:TranslateBy(CFrame.new(0, 0, -S.SpeedMult))
        end)
    end

    -- ── Auto Guard ──
    if S.AutoGuard and now > S._GuardCd then
        for _, e in ipairs(GetEnemies()) do
            if DistTo(e) < 20 and EnemyAttacking(e) then
                SpacePress()
                S._GuardCd = now + S.AutoGuardDelay
                Notify("Auto Guard", "Space pressed for " .. (e.Name or "object"))
                break
            end
        end
    end

    -- ── Auto Sword ──
    if S.AutoSword and now > S._SwordCd then
        local meter = FindMeterDiv()
        if meter then
            local red = false
            local ok, color = pcall(function() return meter:IsA("BasePart") and meter.Color or meter:GetAttribute("Color") end)
            if ok and color then
                red = (type(color) == "userdata" and color.r > 0.6 and color.g < 0.4)
            end
            if red then
                S._SwordCd = now + S.SwordReleaseDelay
                task.delay(S.SwordReleaseDelay, function()
                    if S.AutoSword then
                        SpacePress()
                        Notify("AutoSword", "MeterDiv turned RED. Starting release delay timer.")
                    end
                end)
            end
        end
    end

    -- ── Auto Launcher ──
    if S.AutoLauncher and now > S._LauncherCd then
        if FindItem("Launcher") then
            SpacePress()
            S._LauncherCd = now + 0.5
            Notify("Auto Launcher", "Fired!")
        end
    end

    -- ── Auto Dynamite/Slingshot ──
    if S.AutoDynamite and now > S._DynCd then
        if FindItem("Dynamite") or FindItem("Slingshot") then
            SpacePress()
            S._DynCd = now + 0.5
        end
    end

    -- ── Auto Superball ──
    if S.AutoSuperball and now > S._SuperCd then
        local ball = FindItem("Superball")
        if ball then
            local nearest = math.huge
            for _, e in ipairs(GetEnemies()) do
                local d = DistTo(e)
                if d < nearest then nearest = d end
            end
            if nearest <= S.SuperballDistance then
                SpacePress()
                S._SuperCd = now + 1.0
                S._LineCd = now + S.LinebounceDelay
                Notify("Auto Superball", "Superball Action triggered!")
            end
        end
    end

    -- ── Auto Linebounce（Superball 后触发）──
    if S.AutoLinebounce and now > S._LineCd then
        S._LineCd = now + S.LinebounceDelay
        SpacePress()
        Notify("Auto Linebounce", "Linebounce triggered after Superball.")
    end

    -- ── Auto Fish ──
    if S.AutoFish and now > S._FishCd then
        if NearFishingSpot() then
            SpacePress()
            S._FishCd = now + 1.5
            if S.FishNotify then
                Notify("Auto Fish", "Enabled, make sure you are near the Fishing Spot.")
            end
            if S.FishDebug then
                print("[AutoFish] Hook thrown at fishing spot.")
            end
        end
    end

    -- ── Arena Auto Attack ──
    if S.ArenaAttack then
        local target = S.ArenaTarget
        if not target or not target.Parent then
            -- 自动选择最近敌人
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

-- ═══ 完成 ═══
Notify("Block Tales Revamp", "WinUI 移植版已加载。功能：Auto Guard / Sword / Launcher / Dynamite / Superball / Linebounce / Fish / Speed / Godmode / Flying / TP")
print("[BlockTalesRevamp] WinUI 移植版 loaded.")
