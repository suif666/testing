-- 方块故事 Revamp v2（远程脚本格式，挂主脚本"方块故事" Tab）
-- 原版: Block Tales Revamp - TexRBLX（混淆还原后按【真实机制】重写）
-- v2 修正（基于反汇编实证）：
--   ★ Auto Guard = 检测敌人武器附件上的 "exclamation" 提示 → 按空格格挡
--     （原版: "New potential Attachment found:" + task.spawn(V4,附件) + "Space pressed for X"）
--     enable 时检查游戏卡片 "Training Wheels"（原版会警告）
--   ★ Auto Sword = PlayerGui.HUD.DOITNOW.Meter.Div 精确路径，变红 → 延迟 → 空格
--   ★ Auto Launcher = 手持 Launcher 且物品有 "exclamation" 子对象（可发射标记）→ 空格
--   ★ 全部动作 = 虚拟空格键（原版 SendKeyEvent Space 确认）

if getgenv().__SUTURE_BTS_REVAMP_LOADED then
    return
end
getgenv().__SUTURE_BTS_REVAMP_LOADED = true

local Tab = (getgenv().Tabs and getgenv().Tabs.BTSTab) or getgenv().SutureBTSTab
if not Tab then
    warn("[方块故事Revamp] 未找到 Tab，请检查主脚本赋值")
    return
end

-- ==================== 服务与常量 ====================
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local PlayerGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")

local Player = Players.LocalPlayer
local Character = Player.Character or Player.CharacterAdded:Wait()
local HRP = Character:WaitForChild("HumanoidRootPart")

local function RefreshCharacter()
    Character = Player.Character or Player.CharacterAdded:Wait()
    HRP = Character:WaitForChild("HumanoidRootPart")
end
Player.CharacterAdded:Connect(function()
    task.wait(0.5)
    RefreshCharacter()
end)

local Notify = function(title, content)
    pcall(function()
        local n = getgenv().__SUIF_NOTIFY or getgenv().Notify
        if type(n) == "function" then
            n(title, content)
        else
            print("[" .. tostring(title) .. "] " .. tostring(content))
        end
    end)
end

-- ==================== 动作核心（原版 V4 函数：虚拟空格） ====================
local lastSpaceAt = 0
local function SpacePress()
    pcall(function()
        VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
        task.wait(0.05)
        VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
    end)
    lastSpaceAt = os.clock()
end

-- ==================== 工具 ====================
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
    for _, obj in ipairs({ workspace:FindFirstChild("Enemies"), workspace:FindFirstChild("Arena") }) do
        if obj then
            for _, child in ipairs(obj:GetChildren()) do
                local hum = child:FindFirstChildOfClass("Humanoid")
                if child:IsA("Model") and hum and hum.Health > 0 and not hum:IsDead() then
                    table.insert(list, child)
                end
            end
        end
    end
    return list
end

local function DistTo(enemy)
    local root = enemy and enemy:FindFirstChild("HumanoidRootPart")
    if root and HRP then
        return (HRP.Position - root.Position).Magnitude
    end
    return math.huge
end

-- ★ 原版 Auto Guard 检测：敌人武器附件上的 "exclamation" 提示（游戏自己的攻击预警）
local function EnemyRaisingWeapon(enemy)
    if not enemy then return false end
    for _, desc in ipairs(enemy:GetDescendants()) do
        if desc:IsA("Attachment") and desc.Parent and desc.Parent.Parent then
            local excla = desc:FindFirstChild("exclamation")
            if excla then
                return true
            end
        end
    end
    -- 兼容：武器模型上的 exclamation
    for _, desc in ipairs(enemy:GetDescendants()) do
        if desc.Name == "exclamation" and desc.Parent and desc.Parent:IsA("BasePart") then
            return true
        end
    end
    return false
end

-- ★ 原版 Auto Sword 的 MeterDiv 精确路径：PlayerGui.HUD.DOITNOW.Meter.Div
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
    pcall(function()
        r, g = c.R, c.G
    end)
    return r > 0.55 and g < 0.45
end

-- ★ 原版 Launcher 检测：物品上有 "exclamation"（可发射标记）
local function ItemReadyToFire(item)
    if not item then return false end
    local excla = item:FindFirstChild("exclamation")
    if excla then return true end
    -- 兼容：物品模型里的子对象带 exclamation
    for _, d in ipairs(item:GetDescendants()) do
        if d.Name == "exclamation" then return true end
    end
    return false
end

local function NearFishingSpot()
    local spots = FindDescendants("FishingSpot")
    if #spots == 0 then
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

local function GetFlyingState(enemy)
    local ok, v = pcall(function() return enemy:GetAttribute("Flying") end)
    return ok and v
end

local function SetFlyingState(enemy, state)
    pcall(function() enemy:SetAttribute("Flying", state) end)
end

-- ==================== Godmode（原版机制：ReplicatedStorage.Moves 文件夹 DMGTable 注入） ====================
-- 原版还原：遍历 ReplicatedStorage.Moves（Folder 过滤），对每个 move：
--   ① 解析 move 现有 DMGTable 的元素个数（Could not determine element count for DMGTable string on move '%s'）
--   ② 生成等长全 0 列表 → SetAttribute("DMGTable", "["..concat(zeros,",").."]")
--   ③ 另注入 SetAttribute("Damage", 0)
-- 恢复时写回保存的原值。
local function GetMoves()
    local rs = game:GetService("ReplicatedStorage")
    local m = rs:FindFirstChild("Moves")
    if not m then
        m = Character:FindFirstChild("Moves")
    end
    return m
end

-- 解析 "[a,b,c]" 形式的 DMGTable 元素个数；失败返回 nil
local function CountDMGTableElements(dmg)
    if type(dmg) ~= "string" then return nil end
    local t = dmg:match("^%s*%[(.-)%]%s*$")
    if not t then
        -- 容错：去掉两端括号后直接数逗号
        t = dmg:gsub("^%s*%[", ""):gsub("%]%s*$", "")
    end
    if t == nil or t == "" then return nil end
    local n = 0
    for _ in t:gmatch(",") do n = n + 1 end
    return n + 1
end

local function EnableGodmode()
    local moves = GetMoves()
    if not moves then
        Notify("Godmode", "Moves folder not found. Cannot apply damage attributes.")
        return
    end
    Notify("Godmode", "Processing moves in: " .. moves:GetFullName() .. ". Godmode Enabling: true")
    S._GodmodeMoves = {}
    local injected, skipped = 0, 0
    for _, move in ipairs(moves:GetChildren()) do
        if move:IsA("Folder") then
            local saved = {}
            -- 保存原值（DMGTable + Damage）
            local ok1, oldDMG = pcall(function() return move:GetAttribute("DMGTable") end)
            local ok2, oldDmg = pcall(function() return move:GetAttribute("Damage") end)
            saved.DMGTable = (ok1 and oldDMG ~= nil) and oldDMG or nil
            saved.Damage = (ok2 and oldDmg ~= nil) and oldDmg or nil
            -- 元素计数：按原版逻辑从现有 DMGTable 解析；无值/解析失败则跳过并通知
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
                    Notify("Godmode", ("SUCCESS: Setting DMGTable for '%s' to string: %s"):format(move.Name, target))
                else
                    Notify("Godmode", ("Error setting DMGTable string for %s: %s"):format(move.Name, tostring(err)))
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

-- ==================== 状态 ====================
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
}

-- ==================== UI ====================
Tab:Paragraph({
    Title = "方块故事 Revamp v2",
    Desc = "原 Block Tales Revamp（TexRBLX）功能移植（真实机制版）\n格挡需游戏内启用 Training Wheels 卡片\n格挡 / 剑术 / 投掷 / 钓鱼 / 加速 / 上帝 / 飞行 / 传送",
})

Tab:Section({ Title = "自动格挡", Icon = "shield", Opened = false })
Tab:Toggle({
    Title = "Auto Guard (Attachment Method)",
    Desc = "检测敌人武器附件 exclamation 提示 → 自动空格格挡（需 Training Wheels 卡片）",
    Value = false,
    Callback = function(v)
        S.AutoGuard = v
        if v then
            Notify("Auto Guard", "You must enable the card Training Wheels in order for auto guard to work!")
        end
    end,
})
Tab:Slider({
    Title = "Auto Guard Delay (seconds)",
    Desc = "格挡触发后的冷却时间",
    Step = 0.05,
    Value = { Min = 0, Max = 2, Default = 0.5 },
    Suffix = "s",
    Callback = function(v) S.AutoGuardDelay = v end,
})

Tab:Section({ Title = "自动剑术", Icon = "swords", Opened = false })
Tab:Toggle({
    Title = "Auto Sword Helper",
    Desc = "MeterDiv 变红后延迟释放攻击（PlayerGui.HUD.DOITNOW.Meter.Div）",
    Value = false,
    Callback = function(v) S.AutoSword = v end,
})
Tab:Slider({
    Title = "Sword Release Delay (seconds)",
    Desc = "计量条变红到按下攻击键的延迟",
    Step = 0.05,
    Value = { Min = 0, Max = 2, Default = 1.0 },
    Suffix = "s",
    Callback = function(v) S.SwordReleaseDelay = v end,
})
Tab:Toggle({
    Title = "Use Sword on Flying Enemies",
    Desc = "对飞行中的敌人也触发剑术",
    Value = false,
    Callback = function(v) S.SwordFlyingOnly = v end,
})

Tab:Section({ Title = "自动投掷", Icon = "target", Opened = false })
Tab:Toggle({
    Title = "Auto Launcher",
    Desc = "手持 Launcher 且带 exclamation（可发射标记）时自动空格发射",
    Value = false,
    Callback = function(v) S.AutoLauncher = v end,
})
Tab:Toggle({
    Title = "Auto Dynamite/Slingshot",
    Desc = "手持 Dynamite / Slingshot 时自动使用",
    Value = false,
    Callback = function(v) S.AutoDynamite = v end,
})
Tab:Toggle({
    Title = "Auto Superball",
    Desc = "距离内自动投掷 Superball",
    Value = false,
    Callback = function(v) S.AutoSuperball = v end,
})
Tab:Slider({
    Title = "Activation Distance (studs)",
    Desc = "多近才自动投掷 Superball",
    Step = 1,
    Value = { Min = 5, Max = 60, Default = 25 },
    Suffix = " studs",
    Callback = function(v) S.SuperballDistance = v end,
})
Tab:Toggle({
    Title = "Auto Linebounce (after Superball)",
    Desc = "Superball 落地后延迟触发弹跳",
    Value = false,
    Callback = function(v) S.AutoLinebounce = v end,
})
Tab:Slider({
    Title = "Linebounce Delay/Interval (s)",
    Desc = "弹跳触发间隔",
    Step = 0.05,
    Value = { Min = 0.2, Max = 3, Default = 1.0 },
    Suffix = "s",
    Callback = function(v) S.LinebounceDelay = v end,
})

Tab:Section({ Title = "自动钓鱼", Icon = "fish", Opened = false })
Tab:Toggle({
    Title = "Auto Fish",
    Desc = "靠近钓鱼点时自动收杆",
    Value = false,
    Callback = function(v) S.AutoFish = v end,
})
Tab:Toggle({
    Title = "Toggle Notifications",
    Desc = "钓鱼事件通知",
    Value = true,
    Callback = function(v) S.FishNotify = v end,
})
Tab:Toggle({
    Title = "Toggle Debug Messages (Dev Console)",
    Desc = "在开发者控制台打印调试信息",
    Value = false,
    Callback = function(v) S.FishDebug = v end,
})

Tab:Section({ Title = "竞技场敌人目标", Icon = "crosshair", Opened = false })
local EnemyDropdown = Tab:Dropdown({
    Title = "Target Enemy",
    Desc = "选择要攻击的敌人（自动选择最近）",
    Values = { "自动选择最近" },
    Value = "自动选择最近",
    SearchBarEnabled = true,
    Callback = function(v)
        if v == "自动选择最近" then
            S.ArenaTarget = nil
        else
            for _, e in ipairs(GetEnemies()) do
                if e.Name == v then S.ArenaTarget = e break end
            end
        end
    end,
})
Tab:Toggle({
    Title = "Arena Auto Attack",
    Desc = "持续攻击选中的目标",
    Value = false,
    Callback = function(v) S.ArenaAttack = v end,
})

Tab:Section({ Title = "加速 / 上帝 / 飞行", Icon = "rocket", Opened = false })
Tab:Toggle({
    Title = "Speed Boost",
    Desc = "TranslateBy 循环加速（WASD 方向）",
    Value = false,
    Callback = function(v)
        S.SpeedBoost = v
        if v then Notify("Speed Boost", "[SpeedBoost] Enabling loop with TranslateBy. Multiplier: " .. S.SpeedMult) end
    end,
})
Tab:Slider({
    Title = "Speed Multiplier",
    Desc = "加速倍率（0 = 关闭）",
    Step = 0.5,
    Value = { Min = 0, Max = 20, Default = 4 },
    Callback = function(v) S.SpeedMult = v end,
})
Tab:Toggle({
    Title = "Godmode",
    Desc = "向 Moves 注入 DMGTable，免疫伤害",
    Value = false,
    Callback = function(v)
        if v then S.Godmode = true; EnableGodmode() else S.Godmode = false; DisableGodmode() end
    end,
})
Tab:Toggle({
    Title = "Flying Enemies",
    Desc = "让敌人进入飞行状态",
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
Tab:Toggle({
    Title = "Force Ground Enemies",
    Desc = "强制敌人落地（Flying=false）",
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

Tab:Section({ Title = "传送器", Icon = "map-pin", Opened = false })
local function ScanAndFill(dropdown, name)
    local items = FindDescendants(name)
    local names = { name .. "（无）" }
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
local BUXDropdown = Tab:Dropdown({
    Title = "Select BUX", Values = { "BUX（无）" }, Value = "BUX（无）",
    SearchBarEnabled = true, Callback = function() end,
})
Tab:Button({
    Title = "Teleport to Selected BUX",
    Desc = "传送到选中的 BUX 位置",
    Callback = function()
        local target = BUXMap[BUXDropdown:Get()]
        if target and HRP then
            if S.TpBack then S._TpBackPos = HRP.CFrame end
            HRP.CFrame = CFrame.new(target.Position + Vector3.new(0, 5, 0))
        end
    end,
})

local CardDropdown = Tab:Dropdown({
    Title = "Select Card", Values = { "Card（无）" }, Value = "Card（无）",
    SearchBarEnabled = true, Callback = function() end,
})
Tab:Button({
    Title = "Teleport to Selected Card",
    Desc = "传送到选中的卡牌位置",
    Callback = function()
        local target = CardMap[CardDropdown:Get()]
        if target and HRP then
            if S.TpBack then S._TpBackPos = HRP.CFrame end
            HRP.CFrame = CFrame.new(target.Position + Vector3.new(0, 5, 0))
        end
    end,
})

local ItemDropdown = Tab:Dropdown({
    Title = "Select Item", Values = { "Item（无）" }, Value = "Item（无）",
    SearchBarEnabled = true, Callback = function() end,
})
Tab:Button({
    Title = "Teleport to Selected Item",
    Desc = "传送到选中的物品位置",
    Callback = function()
        local target = ItemMap[ItemDropdown:Get()]
        if target and HRP then
            if S.TpBack then S._TpBackPos = HRP.CFrame end
            HRP.CFrame = CFrame.new(target.Position + Vector3.new(0, 5, 0))
        end
    end,
})

Tab:Section({ Title = "传送设置", Icon = "rotate-3d", Opened = false })
Tab:Toggle({
    Title = "TP Back",
    Desc = "传送后自动返回原位置",
    Value = false,
    Callback = function(v) S.TpBack = v end,
})
Tab:Button({
    Title = "Return to Last Position",
    Desc = "手动返回上次传送前的位置",
    Callback = function()
        if S._TpBackPos then HRP.CFrame = S._TpBackPos end
    end,
})

-- ==================== 主循环 ====================
RunService.Heartbeat:Connect(function()
    local now = os.clock()
    if not HRP or not HRP.Parent then
        RefreshCharacter()
        return
    end

    -- Speed Boost
    if S.SpeedBoost and S.SpeedMult > 0 then
        pcall(function()
            HRP:TranslateBy(CFrame.new(0, 0, -S.SpeedMult))
        end)
    end

    -- ★ Auto Guard（原版机制：exclamation 附件 → 空格）
    if S.AutoGuard and now > S._GuardCd then
        for _, e in ipairs(GetEnemies()) do
            if DistTo(e) < 25 and EnemyRaisingWeapon(e) then
                SpacePress()
                S._GuardCd = now + S.AutoGuardDelay
                Notify("Auto Guard", "Space pressed for " .. (e.Name or "object"))
                break
            end
        end
    end

    -- ★ Auto Sword（原版机制：MeterDiv 变红 → 延迟 → 空格）
    if S.AutoSword and now > S._SwordCd then
        if MeterDivIsRed() then
            S._SwordCd = now + S.SwordReleaseDelay + 0.5
            task.delay(S.SwordReleaseDelay, function()
                if S.AutoSword and MeterDivIsRed() then
                    SpacePress()
                    Notify("AutoSword", "MeterDiv turned RED. Starting release delay timer.")
                end
            end)
        end
    end

    -- ★ Auto Launcher（原版机制：Launcher + exclamation → 空格）
    if S.AutoLauncher and now > S._LauncherCd then
        local launcher = FindItem("Launcher")
        if launcher and ItemReadyToFire(launcher) then
            task.wait(0.05)
            SpacePress()
            S._LauncherCd = now + 0.6
            Notify("Auto Launcher", "Fired!")
        end
    end

    -- Auto Dynamite/Slingshot
    if S.AutoDynamite and now > S._DynCd then
        if FindItem("Dynamite") or FindItem("Slingshot") then
            SpacePress()
            S._DynCd = now + 0.5
        end
    end

    -- Auto Superball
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

    -- Auto Linebounce
    if S.AutoLinebounce and now > S._LineCd then
        S._LineCd = now + S.LinebounceDelay
        SpacePress()
        Notify("Auto Linebounce", "Linebounce triggered after Superball.")
    end

    -- Auto Fish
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

    -- Arena Auto Attack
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

print("[方块故事Revamp v2] 真实机制版已挂载：exclamation 格挡 / MeterDiv 剑术 / Launcher 发射 / 全部空格触发")
