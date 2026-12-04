-- 方块故事 Revamp（远程脚本格式，挂主脚本"方块故事" Tab）
-- 原版: Block Tales Revamp - TexRBLX（混淆还原后按功能重写）
-- 主脚本需设置：getgenv().Tabs.BTSTab（或 getgenv().SutureBTSTab）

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

-- 通知（主脚本有全局 notify 就用，没有就 print）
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
    local function collect(obj)
        if not obj then return end
        for _, child in ipairs(obj:GetChildren()) do
            local hum = child:FindFirstChildOfClass("Humanoid")
            if child:IsA("Model") and hum and hum.Health > 0 and not hum:IsDead() then
                table.insert(list, child)
            end
        end
    end
    collect(workspace:FindFirstChild("Enemies"))
    collect(workspace:FindFirstChild("Arena"))
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= Player and p.Character and p.Character:FindFirstChildOfClass("Humanoid") then
            table.insert(list, p.Character)
        end
    end
    return list
end

local function SpacePress()
    pcall(function()
        VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
        task.wait(0.05)
        VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
    end)
end

local function DistTo(enemy)
    local root = enemy and enemy:FindFirstChild("HumanoidRootPart")
    if root and HRP then
        return (HRP.Position - root.Position).Magnitude
    end
    return math.huge
end

local function GetFlyingState(enemy)
    local ok, v = pcall(function() return enemy:GetAttribute("Flying") end)
    return ok and v
end

local function SetFlyingState(enemy, state)
    pcall(function() enemy:SetAttribute("Flying", state) end)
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

-- ==================== 功能逻辑 ====================
local function GetMoves()
    return Character:FindFirstChild("Moves")
end

local function EnableGodmode()
    local moves = GetMoves()
    if not moves then
        Notify("Godmode", "Moves folder not found. Cannot apply damage attributes.")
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
        local ok, err = pcall(function()
            move:SetAttribute("DMGTable", "[" .. table.concat({ 0, 0, 0, 0, 0 }, ",") .. "]")
        end)
        if ok then
            Notify("Godmode", ("SUCCESS: Setting DMGTable for '%s'"):format(move.Name))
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

local function FindMeterDiv()
    for _, child in ipairs(Character:GetDescendants()) do
        if child.Name:lower():find("meter") or child.Name:find("MeterDiv") then
            return child
        end
    end
    return nil
end

local function EnemyAttacking(enemy)
    local root = enemy:FindFirstChild("HumanoidRootPart")
    if not root then return false end
    for _, child in ipairs(enemy:GetDescendants()) do
        if child:IsA("Attachment") or child.Name:lower():find("sword") or child.Name:lower():find("weapon") then
            local parent = child.Parent
            local torso = enemy:FindFirstChild("UpperTorso") or enemy:FindFirstChild("Torso")
            if parent and parent:IsA("BasePart") and torso and parent.Position.Y > torso.Position.Y + 1.2 then
                return true
            end
        end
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
        if pos and HRP and (HRP.Position - pos).Magnitude < 40 then
            return true
        end
    end
    return false
end

-- ==================== UI ====================
Tab:Paragraph({
    Title = "方块故事 Revamp",
    Desc = "原 Block Tales Revamp（TexRBLX）功能移植\n格挡 / 剑术 / 投掷 / 钓鱼 / 加速 / 上帝 / 飞行 / 传送",
})

Tab:Section({ Title = "自动格挡", Icon = "shield", Opened = false })
Tab:Toggle({
    Title = "Auto Guard (Attachment Method)",
    Desc = "敌人举起武器时自动按空格格挡",
    Value = false,
    Callback = function(v) S.AutoGuard = v end,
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
    Desc = "MeterDiv 变红后延迟释放攻击",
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
    Desc = "手持 Launcher 时自动发射",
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
    Desc = "传送后自动返回原位置（Teleport-walk style speed. 0 = Off. Higher values = faster.）",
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

    -- Auto Guard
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

    -- Auto Sword
    if S.AutoSword and now > S._SwordCd then
        local meter = FindMeterDiv()
        if meter then
            local ok, color = pcall(function()
                return meter:IsA("BasePart") and meter.Color or meter:GetAttribute("Color")
            end)
            if ok and color and type(color) == "userdata" and color.r > 0.6 and color.g < 0.4 then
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

    -- Auto Launcher
    if S.AutoLauncher and now > S._LauncherCd then
        if FindItem("Launcher") then
            SpacePress()
            S._LauncherCd = now + 0.5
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

print("[方块故事Revamp] 功能已挂载：Auto Guard / Sword / Launcher / Dynamite / Superball / Linebounce / Fish / Speed / Godmode / Flying / TP")
