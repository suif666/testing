--[[
══════════════════════════════════════════════════════════════════
  Block Tales Revamp — 纯反混淆版 v10（原版 Rayfield UI）
  —— 由混淆源（TexRBLX revamp）完整解密 + 插桩实证，还原为自然 Lua
  与原脚本等价，UI 保持原版（Rayfield，Flag 名原样）：
    Auto Actions: Auto Guard / Auto Sword / Auto Launcher / Auto Dynamite
    Auto Superball: Arena Targeter / Superball / Linebounce
    Collectibles: Item / Card / BUX Teleporter + TP Back
    Misc: Godmode / Speed Boost
  实证机制：
  ★ 按键 = VIM:SendKeyEvent(isDown, Space, false, game)
    （插桩日志 BTKEY_R=userdata|VirtualInputManager）
  ★ Auto Sword MeterDiv = PlayerGui.HUD.Fishing.DOITNOW.Meter.Div
    （原脚本明文路径，ImageColor3 变红判断）
  ★ Auto Guard = workspace.Terrain.DescendantAdded 新附件 → 延迟 → 空格
    （原脚本日志 Connected Terrain.DescendantAdded）
  ★ Auto Launcher = Workspace.BattleDump.DescendantAdded → 空格
══════════════════════════════════════════════════════════════════
]]

-- ═══ 原版 UI 库加载（Rayfield，与原脚本一致）═══
local Rayfield = loadstring(game:HttpGet("https://sirius.menu/rayfield"))()
print("[Core]", "Rayfield UI Library loaded.")

-- ═══ 服务与角色 ═══
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local VirtualInputManager = game:GetService("VirtualInputManager")
local Workspace = game:GetService("Workspace")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local HRP = Character:WaitForChild("HumanoidRootPart")
local Humanoid = Character:WaitForChild("Humanoid")

local function RefreshCharacter()
    Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
    HRP = Character:WaitForChild("HumanoidRootPart")
    Humanoid = Character:WaitForChild("Humanoid")
end
LocalPlayer.CharacterAdded:Connect(function()
    task.wait(0.5)
    RefreshCharacter()
end)

-- ═══ 通知（Rayfield Window 创建后可用）═══
local function Notify(title, content, duration)
    local w = _G.__BTWindow
    pcall(function()
        if w then w:Notify({ Title = tostring(title), Content = tostring(content), Duration = duration or 8 }) end
    end)
    print("[" .. tostring(title) .. "] " .. tostring(content))
end

-- ═══ 原版窗口（参数与原脚本一致）═══
local Window = Rayfield:CreateWindow({
    LoadingTitle = "Block Tales Revamp",
    KeySystem = false,
    DisableRayfieldPrompts = true,
    Name = "Block Tales Revamp - TexRBLX",
    Discord = {
        Enabled = true,
        RememberJoins = true,
        Invite = "38gFBKePFj",
    },
    ConfigurationSaving = {
        Enabled = true,
        FolderName = "Block Tales",
        FileName = "BlockTalesRevamp",
    },
    LoadingSubtitle = "By TexRBLX",
    Icon = 0,
    Theme = "DarkBlue",
})
_G.__BTWindow = Window
print("[UI]", "Rayfield Window created.")

-- ═══ 状态表 ═══
local S = {
    AutoGuard = false, AutoGuardDelay = 0.05,
    AutoSword = false, SwordReleaseDelay = 0.2, SwordFlyingOnly = false,
    AutoLauncher = false, AutoDynamite = false,
    AutoSuperball = false, SuperballDistance = 10,
    AutoLinebounce = false, LinebounceDelay = 0.2,
    AutoFish = false, FishNotify = true, FishDebug = false,
    ArenaTarget = nil, ArenaAttack = false,
    Godmode = false, Flying = false, ForceGround = false,
    SpeedBoost = false, SpeedMult = 0,
    TpBack = false,
    _GuardCd = 0, _SwordHeld = false, _SwordCd = 0,
    _LauncherCd = 0, _DynCd = 0, _SuperCd = 0, _LineCd = 0, _FishCd = 0,
    _GodmodeMoves = {}, _FlyingSaved = {}, _TpBackPos = nil,
}

-- ═══ 工具函数 ═══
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
        if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("Humanoid") then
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

-- 按键（原脚本实证：SendKeyEvent(isDown, Space, false, game)）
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

-- ═══ Auto Sword：MeterDiv（原脚本明文路径 + 全候选扫描）═══
--   6767.lua 明文：PlayerGui.HUD.Fishing.DOITNOW.Meter.Div
--   但战斗中挥剑指示可能出现在 Battle.DOITNOW / DOITNOW2 / DOITNOW3
--   → 扫描全部候选，任一变红即触发（谁红用谁）
local SwordMeterDiv
local function GetSwordMeterDivCandidates()
    local cands = {}
    pcall(function()
        local hud = PlayerGui:FindFirstChild("HUD")
        if not hud then return end
        local function collect(root, label)
            if not root then return end
            local dtnNames = { "DOITNOW3", "DOITNOW2", "DOITNOW" }
            for _, dn in ipairs(dtnNames) do
                local dtn = root:FindFirstChild(dn)
                if dtn then
                    local meter = dtn:FindFirstChild("Meter")
                    if meter then
                        local div = meter:FindFirstChild("Div")
                        if div then cands[#cands + 1] = div end
                    end
                end
            end
        end
        collect(hud:FindFirstChild("Battle"), "Battle")
        collect(hud:FindFirstChild("Fishing"), "Fishing")
    end)
    return cands
end

local function MeterDivIsRed()
    -- 任一候选变红即触发（多字段判断）
    for _, meter in ipairs(GetSwordMeterDivCandidates()) do
        local c
        local ok = pcall(function()
            if meter:IsA("GuiObject") then c = meter.ImageColor3 else c = meter.Color end
        end)
        if not ok or c == nil then pcall(function() c = meter.BackgroundColor3 end) end
        if not ok or c == nil then pcall(function() c = meter:GetAttribute("Color") end) end
        if type(c) == "userdata" then
            local r, g, b = 0, 0, 0
            pcall(function() r, g, b = c.R, c.G, c.B end)
            if r > 0.55 and g < 0.45 and b < 0.5 then
                SwordMeterDiv = meter
                return true
            end
        end
    end
    return false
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
    for _, s in ipairs(spots) do
        if s:IsA("BasePart") and HRP and (HRP.Position - s.Position).Magnitude < 25 then
            return true
        end
    end
    return false
end

-- ═══ Godmode（原脚本机制：Moves 属性 DMGTable/Damage 注入）═══
--   实证（全源可读 v6）：move:GetAttribute("DMGTable")（属性！）
--   + SetAttribute("DMGTable", "[" .. zeros .. "]")（方括号格式）
--   + SetAttribute("Damage", 0)（属性）
local function EnableGodmode()
    if S.Godmode then return end
    S.Godmode = true
    local Moves = ReplicatedStorage:FindFirstChild("Moves")
    if not Moves then Notify("Godmode", "Moves folder not found.") return end
    S._GodmodeMoves = {}
    local count, skipped = 0, 0
    for _, move in Moves:GetChildren() do
        if move:IsA("Folder") then
            local dmgt = move:GetAttribute("DMGTable")
            if dmgt and type(dmgt) == "string" then
                local parts = string.split(dmgt, ",")
                local n = #parts
                if n == 0 then
                    Notify("Godmode", ("Could not determine element count for DMGTable string on move '%s'"):format(move.Name))
                    skipped = skipped + 1
                else
                    local zeros = {}
                    for i = 1, n do zeros[i] = "0" end
                    S._GodmodeMoves[move.Name] = {
                        dmgt = move:GetAttribute("DMGTable"),
                        dmg = move:GetAttribute("Damage"),
                    }
                    move:SetAttribute("DMGTable", "[" .. table.concat(zeros, ",") .. "]")
                    move:SetAttribute("Damage", 0)
                    count = count + 1
                end
            end
        end
    end
    Notify("Godmode", ("Finished processing moves for Godmode ON. (injected=%d, skipped=%d)"):format(count, skipped))
end
local function DisableGodmode()
    S.Godmode = false
    local Moves = ReplicatedStorage:FindFirstChild("Moves")
    if Moves then
        for _, move in Moves:GetChildren() do
            if move:IsA("Folder") and S._GodmodeMoves[move.Name] then
                local saved = S._GodmodeMoves[move.Name]
                pcall(function() move:SetAttribute("DMGTable", saved.dmgt) end)
                pcall(function() move:SetAttribute("Damage", saved.dmg) end)
            end
        end
    end
    S._GodmodeMoves = {}
    Notify("Godmode", "Godmode OFF. Restored original move damage values.")
end

-- ═══ Auto Guard（原脚本机制：Terrain.DescendantAdded + 过滤 + 防重复）═══
local AutoGuard_Conn
local AutoGuard_ExclaConn
local AutoGuard_Pending = {}
local function AutoGuard_IsRelevant(desc)
    if not desc then return false end
    if desc.Name:lower():find("exclamation") then return true end
    local ok, ex = pcall(function() return desc:FindFirstChild("exclamation") end)
    if ok and ex then return true end
    local p = desc.Parent
    while p and p ~= workspace do
        if p:IsA("Model") and p:FindFirstChildOfClass("Humanoid") then return true end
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

-- ═══ Auto Launcher（原脚本机制：BattleDump 监听 + 轮询兜底）═══
--   实证（全源可读 v6）：BattleDump.ChildAdded 监听 + Heartbeat 对齐循环
local Launcher_Conn
local function EnableAutoLauncher()
    S.AutoLauncher = true
    Notify("AutoLauncher", "Feature ENABLED. Initializing part monitoring...")
    if not Launcher_Conn then
        local bd = workspace:FindFirstChild("BattleDump")
        if bd then
            Notify("AutoLauncher", "BattleDump folder found: " .. bd:GetFullName() .. ". Setting up listeners.")
            Launcher_Conn = bd.ChildAdded:Connect(function(desc)
                if not S.AutoLauncher then return end
                if desc:IsA("BasePart") then
                    task.delay(0.08, function()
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

-- ═══ 原版 UI（Rayfield—— 结构与 Flag 名对照原脚本）═══

-- ── Auto Actions Tab ──
local AutoActions = Window:CreateTab("Auto Actions")
print("[UI]", "Auto Actions Tab created.")

-- Auto Guard
local GuardSection = AutoActions:CreateSection("Auto Guard")
GuardSection:Set("Auto Guard (Attachment Method)")
AutoActions:CreateToggle({
    SectionParent = GuardSection,
    Name = "Auto Guard",
    CurrentValue = false,
    Flag = "ExclamationActionToggleV1_2_1",
    Callback = function(Value)
        if Value then EnableAutoGuard() else DisableAutoGuard() end
    end,
})
AutoActions:CreateSlider({
    SectionParent = GuardSection,
    Name = "Auto Guard Delay (seconds)",
    Suffix = "s",
    CurrentValue = 0.05,
    Increment = 0.001,
    Range = {0, 0.1},
    Flag = "ExclamationActionDelaySliderV1_2_1",
    Callback = function(Value)
        S.AutoGuardDelay = Value
        Notify("Auto Guard", "Delay set to " .. tostring(Value) .. "s")
    end,
})
AutoActions:CreateDivider()

-- Auto Sword Helper
local SwordSection = AutoActions:CreateSection("Auto Sword Helper")
SwordSection:Set("Auto Sword")
AutoActions:CreateToggle({
    SectionParent = SwordSection,
    Name = "Auto Sword",
    CurrentValue = false,
    Flag = "AutoSwordToggle",
    Callback = function(Value)
        S.AutoSword = Value
        if not Value and S._SwordHeld then SpaceUp() S._SwordHeld = false end
    end,
})
AutoActions:CreateSlider({
    SectionParent = SwordSection,
    Name = "Sword Release Delay (seconds)",
    Suffix = "s",
    CurrentValue = 0.2,
    Increment = 0.01,
    Range = {0, 1},
    Flag = "AutoSwordReleaseDelaySlider",
    Callback = function(Value) S.SwordReleaseDelay = Value end,
})
AutoActions:CreateToggle({
    SectionParent = SwordSection,
    Name = "Use Sword on Flying Enemies",
    CurrentValue = false,
    Flag = "ForceGroundEnemiesToggle",
    Callback = function(Value) S.SwordFlyingOnly = Value end,
})

-- Auto Launcher
local LauncherSection = AutoActions:CreateSection("Auto Launcher")
LauncherSection:Set("Auto Launcher")
AutoActions:CreateToggle({
    SectionParent = LauncherSection,
    Name = "Enable Auto Launcher",
    CurrentValue = false,
    Flag = "AutoLauncherToggle",
    Callback = function(Value)
        if Value then EnableAutoLauncher() else DisableAutoLauncher() end
    end,
})

-- Auto Dynamite/Slingshot
local DynSection = AutoActions:CreateSection("Auto Dynamite/Slingshot")
DynSection:Set("Auto Dynamite/Slingshot")
AutoActions:CreateToggle({
    SectionParent = DynSection,
    Name = "Enable Auto Dynamite/Slingshot",
    CurrentValue = false,
    Flag = "AutoDynamiteToggle",
    Callback = function(Value) S.AutoDynamite = Value end,
})

-- ── Auto Superball Tab ──
local SuperballTab = Window:CreateTab("Auto Superball")
print("[UI]", "Auto Superball Tab created.")

local TargetSection = SuperballTab:CreateSection("Arena Enemy Targeter")
TargetSection:Set("Arena Enemy Targeter")
local EnemyDropdown = SuperballTab:CreateDropdown({
    SectionParent = TargetSection,
    Name = "Target Enemy",
    CurrentOption = {},
    Flag = "ArenaEnemyTargetDropdown",
    MultipleOptions = false,
    Options = {"Scanning..."},
    Callback = function(Option)
        if Option and Option ~= "Scanning..." then
            for _, e in ipairs(GetEnemies()) do
                if e.Name == Option then S.ArenaTarget = e break end
            end
        end
    end,
})
SuperballTab:CreateDivider()

local SuperballSection = SuperballTab:CreateSection("Auto Superball Action")
SuperballSection:Set("Auto Superball Action")
SuperballTab:CreateToggle({
    SectionParent = SuperballSection,
    Name = "Enable Auto Superball",
    CurrentValue = false,
    Flag = "AutoSuperballToggle",
    Callback = function(Value) S.AutoSuperball = Value end,
})
SuperballTab:CreateSlider({
    SectionParent = SuperballSection,
    Name = "Activation Distance (studs)",
    Suffix = " studs",
    CurrentValue = 10,
    Increment = 1,
    Range = {0, 50},
    Flag = "AutoSuperballDistanceSlider",
    Callback = function(Value) S.SuperballDistance = Value end,
})

local LinebounceSection = SuperballTab:CreateSection("Auto Linebounce (after Superball)")
LinebounceSection:Set("Auto Linebounce (Requires Auto Superball ON)")
SuperballTab:CreateToggle({
    SectionParent = LinebounceSection,
    Name = "Enable Auto Linebounce",
    CurrentValue = false,
    Flag = "AutoLinebounceToggle",
    Callback = function(Value) S.AutoLinebounce = Value end,
})
SuperballTab:CreateSlider({
    SectionParent = LinebounceSection,
    Name = "Linebounce Delay/Interval (s)",
    Suffix = "s",
    CurrentValue = 0.2,
    Increment = 0.05,
    Range = {0.1, 1},
    Flag = "LinebounceDelaySlider",
    Callback = function(Value) S.LinebounceDelay = Value end,
})

-- ── Collectibles Tab ──
local CollectiblesTab = Window:CreateTab("Collectibles")
print("[UI]", "Collectibles TP Tab created.")

-- 传送扫描工具
local TPSelections = { item = nil, card = nil, bux = nil }
local TPMaps = { item = {}, card = {}, bux = {} }
local function ScanTP(targetName, dropdown, label)
    local items = FindDescendants(targetName)
    local names, map = { label .. "（无）" }, {}
    for _, it in ipairs(items) do
        local root = it:IsA("BasePart") and it or (it:FindFirstChild("HumanoidRootPart") or it.PrimaryPart)
        if root then
            local key = targetName .. " #" .. #names
            table.insert(names, key)
            map[key] = root
        end
    end
    pcall(function() dropdown:SetOptions(names) end)
    return map
end
local function DoTP(map, sel, label)
    local target = map and map[sel]
    if target and HRP then
        if S.TpBack then S._TpBackPos = HRP.CFrame end
        HRP.CFrame = CFrame.new(target.Position + Vector3.new(0, 5, 0))
    else
        Notify("Item TP Error", "No valid " .. label .. " selected or item disappeared.")
    end
end

local ItemSection = CollectiblesTab:CreateSection("Item Teleporter")
ItemSection:Set("Item Teleporter")
local ItemDropdown = CollectiblesTab:CreateDropdown({
    SectionParent = ItemSection,
    Name = "Select Item",
    CurrentOption = {},
    Flag = "CollectibleItemTPDropdown",
    MultipleOptions = false,
    Options = {"Scanning Items..."},
    Callback = function(Option) TPSelections.item = Option end,
})
CollectiblesTab:CreateButton({
    SectionParent = ItemSection,
    Name = "Teleport to Selected Item",
    Callback = function()
        TPMaps.item = ScanTP("Item", ItemDropdown, "Item")
        DoTP(TPMaps.item, TPSelections.item, "item")
    end,
})
CollectiblesTab:CreateDivider()

local CardSection = CollectiblesTab:CreateSection("Card Teleporter")
CardSection:Set("Card Teleporter")
local CardDropdown = CollectiblesTab:CreateDropdown({
    SectionParent = CardSection,
    Name = "Select Card",
    CurrentOption = {},
    Flag = "CollectibleCardTPDropdown",
    MultipleOptions = false,
    Options = {"Scanning Cards..."},
    Callback = function(Option) TPSelections.card = Option end,
})
CollectiblesTab:CreateButton({
    SectionParent = CardSection,
    Name = "Teleport to Selected Card",
    Callback = function()
        TPMaps.card = ScanTP("Card", CardDropdown, "Card")
        DoTP(TPMaps.card, TPSelections.card, "card")
    end,
})
CollectiblesTab:CreateDivider()

local BuxSection = CollectiblesTab:CreateSection("BUX Teleporter")
BuxSection:Set("BUX Teleporter")
local BuxDropdown = CollectiblesTab:CreateDropdown({
    SectionParent = BuxSection,
    Name = "Select BUX",
    CurrentOption = {},
    Flag = "CollectibleBuxTPDropdown",
    MultipleOptions = false,
    Options = {"Scanning BUX..."},
    Callback = function(Option) TPSelections.bux = Option end,
})
CollectiblesTab:CreateButton({
    SectionParent = BuxSection,
    Name = "Teleport to Selected BUX",
    Callback = function()
        TPMaps.bux = ScanTP("BUX", BuxDropdown, "BUX")
        DoTP(TPMaps.bux, TPSelections.bux, "BUX")
    end,
})
CollectiblesTab:CreateDivider()

local TpSection = CollectiblesTab:CreateSection("Teleport Settings")
CollectiblesTab:CreateToggle({
    SectionParent = TpSection,
    Name = "Teleport Back To Original Position",
    CurrentValue = false,
    Flag = "TPBack",
    Callback = function(Value) S.TpBack = Value end,
})
CollectiblesTab:CreateButton({
    SectionParent = TpSection,
    Name = "Return to Last Position",
    Callback = function()
        if S._TpBackPos then HRP.CFrame = S._TpBackPos end
    end,
})

-- ── Misc Tab ──
local MiscTab = Window:CreateTab("Misc")
local GeneralSection = MiscTab:CreateSection("General Mods")
MiscTab:CreateToggle({
    SectionParent = GeneralSection,
    Name = "Invincibility (Godmode)",
    CurrentValue = false,
    Flag = "GodmodeMovesDamageToggle",
    Callback = function(Value)
        if Value then EnableGodmode() else DisableGodmode() end
    end,
})
MiscTab:CreateSlider({
    SectionParent = GeneralSection,
    Name = "Speed Boost",
    Suffix = "x Multiplier",
    CurrentValue = 0,
    Increment = 0.01,
    Range = {0, 25},
    Tooltip = "Teleport-walk style speed. 0 = Off. Higher values = faster.",
    Flag = "SpeedBoostSliderFlag_Main",
    Callback = function(Value)
        S.SpeedMult = Value
        S.SpeedBoost = Value > 0
        print("[[SpeedBoost] Slider changed. New multiplier: " .. tostring(Value) .. "]")
        if Value > 0 then
            Notify("SpeedBoost", "Enabling loop with TranslateBy. Multiplier: " .. tostring(Value))
        end
    end,
})

-- ═══ 主监控循环（Heartbeat）═══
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

    if S.AutoLauncher then
        -- ★ 轮询兜底：BattleDump 内出现招式零件即发射（原脚本 Heartbeat 对齐循环等价）
        local bd = workspace:FindFirstChild("BattleDump")
        if bd and now > S._LauncherCd then
            local fired = false
            for _, part in ipairs(bd:GetChildren()) do
                if part:IsA("BasePart") and not fired then
                    fired = true
                    SpacePress()
                    S._LauncherCd = now + 0.5
                    Notify("Auto Launcher", "Fired!")
                end
            end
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
end)

Notify("Block Tales Revamp", "纯反混淆版 v10 已加载（原版 UI）")
print("[BlockTalesRevamp] 纯反混淆版 v10 loaded.")
