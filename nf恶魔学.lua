local f98570d19 = game:GetService("Players");
local d994902 = game:GetService("RunService");
local eb32c4 = game:GetService("UserInputService");
local d6cb3 = game:GetService("HttpService");
local ea266090dd = game:GetService("StarterGui");
local c8f222 = game:GetService("TweenService");
local b61920a4a = f98570d19.LocalPlayer;
if not b61920a4a then
    local fa4d3f = os.clock();
    while not b61920a4a and os.clock() - fa4d3f < 12 do
        task.wait(0.2);
        b61920a4a = f98570d19.LocalPlayer
    end;
    if not b61920a4a then
        b61920a4a = f98570d19:GetPlayers()[1]
    end
end;
if not b61920a4a then
    warn("NF: 还没拿到玩家角色，请等进到游戏里再执行一次");
    return
end;
local a75821 = {accent = Color3.fromRGB(116, 229, 244), accent2 = Color3.fromRGB(105, 168, 240), bg = Color3.fromRGB(11, 20, 33), panel = Color3.fromRGB(19, 33,
    53), line = Color3.fromRGB(58, 76, 96), text = Color3.fromRGB(238, 244, 250), sub = Color3.fromRGB(158, 173, 190), ok = Color3.fromRGB(90, 230, 179), bad = Color3.fromRGB(255,
    95, 120)};
local b21fba = {SCRIPT_NAME = "nf_demo"};
local c092a = {};
pcall(function()
    if type(getgenv) == "function" then
        local a14e542e = getgenv();
        if type(a14e542e) == "table" and type(a14e542e.NF_BRAND) == "table" then
            c092a = a14e542e.NF_BRAND
        end
    end
end);
if type(c092a) ~= "table" or next(c092a) == nil then
    c092a =(type(_G.NF_BRAND) == "table") and _G.NF_BRAND or {}
end;
local function f587ca()
    if type(getgenv) == "function" then
        local c3b0588, c1e60 = pcall(getgenv);
        if c3b0588 and type(c1e60) == "table" then
            return c1e60
        end
    end;
    return _G
end;
function nfnGet(c4bf6)
    local dc8a3730d, e749e7d3b0 = pcall(function()
        return game:HttpGet(c4bf6, true)
    end);
    if dc8a3730d and type(e749e7d3b0) == "string" and # e749e7d3b0 > 64 and not string.find(e749e7d3b0, "404: Not Found", 1, true) and not string.find(e749e7d3b0,
        "Not Found", 1, true) then
        return e749e7d3b0
    end;
    pcall(function()
        if type(notify) == "function" then
            notify("这个附加模块的源站已下线，已跳过（不影响主界面）", 5)
        end
    end);
    return "return function() end"
end;
local b729676 = {nf_sa = {ids = {"104841616983113"}, names = {"aurelio", "圣奥里"}}, nf_sd = {ids = {"136020512003847"}, names = {"san diego"}}, nf_war = {ids = {
    "4639625707"}, names = {"oil warfare"}}, nf_vio = {ids = {"93978595733734"}, names = {"violence district"}}, nf_gb = {ids = {"126884695634066", "97598239454123"}
    , names = {"grow a garden", "花园"}}, nf_cs = {ids = {"301549746", "114234929420007"}, names = {"counter", "csgo", "cs:"}}, nf_demo = {ids = {"18199615050"},
    names = {"demonology", "恶魔学"}}, nf_nico = {ids = {"10118559731", "16208246546"}, names = {"nico"}}, nf_dd = {ids = {"9413725849", "8374258816", "4782712625",
    "123485911993242"}, names = {"dark deception"}}, nf_chain = {ids = {"10204250851"}, names = {"chain"}}, nf_ink = {ids = {"99567941238278"}, names = {"ink"}},
    nf_feed = {ids = {"130055146086183", "120219252362013"}, names = {"throw food", "feed"}}, nf_egg = {ids = {"107778070777162"}, names = {"steal an egg", "偷一个蛋"}}
    , nf_wt = {ids = {"14438406081"}, names = {"wanted"}}, nf_oh = {ids = {"7239319209"}, names = {"ohio"}}, nf_rivals = {ids = {"17625359962"}, names = {"rivals"}}
    };
local function d5f7c0(dc20941f4f)
    local d03db = b729676[tostring(dc20941f4f or "")];
    if not d03db then
        return true
    end;
    local f6251 = tostring(game.PlaceId);
    for c1410cc0c, c1b835bfa4 in ipairs(d03db.ids or {}) do
        if f6251 == tostring(c1b835bfa4) then
            return true
        end
    end;
    local b3a240d38, f648a = pcall(function()
        return game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name
    end);
    if b3a240d38 and f648a then
        local eecddc = string.lower(tostring(f648a));
        for aee4f365dc, a0c93 in ipairs(d03db.names or {}) do
            if string.find(eecddc, string.lower(tostring(a0c93)), 1, true) then
                return true
            end
        end
    end;
    return false
end;
local function c13928109(fbbff51e)
    local fecb600;
    pcall(function()
        if type(gethui) == "function" then
            fecb600 = gethui()
        end
    end);
    if not fecb600 then
        fecb600 = game:GetService("CoreGui")
    end;
    local eb3e0 = Instance.new("ScreenGui");
    eb3e0.Name = "NFWrongServer";
    eb3e0.IgnoreGuiInset = true;
    eb3e0.ResetOnSpawn = false;
    eb3e0.DisplayOrder = 300;
    pcall(function() eb3e0.Parent = fecb600
    end);
    if not eb3e0.Parent then
        pcall(function() eb3e0.Parent = b61920a4a:FindFirstChild("PlayerGui")
        end)
    end;
    if not eb3e0.Parent then
        pcall(function() eb3e0:Destroy()
        end);
        return
    end;
    local df073 = Instance.new("Frame");
    df073.Size = UDim2.new(0, 320, 0, 320);
    df073.Position = UDim2.new(0.5, 0, 0.44, 0);
    df073.AnchorPoint = Vector2.new(0.5, 0.5);
    df073.BackgroundColor3 = Color3.fromRGB(10, 13, 20);
    df073.BackgroundTransparency = 0.05;
    df073.BorderSizePixel = 0;
    df073.Parent = eb3e0;
    local db0ac = Instance.new("UICorner");
    db0ac.CornerRadius = UDim.new(1, 0);
    db0ac.Parent = df073;
    local a3cc25 = Instance.new("UIStroke");
    a3cc25.Color = Color3.fromRGB(255, 176, 32);
    a3cc25.Thickness = 2;
    a3cc25.Parent = df073;
    local fdfb19 = Instance.new("TextLabel");
    fdfb19.Size = UDim2.new(1, 0, 0, 96);
    fdfb19.Position = UDim2.new(0, 0, 0, 46);
    fdfb19.BackgroundTransparency = 1;
    fdfb19.Text = "⚠";
    fdfb19.TextSize = 68;
    fdfb19.Font = Enum.Font.GothamBold;
    fdfb19.TextColor3 = Color3.fromRGB(255, 176, 32);
    fdfb19.Parent = df073;
    local b1e18982de = Instance.new("TextLabel");
    b1e18982de.Size = UDim2.new(1, 0, 0, 30);
    b1e18982de.Position = UDim2.new(0, 0, 0, 148);
    b1e18982de.BackgroundTransparency = 1;
    b1e18982de.Text = "错误代码:277";
    b1e18982de.TextSize = 22;
    b1e18982de.Font = Enum.Font.GothamBold;
    b1e18982de.TextColor3 = Color3.fromRGB(255, 196, 70);
    b1e18982de.Parent = df073;
    local f0652df = Instance.new("TextLabel");
    f0652df.Size = UDim2.new(1, - 28, 0, 28);
    f0652df.Position = UDim2.new(0, 14, 0, 184);
    f0652df.BackgroundTransparency = 1;
    f0652df.Text = "该代码不属于该服务器";
    f0652df.TextSize = 18;
    f0652df.TextWrapped = true;
    f0652df.Font = Enum.Font.GothamMedium;
    f0652df.TextColor3 = Color3.fromRGB(240, 243, 248);
    f0652df.Parent = df073;
    local ba61cbdcb = Instance.new("TextLabel");
    ba61cbdcb.Size = UDim2.new(1, - 36, 0, 44);
    ba61cbdcb.Position = UDim2.new(0, 18, 0, 214);
    ba61cbdcb.BackgroundTransparency = 1;
    ba61cbdcb.Text = "请换用当前服务器对应的加载码";
    ba61cbdcb.TextSize = 13;
    ba61cbdcb.TextWrapped = true;
    ba61cbdcb.Font = Enum.Font.GothamMedium;
    ba61cbdcb.TextColor3 = Color3.fromRGB(150, 158, 172);
    ba61cbdcb.Parent = df073;
    local fe4312 = Instance.new("TextButton");
    fe4312.Size = UDim2.new(0, 92, 0, 34);
    fe4312.Position = UDim2.new(0.5, - 46, 0, 270);
    fe4312.BackgroundColor3 = Color3.fromRGB(36, 40, 50);
    fe4312.BorderSizePixel = 0;
    fe4312.Text = "关闭";
    fe4312.TextSize = 14;
    fe4312.Font = Enum.Font.GothamMedium;
    fe4312.TextColor3 = Color3.fromRGB(230, 234, 240);
    fe4312.Parent = df073;
    local ab746 = Instance.new("UICorner");
    ab746.CornerRadius = UDim.new(0, 8);
    ab746.Parent = fe4312;
    fe4312.MouseButton1Click:Connect(function() pcall(function() eb3e0:Destroy()
        end)
    end);
    local bfadf30021 = "";
    pcall(function() bfadf30021 = tostring(game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name or "")
    end);
    pcall(function()
        local aebc9123 = game:GetService("HttpService"):JSONEncode({uid = tostring(b61920a4a.UserId), place = tostring(game.PlaceId), place_name = bfadf30021,
            script = tostring(fbbff51e or "")});
        local d8bd1 = "https://xiaodaili.top/nfapi/api/v1/game/mismatch";
        if type(syn) == "table" and syn.request then
            syn.request({Url = d8bd1, Method = "POST", Headers = {["Content-Type"] = "application/json"}, Body = aebc9123})
        elseif type(http) == "table" and http.request then
            http.request({Url = d8bd1, Method = "POST", Headers = {["Content-Type"] = "application/json"}, Body = aebc9123})
        elseif type(request) == "function" then
            request({Url = d8bd1, Method = "POST", Headers = {["Content-Type"] = "application/json"}, Body = aebc9123})
        end
    end)
end;
local cf5e21 = tostring(c092a.title or "NF");
local adbbf0c499 = tostring(c092a.author or "小代理");
local fa4d9c24c6 = c092a.welcome;
local e9c3928d = tostring(c092a.bg or "");
local b1dd70e = c092a.btn;
local e7e31baca =(type(c092a.feats) == "table") and c092a.feats or {};
local f4063783 = {"https://xiaodaili.top/nfapi/lib/windui.lua", "https://xiaodaili.top/pycard/api/v1/uilib",
    "https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua", "https://cdn.jsdelivr.net/gh/Footagesus/WindUI@main/dist/main.lua",
    "https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"};
local f27e3df9 = f4063783[1];
local de624997c = {"https://xiaodaili.top/pycard/assets/bg1.jpg", "https://xiaodaili.top/pycard/assets/bg2.jpg", "https://xiaodaili.top/pycard/assets/bg3.jpg",
    "https://xiaodaili.top/pycard/assets/bg4.jpg"};
local d87b72;
local a8ccb4;
local bc2813;
local e596ce2e;
local function f415b500(e6e92012, c6309cc87) pcall(function() ea266090dd:SetCore("SendNotification", {Title = cf5e21, Text = tostring(e6e92012), Duration = c6309cc87 or 4}
    )
    end)
end;
local cbb96 = {slow = false, fps = 60, frames = 0, t0 = os.clock(), lowAt = 0, highAt = 0};
getgenv().__NFPerf = cbb96;
getgenv().__NFSlow = false;
d994902.Heartbeat:Connect(function() cbb96.frames = cbb96.frames + 1;
    local d59fab = os.clock();
    local a9e5f = d59fab - cbb96.t0;
    if a9e5f >= 1 then
        cbb96.fps = math.floor(cbb96.frames / a9e5f);
        cbb96.frames = 0;
        cbb96.t0 = d59fab;
        if cbb96.fps < 26 then
            cbb96.lowAt = cbb96.lowAt + 1;
            if cbb96.lowAt >= 3 and not cbb96.slow then
                cbb96.slow = true;
                getgenv().__NFSlow = true;
                pcall(function() f415b500("NF：检测到卡顿，已自动降频保护", 6)
                end)
            end
        else
            cbb96.lowAt = 0
        end;
        if cbb96.fps > 42 then
            cbb96.highAt = cbb96.highAt + 1;
            if cbb96.highAt >= 5 and cbb96.slow then
                cbb96.slow = false;
                getgenv().__NFSlow = false;
                cbb96.highAt = 0;
                pcall(function() f415b500("NF：帧率恢复，已解除降频", 4)
                end)
            end
        else
            cbb96.highAt = 0
        end
    end
end);
local a96c51a = game:GetService("CoreGui");
local function c3e6281dc(b6a1e07)
    local f20cf56, e3901441, fee66adf6 = b6a1e07:ToHSV();
    if fee66adf6 < 0.18 and e3901441 < 0.6 then
        f20cf56, e3901441, fee66adf6 = 215 / 360, math.min(0.5, e3901441 + 0.24), math.max(0.02, fee66adf6 * 0.92)
    elseif e3901441 < 0.15 then
        f20cf56, e3901441 = 215 / 360, 0.09
    elseif(f20cf56 >= 346 / 360 or f20cf56 <= 4 / 360) and e3901441 > 0.35 and fee66adf6 >= 0.78 then
        f20cf56, e3901441 = 187 / 360, math.min(0.55, e3901441)
    elseif f20cf56 >= 300 / 360 and f20cf56 <= 345 / 360 then
        f20cf56, e3901441 = 187 / 360, math.min(0.85, e3901441)
    elseif f20cf56 >= 265 / 360 and f20cf56 < 300 / 360 then
        f20cf56, e3901441 = 212 / 360, math.min(0.82, e3901441)
    elseif f20cf56 >= 240 / 360 and f20cf56 < 265 / 360 then
        f20cf56, e3901441 = 212 / 360, math.min(0.8, e3901441)
    elseif f20cf56 >= 90 / 360 and f20cf56 < 175 / 360 then
        f20cf56, e3901441 = 158 / 360, math.min(0.82, e3901441)
    elseif f20cf56 >= 25 / 360 and f20cf56 < 90 / 360 then
        f20cf56, e3901441 = 38 / 360, math.min(1, e3901441 * 0.95)
    end;
    return Color3.fromHSV(f20cf56, e3901441, fee66adf6)
end;
local function eb344(f23f4e1)
    if typeof(f23f4e1) ~= "Instance" then
        return
    end;
    if f23f4e1:IsA("GuiObject") then
        pcall(function() f23f4e1.BackgroundColor3 = c3e6281dc(f23f4e1.BackgroundColor3)
        end)
    end;
    if f23f4e1:IsA("TextLabel") or f23f4e1:IsA("TextButton") or f23f4e1:IsA("TextBox") then
        pcall(function() f23f4e1.TextColor3 = c3e6281dc(f23f4e1.TextColor3);
            f23f4e1.TextStrokeColor3 = c3e6281dc(f23f4e1.TextStrokeColor3)
        end)
    end;
    if f23f4e1:IsA("TextBox") then
        pcall(function() f23f4e1.PlaceholderColor3 = c3e6281dc(f23f4e1.PlaceholderColor3)
        end)
    end;
    if f23f4e1:IsA("ImageLabel") or f23f4e1:IsA("ImageButton") then
        pcall(function() f23f4e1.ImageColor3 = c3e6281dc(f23f4e1.ImageColor3)
        end)
    end;
    if f23f4e1:IsA("UIStroke") then
        pcall(function() f23f4e1.Color = c3e6281dc(f23f4e1.Color)
        end)
    end;
    if f23f4e1:IsA("UIGradient") then
        pcall(function()
            local d5a4bc = {};
            for b4f31aa99, b7ad1913 in ipairs(f23f4e1.Color.Keypoints) do
                table.insert(d5a4bc, ColorSequenceKeypoint.new(b7ad1913.Time, c3e6281dc(b7ad1913.Value)))
            end;
            f23f4e1.Color = ColorSequence.new(d5a4bc)
        end)
    end
end;
local function efdf1(f6da7c2b3)
    if typeof(f6da7c2b3) ~= "Instance" then
        return
    end;
    for cead9996e, e95e67a71 in ipairs(f6da7c2b3:GetDescendants()) do
        eb344(e95e67a71)
    end;
    f6da7c2b3.DescendantAdded:Connect(function(e20634134) task.defer(function() eb344(e20634134)
        end)
    end)
end;
local function f0185e9(f2a07)
    local e69ca7 = {};
    local f469a, f5fb2f4 = pcall(function()
        return f2a07:GetChildren()
    end);
    if f469a then
        for fd483, d2794b1 in ipairs(f5fb2f4) do
            e69ca7[d2794b1] = true
        end
    end;
    return e69ca7
end;
local function c24a30(f1cca7a11, a0db9d)
    local cdaecf75c = {};
    local b0d27be45, f26182 = pcall(function()
        return f1cca7a11:GetChildren()
    end);
    if b0d27be45 then
        for c61f3c4db, fc97dc in ipairs(f26182) do
            if not a0db9d[fc97dc] and(fc97dc:IsA("LayerCollector") or fc97dc:IsA("GuiBase2d") or fc97dc:IsA("Folder")) then
                table.insert(cdaecf75c, fc97dc)
            end
        end
    end;
    return cdaecf75c
end;
;
function a8ccb4(d81b7, eb835)
    local ab5c49a3 = game:GetService("Players");
    local b4b54 = game:GetService("ReplicatedStorage");
    local c857f04192 = game:GetService("RunService");
    local cafedc5 = game:GetService("UserInputService");
    local cba9d0 = game:GetService("GuiService");
    local dbb4b49d95 = game:GetService("ContextActionService");
    local d285d3 = game:GetService("HttpService");
    local b04c096bf = game:GetService("Workspace");
    local d66b472b1 = ab5c49a3.LocalPlayer;
    if not d66b472b1 then
        ab5c49a3:GetPropertyChangedSignal("LocalPlayer"):Wait();
        d66b472b1 = ab5c49a3.LocalPlayer
    end;
    local function c46d96344()
        local e6c0698a;
        pcall(function()
            if type(gethui) == "function" then
                e6c0698a = gethui()
            end
        end);
        if e6c0698a then
            return e6c0698a
        end;
        pcall(function() e6c0698a = game:FindService("CoreGui")
        end);
        if e6c0698a then
            return e6c0698a
        end;
        pcall(function() e6c0698a = d66b472b1:WaitForChild("PlayerGui", 5)
        end);
        if e6c0698a then
            return e6c0698a
        end;
        pcall(function() e6c0698a = d66b472b1:FindFirstChild("PlayerGui")
        end);
        return e6c0698a
    end;
    local e6831c8 = c46d96344();
    local e01bab = b4b54:FindFirstChild("Remote");
    if not e01bab then
        pcall(function() e01bab = b4b54:WaitForChild("Remote", 3)
        end)
    end;
    local bbd13dabe6 = e01bab and e01bab:FindFirstChild("PlayerEvent");
    local ad5d7ce3 = e01bab and e01bab:FindFirstChild("PlayerFunc");
    local a2602a9fe = {["红色"] = Color3.fromRGB(255, 72, 90),["橙色"] = Color3.fromRGB(255, 150, 60),["黄色"] = Color3.fromRGB(255, 205, 90),["绿色"] = Color3.fromRGB(60,
        220, 150),["青色"] = Color3.fromRGB(0, 229, 255),["蓝色"] = Color3.fromRGB(60, 140, 255),["紫色"] = Color3.fromRGB(150, 110, 255),["粉色"] = Color3.fromRGB(255, 120,
        190),["白色"] = Color3.fromRGB(255, 255, 255),["黑色"] = Color3.fromRGB(6, 10, 18)};
    local function acaafec(ffffc42) ffffc42 = ffffc42 or 5;
        return Color3.fromHSV((tick() % ffffc42) / ffffc42, 1, 1)
    end;
    local function cdb82(e28050f1e)
        if e28050f1e == "彩虹色" then
            return acaafec()
        end;
        return a2602a9fe[e28050f1e] or Color3.fromRGB(255, 0, 0)
    end;
    local function fabd2b41f(e530d3b193) e530d3b193 = e530d3b193 or d66b472b1;
        local ecb3fea = e530d3b193.Character;
        if not ecb3fea then
            return
        end;
        local ca009f = ecb3fea:FindFirstChildOfClass("Humanoid");
        local e44b3d66d = ecb3fea:FindFirstChild("HumanoidRootPart") or ecb3fea:FindFirstChild("Torso") or ecb3fea:FindFirstChild("UpperTorso");
        if not ca009f or not e44b3d66d then
            return
        end;
        return ecb3fea, ca009f, e44b3d66d
    end;
    local function a4153(e096f2)
        local a1602c, de3e9 = fabd2b41f(e096f2);
        return de3e9 ~= nil and de3e9.Health > 0
    end;
    local function e0845d2(ddc398299)
        return ddc398299 and ddc398299.Team and ddc398299.Team.Name or "Civilian"
    end;
    local function f2097()
        local fa17057b8e, cea5b7 = fabd2b41f(d66b472b1);
        if not fa17057b8e or not cea5b7 then
            return
        end;
        local b03fc7 = fa17057b8e:FindFirstChildOfClass("Tool");
        if b03fc7 then
            return b03fc7
        end;
        local cba28c01 = d66b472b1:FindFirstChild("Backpack");
        if not cba28c01 then
            return
        end;
        for e72c3, c78bd6 in ipairs(cba28c01:GetChildren()) do
            if c78bd6:IsA("Tool") then
                cea5b7:EquipTool(c78bd6);
                task.wait(0.1);
                return fa17057b8e:FindFirstChildOfClass("Tool")
            end
        end
    end;
    if not eb835 then
        return
    end;
    local d7d271a8e = "NF_Settings.txt";
    local b6d598b = {randomBg = true, borderColor = nil, isBorderRainbow = true, borderEnabled = false};
    local function d56e6446()
        local f21c8, da92ac8748 = pcall(function()
            return readfile(d7d271a8e)
        end);
        if f21c8 and da92ac8748 then
            local a537bf, f383f5 = pcall(function()
                return d285d3:JSONDecode(da92ac8748)
            end);
            if a537bf and type(f383f5) == "table" then
                for ba016, fddeaba in pairs(f383f5) do
                    b6d598b[ba016] = fddeaba
                end
            end
        end
    end;
    local function a547449e1() pcall(function() writefile(d7d271a8e, d285d3:JSONEncode(b6d598b))
        end)
    end;
    d56e6446();
    local a597687 = {"https://xiaodaili.top/nfapi/lib/bg/m1.jpg", "https://xiaodaili.top/nfapi/lib/bg/m2.jpg", "https://xiaodaili.top/nfapi/lib/bg/m3.jpg",
        "https://xiaodaili.top/nfapi/lib/bg/m4.jpg", "https://xiaodaili.top/nfapi/lib/bg/m5.jpg", "https://xiaodaili.top/nfapi/lib/bg/m6.jpg"};
    local c527d85;
    local b30eb840;
    local db11a721;
    local fbaaa8e = false;
    local ced8bd2e54 = nil;
    local function e7dd89(a075246, ce94435ddb)
        local c0b0a6583f = c527d85 and c527d85.UIElements and c527d85.UIElements.Main;
        if not c0b0a6583f then
            return
        end;
        local e018e1 = c0b0a6583f:FindFirstChild("MainBorder");
        if not e018e1 then
            return
        end;
        local c92d85d5 = e018e1:FindFirstChild("BorderGradient");
        if not c92d85d5 then
            return
        end;
        e018e1.Enabled = b6d598b.borderEnabled;
        if db11a721 then
            db11a721:Disconnect();
            db11a721 = nil
        end;
        if ce94435ddb then
            c92d85d5.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromHex("FF0000")), ColorSequenceKeypoint.new(0.16, Color3.fromHex("F9A006")
                ), ColorSequenceKeypoint.new(0.33, Color3.fromHex("F9A006")), ColorSequenceKeypoint.new(0.5, Color3.fromHex("17E89B")), ColorSequenceKeypoint.new(0.66,
                Color3.fromHex("1979E6")), ColorSequenceKeypoint.new(0.83, Color3.fromHex("0C3D76")), ColorSequenceKeypoint.new(1, Color3.fromHex("82E1EE"))});
            db11a721 = c857f04192.Heartbeat:Connect(function()
                if c92d85d5.Parent then
                    c92d85d5.Rotation =(c92d85d5.Rotation + 1.5) % 360
                end
            end);
            b6d598b.isBorderRainbow = true;
            b6d598b.borderColor = nil
        else
            local d2cfa = a075246 or Color3.new(1, 1, 1);
            e018e1.Color = d2cfa;
            c92d85d5.Color = ColorSequence.new(d2cfa);
            c92d85d5.Rotation = 0;
            b6d598b.isBorderRainbow = false;
            b6d598b.borderColor = nil
        end;
        a547449e1()
    end;
    local a0a1e65a = {stamina = false, food = false, combatBlock = false, ghost = false, noRagdoll = false, noFallDamage = false, antiPrisonPull = false,
        autoMoney = false, infiniteAmmo = false, rapidFire = false, farmer = false, taxi = false, bus = false, autoMission = false, autoHack = false, golf = false,
        autoCuff = false};
    local ed81228;
    local a830135fb;
    local db3152274c;
    pcall(function()
        local d8535fc54 = d66b472b1:FindFirstChild("PlayerScripts") or d66b472b1:WaitForChild("PlayerScripts", 2.5);
        local f2e2f00e24 = d8535fc54 and(d8535fc54:FindFirstChild("Framework") or d8535fc54:WaitForChild("Framework", 2.5));
        if f2e2f00e24 then
            local c18c136465 = f2e2f00e24:FindFirstChild("Character");
            if c18c136465 then
                ed81228 = require(c18c136465)
            end;
            local d4ae93 = f2e2f00e24:FindFirstChild("Core");
            if d4ae93 then
                a830135fb = require(d4ae93)
            end
        end;
        local c9b01cb = f2e2f00e24:FindFirstChild("Character");
        local e3495e = c9b01cb and c9b01cb:FindFirstChild("Inventory");
        if e3495e then
            db3152274c = require(e3495e)
        end
    end);
    local function fd5ed70() c857f04192.Heartbeat:Connect(function()
            if a830135fb then
                if a0a1e65a.stamina then
                    pcall(function() a830135fb.stamina = 100
                    end)
                end;
                if a0a1e65a.food then
                    pcall(function() a830135fb.food = 100
                    end)
                end
            end;
            if a0a1e65a.infiniteAmmo then
                local b611643d8 = b04c096bf:FindFirstChild("Characters") and b04c096bf.Characters:FindFirstChild(d66b472b1.Name);
                if b611643d8 then
                    for e2078ef, c1daf9467 in ipairs(b611643d8:GetChildren()) do
                        local c335d0 = c1daf9467:FindFirstChild("Config");
                        if c335d0 then
                            local dd97946 = c335d0:FindFirstChild("Ammo");
                            local f6a8039b7e = c335d0:FindFirstChild("TotalAmmo");
                            if dd97946 then
                                dd97946.Value = math.huge
                            end;
                            if f6a8039b7e then
                                f6a8039b7e.Value = math.huge
                            end
                        end
                    end
                end
            end
        end)
    end;
    fd5ed70();
    local function bbad68()
        if not a0a1e65a.rapidFire or not getgc then
            return
        end;
        for dd027, b4199a5be in pairs(getgc(true)) do
            if type(b4199a5be) == "table" then
                if rawget(b4199a5be, "SHOOT_MODE") ~= nil then
                    rawset(b4199a5be, "SHOOT_MODE", 2)
                end;
                if rawget(b4199a5be, "RPM") ~= nil then
                    rawset(b4199a5be, "RPM", math.huge)
                end
            end
        end
    end;
    local c6b31e4;
    local function e425b228(e371a1bc) a0a1e65a.combatBlock = e371a1bc;
        if e371a1bc and not c6b31e4 and hookmetamethod and newcclosure then
            c6b31e4 = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
                local c45643735 = {...};
                local c669a643 = getnamecallmethod();
                if a0a1e65a.combatBlock and c669a643 == "FireServer" and c45643735[1] == "combatMode" then
                    return nil
                end;
                return c6b31e4(self, ...)
            end))
        end
    end;
    local dd1e769bb5 = {};
    local fd7ec5;
    local e2459;
    local c6a8e8;
    local fec4233d5;
    local a22a29addc = false;
    local accb72 = false;
    local b86602a = UDim2.new(0, 100, 0.5, - 25);
    local function e8259f1c6()
        for f92ea0, f899e91 in ipairs(dd1e769bb5) do
            pcall(function() f899e91:Disconnect()
            end)
        end;
        dd1e769bb5 = {}
    end;
    local function be560c14aa(a0c6965668, d286543fa)
        if not a0c6965668 then
            return
        end;
        pcall(function() a0c6965668:SetAttribute("Invisible", d286543fa or nil);
            for b8356e748a, fc02a65 in ipairs(a0c6965668:GetDescendants()) do
                if fc02a65:IsA("BasePart") and fc02a65.Name ~= "HumanoidRootPart" then
                    fc02a65.LocalTransparencyModifier = d286543fa and 0.55 or 0;
                    fc02a65.Material = d286543fa and Enum.Material.ForceField or Enum.Material.SmoothPlastic
                elseif fc02a65:IsA("Decal") and fc02a65.Name == "face" then
                    fc02a65.Transparency = d286543fa and 0.55 or 0
                end
            end
        end)
    end;
    local function cdc9c89()
        if not c6a8e8 then
            return
        end;
        c6a8e8.Text = a0a1e65a.ghost and "隐身: 开" or "隐身: 关";
        c6a8e8.TextColor3 = a0a1e65a.ghost and Color3.fromRGB(23, 232, 155) or Color3.fromRGB(255, 0, 0)
    end;
    local function b91f92(ab35e2d) a0a1e65a.ghost = ab35e2d;
        local fe0dba = d66b472b1.Character;
        if not fe0dba then
            return
        end;
        if ab35e2d then
            pcall(function()
                local dafdfe5 = b4b54:FindFirstChild("Stuff");
                local cdc3aaf = dafdfe5 and dafdfe5:FindFirstChild("Locations");
                local dcbea1e0 = cdc3aaf and cdc3aaf:GetChildren()[1] or nil;
                if ad5d7ce3 then
                    ad5d7ce3:InvokeServer("hideCharacterLocation", dcbea1e0)
                end
            end);
            if db3152274c and db3152274c.canEquipSlot then
                pcall(function() db3152274c.canEquipSlot(true)
                end)
            end;
            if ed81228 and ed81228.lockHumanoidState then
                pcall(function() ed81228.lockHumanoidState("ghostMode", nil)
                end)
            end;
            pcall(function() cba9d0.TouchControlsEnabled = true;
                dbb4b49d95:UnbindAction("LoadingGuiNoResetOnDeath");
                dbb4b49d95:UnbindAction("DisableCameraMovementNoResetOnDeath")
            end);
            be560c14aa(fe0dba, true);
            e8259f1c6();
            if fd7ec5 then
                fd7ec5:Disconnect()
            end;
            fd7ec5 = c857f04192.RenderStepped:Connect(function()
                if a0a1e65a.ghost and d66b472b1.Character then
                    be560c14aa(d66b472b1.Character, true)
                end
            end)
        else
            if fd7ec5 then
                fd7ec5:Disconnect();
                fd7ec5 = nil
            end;
            e8259f1c6();
            pcall(function()
                if ad5d7ce3 then
                    ad5d7ce3:InvokeServer("hideCharacterLocation", false)
                end
            end);
            be560c14aa(fe0dba, false)
        end;
        cdc9c89()
    end;
    local function e6cd6c212()
        if fec4233d5 then
            fec4233d5:Disconnect();
            fec4233d5 = nil
        end;
        if e2459 then
            e2459:Destroy();
            e2459 = nil;
            c6a8e8 = nil
        end
    end;
    local function a37310f1() e6cd6c212();
        if not accb72 then
            return
        end;
        e2459 = Instance.new("ScreenGui");
        e2459.Name = "GhostQuickSwitch";
        e2459.ResetOnSpawn = false;
        e2459.Parent = e6831c8 or c46d96344();
        c6a8e8 = Instance.new("TextButton");
        c6a8e8.Size = UDim2.new(0, 80, 0, 35);
        c6a8e8.Position = b86602a;
        c6a8e8.BackgroundColor3 = Color3.fromRGB(14, 18, 23);
        c6a8e8.BackgroundTransparency = 0.4;
        c6a8e8.BorderSizePixel = 0;
        c6a8e8.Font = Enum.Font.GothamSemibold;
        c6a8e8.TextSize = 12;
        c6a8e8.Parent = e2459;
        c6a8e8.Active = not a22a29addc;
        c6a8e8.Draggable = not a22a29addc;
        local e32494 = Instance.new("UICorner");
        e32494.CornerRadius = UDim.new(0, 8);
        e32494.Parent = c6a8e8;
        local ef317a5c4 = Instance.new("UIStroke");
        ef317a5c4.Name = "RainbowStroke";
        ef317a5c4.Thickness = 1.5;
        ef317a5c4.Parent = c6a8e8;
        cdc9c89();
        fec4233d5 = c857f04192.RenderStepped:Connect(function()
            if ef317a5c4.Parent then
                ef317a5c4.Color = acaafec(5)
            end
        end);
        c6a8e8.MouseButton1Click:Connect(function() b91f92(not a0a1e65a.ghost)
        end);
        c6a8e8:GetPropertyChangedSignal("Position"):Connect(function()
            if not a22a29addc then
                b86602a = c6a8e8.Position
            end
        end)
    end;
    local c896b;
    local bd3e7f41d;
    local c4d0b5;
    pcall(function()
        local aa2ae5a = getrawmetatable(game);
        c4d0b5 = aa2ae5a.__namecall;
        setreadonly(aa2ae5a, false);
        aa2ae5a.__namecall = newcclosure(function(self, ...)
            local fd1e410ae = {...};
            local dbc3e = getnamecallmethod();
            if a0a1e65a.noFallDamage and dbc3e == "FireServer" and tostring(self) == "PlayerEvent" and fd1e410ae[1] == "takeDamage" then
                return nil
            end;
            return c4d0b5(self, ...)
        end);
        setreadonly(aa2ae5a, true)
    end);
    local bbdc34f;
    local fc345f5;
    pcall(function()
        local b3bb0e10 = require(b4b54.Modules.Ragdoll);
        bbdc34f = b3bb0e10.activate;
        fc345f5 = b3bb0e10.activateServer;
        b3bb0e10.activate = function(e1c070bd8, dfcea9f8d, e3e5bc4, ...)
            if a0a1e65a.noRagdoll and dfcea9f8d then
                return
            end;
            return bbdc34f(e1c070bd8, dfcea9f8d, e3e5bc4, ...)
        end;
        if fc345f5 then
            b3bb0e10.activateServer = function(f4cf141ed, ecfbc4f1, f26893, ...)
                if a0a1e65a.noRagdoll and ecfbc4f1 then
                    return
                end;
                return fc345f5(f4cf141ed, ecfbc4f1, f26893, ...)
            end
        end
    end);
    local function d49f8e(fd065c63) a0a1e65a.antiPrisonPull = fd065c63;
        pcall(function()
            local e1009fbf50 = require(b4b54.Modules.Algorithms);
            if fd065c63 and not c896b then
                c896b = e1009fbf50.charPivotTo;
                e1009fbf50.charPivotTo = function()
                    return nil
                end
            elseif not fd065c63 and c896b then
                e1009fbf50.charPivotTo = c896b;
                c896b = nil
            end
        end);
        pcall(function()
            if not a830135fb then
                return
            end;
            if fd065c63 and not bd3e7f41d then
                bd3e7f41d = a830135fb.notify;
                a830135fb.notify = function(e0fce4f00)
                    if e0fce4f00 and e0fce4f00.message and string.find(e0fce4f00.message, "You can't leave prison yet") then
                        return nil
                    end;
                    return bd3e7f41d(e0fce4f00)
                end
            elseif not fd065c63 and bd3e7f41d then
                a830135fb.notify = bd3e7f41d;
                bd3e7f41d = nil
            end
        end)
    end;
    local function c6f9b2(be0dbd50)
        if not be0dbd50 or not be0dbd50.Parent then
            return
        end;
        local d5af6 = be0dbd50.Parent;
        if d5af6:IsA("BasePart") then
            return d5af6.Position
        end;
        if d5af6:IsA("Attachment") then
            return d5af6.WorldPosition
        end;
        if d5af6:IsA("Model") then
            local ae1a4 = d5af6.PrimaryPart or d5af6:FindFirstChildWhichIsA("BasePart");
            if ae1a4 then
                return ae1a4.Position
            end
        end
    end;
    local function a546a4(da556)
        if not da556 then
            return
        end;
        pcall(function()
            if fireproximityprompt then
                fireproximityprompt(da556, 0)
            else
                da556.HoldDuration = 0;
                da556:InputHoldBegin();
                task.wait(0.1);
                da556:InputHoldEnd()
            end
        end)
    end;
    local function f78875b7e8(ec031407)
        local c1b7e7a98, b9e42, c71728ae = fabd2b41f(d66b472b1);
        if not c1b7e7a98 or not c71728ae or not ec031407 then
            return
        end;
        local cfaa463d = CFrame.new(ec031407 + Vector3.new(0, 3, 0));
        c1b7e7a98:PivotTo(cfaa463d);
        pcall(function()
            if bbd13dabe6 then
                local f668a5b36 =((c1b7e7a98:GetAttribute("CharPivotToId") or 0) + 1) % 100;
                c1b7e7a98:SetAttribute("CharPivotToId", f668a5b36);
                bbd13dabe6:FireServer("charPivotTo", cfaa463d, c1b7e7a98, f668a5b36)
            end
        end)
    end;
    local function acc205ae9() task.spawn(function()
            while true do
                if a0a1e65a.autoMoney then
                    local b6fba647a3, d11af561b, c5246 = fabd2b41f(d66b472b1);
                    if c5246 then
                        local fc49411, f76b9e2;
                        for e85c9, dcbc6623 in ipairs(b04c096bf:GetDescendants()) do
                            if dcbc6623:IsA("ProximityPrompt") and(dcbc6623.Name == "CashDrop" or dcbc6623.Name == "GetItem") then
                                local bbfd372f1e = c6f9b2(dcbc6623);
                                if bbfd372f1e then
                                    local fe9a36cf0 =(c5246.Position - bbfd372f1e).Magnitude;
                                    if not f76b9e2 or fe9a36cf0 < f76b9e2 then
                                        f76b9e2 = fe9a36cf0;
                                        fc49411 = dcbc6623
                                    end
                                end
                            end
                        end;
                        if fc49411 and f76b9e2 and f76b9e2 < 60 then
                            if f76b9e2 > 8 then
                                f78875b7e8(c6f9b2(fc49411));
                                task.wait(0.3)
                            end;
                            a546a4(fc49411)
                        end
                    end
                end;
                task.wait(0.3)
            end
        end)
    end;
    acc205ae9();
    local def3f97297 = {missionInterval = 2, priorityHighReward = false, taxiSafe = false, taxiDelayMode = "随机时间", taxiOrigin = nil};
    local function d41a2d3df()
        if not getgc then
            return
        end;
        for b9f1015bca, ffd7b in pairs(getgc(true)) do
            if type(ffd7b) == "table" and rawget(ffd7b, "teamJobs") then
                return ffd7b.teamJobs
            end
        end
    end;
    local function a3176bb08d()
        if d66b472b1:GetAttribute("Mission") then
            return true
        end;
        local e4fb9d5123 = d41a2d3df();
        if e4fb9d5123 then
            for f665e0f, d850533f in pairs(e4fb9d5123) do
                if d850533f.joined then
                    return true
                end
            end
        end;
        return false
    end;
    local function a24f68690b()
        local b5f80f4d = d41a2d3df();
        if not b5f80f4d then
            return
        end;
        local f85a0ce, a4fba266 = nil, - math.huge;
        for af701386, da9527b118 in pairs(b5f80f4d) do
            if not da9527b118.joined then
                if not def3f97297.priorityHighReward then
                    return af701386
                end;
                local f96edbda =(da9527b118.profitability or 1) * 1000000 +(da9527b118.reward or 0);
                if f96edbda > a4fba266 then
                    a4fba266 = f96edbda;
                    f85a0ce = af701386
                end
            end
        end;
        return f85a0ce
    end;
    local function d1a3f() task.spawn(function()
            while true do
                if a0a1e65a.autoMission and ad5d7ce3 and not a3176bb08d() then
                    local ebd6e0f = a24f68690b();
                    if ebd6e0f then
                        pcall(function() ad5d7ce3:InvokeServer("talkToMission", tostring(ebd6e0f) .. "join")
                        end)
                    end
                end;
                task.wait(def3f97297.missionInterval)
            end
        end)
    end;
    d1a3f();
    local function e34f411b9()
        local b9b57fd3 = b4b54:FindFirstChild("Gameplay");
        local ec1232 = b9b57fd3 and b9b57fd3:FindFirstChild("Missions");
        local b0c3e9d2a = ec1232 and ec1232:FindFirstChild("Active");
        if b0c3e9d2a then
            for d1d06, ac657b24 in ipairs(b0c3e9d2a:GetChildren()) do
                if ac657b24.Name:find("^Farmer") then
                    for ed89588cf6, bf3acf78 in ipairs({"DropOff", "Target", "Goal"}) do
                        local a6a29fe44 = ac657b24:FindFirstChild(bf3acf78);
                        if a6a29fe44 and a6a29fe44:IsA("BasePart") then
                            return a6a29fe44.Position
                        end;
                        if a6a29fe44 and a6a29fe44:IsA("ObjectValue") and a6a29fe44.Value and a6a29fe44.Value:IsA("BasePart") then
                            return a6a29fe44.Value.Position
                        end
                    end
                end
            end
        end
    end;
    local function bebd0() task.spawn(function()
            while true do
                if a0a1e65a.farmer then
                    local d83c68 = e34f411b9();
                    if d83c68 then
                        f78875b7e8(d83c68);
                        task.wait(0.4)
                    end;
                    local ee6aed1ea0, b5a1ab4cb, a25380ca19 = fabd2b41f(d66b472b1);
                    if a25380ca19 then
                        local a050454366, ff8b63;
                        for ab344d, ba6b9 in ipairs(b04c096bf:GetDescendants()) do
                            if ba6b9:IsA("ProximityPrompt") and ba6b9.ActionText == "Pick Up" then
                                local d7f07d031e = c6f9b2(ba6b9);
                                if d7f07d031e then
                                    local c799bfac =(a25380ca19.Position - d7f07d031e).Magnitude;
                                    if not ff8b63 or c799bfac < ff8b63 then
                                        ff8b63, a050454366 = c799bfac, ba6b9
                                    end
                                end
                            end
                        end;
                        if a050454366 then
                            a546a4(a050454366)
                        end
                    end
                end;
                task.wait(0.3)
            end
        end)
    end;
    bebd0();
    local function c61dc8e39f() task.spawn(function()
            local a6d74de;
            while true do
                if a0a1e65a.taxi then
                    local bc3177bc1 = b04c096bf:FindFirstChild("Gameplay");
                    bc3177bc1 = bc3177bc1 and bc3177bc1:FindFirstChild("Entities");
                    bc3177bc1 = bc3177bc1 and bc3177bc1:FindFirstChild("ClientContent");
                    if bc3177bc1 and bc3177bc1:IsA("Model") then
                        local aaa6494 = bc3177bc1.PrimaryPart or bc3177bc1:FindFirstChildWhichIsA("BasePart");
                        local fbea297b2, b2c4a91, a08eded5fd = fabd2b41f(d66b472b1);
                        if aaa6494 and a08eded5fd then
                            local b5aa7ea84 = aaa6494.Position;
                            local e804b = a6d74de == nil or(b5aa7ea84 - a6d74de).Magnitude > 5;
                            if e804b then
                                a6d74de = b5aa7ea84;
                                if def3f97297.taxiSafe and def3f97297.taxiOrigin then
                                    a08eded5fd.CFrame = CFrame.new(def3f97297.taxiOrigin);
                                    local d2e42ac7c8 =(def3f97297.taxiOrigin - b5aa7ea84).Magnitude;
                                    local dbdda8869a;
                                    if def3f97297.taxiDelayMode == "距离测算" then
                                        local fe40ada58 = math.clamp(d2e42ac7c8, 2000, 6000);
                                        dbdda8869a = math.clamp(15 +(fe40ada58 - 2000) / 4000 * 30 +(math.random() * 2 - 1), 15, 45)
                                    else
                                        dbdda8869a = d2e42ac7c8 > 2000 and math.random(15, 45) or 15
                                    end;
                                    task.wait(dbdda8869a)
                                end;
                                a08eded5fd.CFrame = CFrame.new(b5aa7ea84)
                            end
                        end
                    end
                end;
                task.wait(0.5)
            end
        end)
    end;
    c61dc8e39f();
    local function cb97b03()
        local ea767 = b04c096bf:FindFirstChild("Gameplay");
        local bc64f = ea767 and ea767:FindFirstChild("Entities");
        local a3c634ae2c = bc64f and bc64f:FindFirstChild("ClientContent");
        local a5cb0e0f1 = a3c634ae2c and a3c634ae2c:GetChildren()[1];
        return a5cb0e0f1 and a5cb0e0f1:FindFirstChild("Area")
    end;
    local function fb578d722() task.spawn(function()
            while true do
                if a0a1e65a.bus then
                    local b82d3 = cb97b03();
                    local f30941, e8f88b, ad097f2d0a = fabd2b41f(d66b472b1);
                    if b82d3 and e8f88b and ad097f2d0a then
                        local c0aa699a53 = e8f88b.SeatPart;
                        if c0aa699a53 then
                            local dd3f8b0c6 =((b82d3.CFrame * CFrame.new(17.5, 3, 6.5)) * CFrame.Angles(0, math.rad(270), 0)) * ad097f2d0a.CFrame:ToObjectSpace(c0aa699a53.CFrame)
                                ;
                            c0aa699a53.CFrame = dd3f8b0c6;
                            c0aa699a53.AssemblyLinearVelocity = Vector3.zero;
                            c0aa699a53.AssemblyAngularVelocity = Vector3.zero;
                            task.wait(0.1);
                            e8f88b.Sit = false
                        else
                            ad097f2d0a.CFrame =(b82d3.CFrame * CFrame.new(17.5, 3, 6.5)) * CFrame.Angles(0, math.rad(270), 0)
                        end;
                        task.wait(5)
                    end
                end;
                task.wait(1)
            end
        end)
    end;
    fb578d722();
    local fe3d5f = {};
    local function d99981() task.spawn(function()
            local function c534c52702(daf52916c)
                local dbbfc685c = b04c096bf;
                for ef3e4, d1eeb in ipairs(daf52916c) do
                    dbbfc685c = dbbfc685c and dbbfc685c:FindFirstChild(d1eeb);
                    if not dbbfc685c then
                        return
                    end
                end;
                return dbbfc685c
            end;
            while true do
                if a0a1e65a.golf and ad5d7ce3 then
                    pcall(function() ad5d7ce3:InvokeServer("miniGolf", "createLobby");
                        task.wait(0.1);
                        ad5d7ce3:InvokeServer("miniGolf", "setLobbyBid", {bid = 500});
                        task.wait(0.1);
                        ad5d7ce3:InvokeServer("miniGolf", "setLobbyReady");
                        task.wait(4);
                        ad5d7ce3:InvokeServer("miniGolf", "shot");
                        task.wait(0.5);
                        local c4104 = c534c52702({"Gameplay", "Entities", "Content", d66b472b1.Name});
                        local af740e21c = c534c52702({"Gameplay", "Entities", "Content", "_Flag", "FlagPole", "Part"});
                        if c4104 and af740e21c and c4104:IsA("BasePart") then
                            c4104.Position = af740e21c.Position
                        end
                    end)
                end;
                task.wait(a0a1e65a.golf and 5 or 1)
            end
        end)
    end;
    d99981();
    local b4d24a0bd = {auraEnabled = false, auraRange = 50, auraDamage = 5, auraInterval = 0.05, auraOnlyPolice = false, auraOnlyCivilian = false,
        auraCombatCheck = false, bulletEnabled = false, bulletFov = 360, bulletDistance = 300, bulletPart = "Head", bulletShowFov = true, bulletColor = "红色",
        bulletCombatCheck = false, bulletOnlyPolice = false, bulletOnlyCivilian = false};
    local function da01964b55(b8f5e, a5c4b7c1c3, ffed7b41c)
        if not b8f5e or b8f5e == d66b472b1 then
            return false
        end;
        if a5c4b7c1c3 then
            return b8f5e.Team and b8f5e.Team.Name == "Police"
        end;
        if ffed7b41c then
            return b8f5e.Team and b8f5e.Team.Name == "Civilian"
        end;
        return true
    end;
    local function e92b3d2f(df8be2f3, f3fe622)
        if not f3fe622 then
            return true
        end;
        return df8be2f3:GetAttribute("CombatMode") == true or df8be2f3:GetAttribute("Pursuit") == true
    end;
    local b557b = 0;
    c857f04192.Heartbeat:Connect(function()
        if not b4d24a0bd.auraEnabled or not bbd13dabe6 then
            return
        end;
        local bd5d296 = tick();
        if bd5d296 - b557b < b4d24a0bd.auraInterval then
            return
        end;
        local e5e83, f4906953db, fcc80cb3 = fabd2b41f(d66b472b1);
        if not fcc80cb3 then
            return
        end;
        local a96c7, faf76bc230;
        for ae037bd58, f743e9c479 in ipairs(ab5c49a3:GetPlayers()) do
            if da01964b55(f743e9c479, b4d24a0bd.auraOnlyPolice, b4d24a0bd.auraOnlyCivilian) and a4153(f743e9c479) and e92b3d2f(f743e9c479, b4d24a0bd.auraCombatCheck)
                then
                local da2aa, bda6b, d7d910ffe3 = fabd2b41f(f743e9c479);
                if d7d910ffe3 then
                    local fce00 =(d7d910ffe3.Position - fcc80cb3.Position).Magnitude;
                    if fce00 <= b4d24a0bd.auraRange and(not faf76bc230 or fce00 < faf76bc230) then
                        faf76bc230 = fce00;
                        a96c7 = f743e9c479
                    end
                end
            end
        end;
        if a96c7 then
            local d04736f576, dc4b43, e0bce20 = fabd2b41f(a96c7);
            local d1babcb = fcc80cb3.Position;
            pcall(function() bbd13dabe6:FireServer("damage", {bodyParts = {{"Head", 1}}, shotCode = {d1babcb,(e0bce20.Position - d1babcb).Unit}, pos = e0bce20.Position,
                target = a96c7, damageFactor = b4d24a0bd.auraDamage, bulletProofTool = false})
            end);
            b557b = bd5d296
        end
    end);
    local bbaf3 = Drawing.new("Circle");
    bbaf3.Filled = false;
    bbaf3.NumSides = 64;
    bbaf3.Visible = false;
    local function f4d18()
        local a46f8bf3 = b04c096bf.CurrentCamera;
        if not a46f8bf3 then
            return
        end;
        local d244311aa = Vector2.new(a46f8bf3.ViewportSize.X / 2, a46f8bf3.ViewportSize.Y / 2);
        local ccf70, a28f99ae = nil, b4d24a0bd.bulletFov;
        for f52928d9, d2040a in ipairs(ab5c49a3:GetPlayers()) do
            if da01964b55(d2040a, b4d24a0bd.bulletOnlyPolice, b4d24a0bd.bulletOnlyCivilian) and a4153(d2040a) and e92b3d2f(d2040a, b4d24a0bd.bulletCombatCheck)
                then
                local c059163 = d2040a.Character;
                local dd82d6 = c059163 and(c059163:FindFirstChild(b4d24a0bd.bulletPart) or c059163:FindFirstChild("HumanoidRootPart"));
                if dd82d6 then
                    local d67a26ed =(dd82d6.Position - a46f8bf3.CFrame.Position).Magnitude;
                    if d67a26ed <= b4d24a0bd.bulletDistance then
                        local ff4ccbfc, d757c26764 = a46f8bf3:WorldToScreenPoint(dd82d6.Position);
                        if d757c26764 and ff4ccbfc.Z > 0 then
                            local f15411d =(Vector2.new(ff4ccbfc.X, ff4ccbfc.Y) - d244311aa).Magnitude;
                            if f15411d < a28f99ae then
                                a28f99ae = f15411d;
                                ccf70 = dd82d6.Position
                            end
                        end
                    end
                end
            end
        end;
        return ccf70
    end;
    pcall(function()
        local f4abe = b04c096bf.Raycast;
        hookfunction(b04c096bf.Raycast, function(self, fc84c518, f7a4093743, e3e42bd)
            if b4d24a0bd.bulletEnabled and fc84c518 and f7a4093743 then
                local e7a06, ff6abe9c1, d956397b82 = fabd2b41f(d66b472b1);
                if d956397b82 and(fc84c518 - d956397b82.Position).Magnitude < 15 then
                    local f8fdcf9222 = f4d18();
                    if f8fdcf9222 then
                        f7a4093743 =(f8fdcf9222 - fc84c518).Unit * f7a4093743.Magnitude
                    end
                end
            end;
            return f4abe(self, fc84c518, f7a4093743, e3e42bd)
        end)
    end);
    c857f04192.RenderStepped:Connect(function()
        local a5a53a0c = b04c096bf.CurrentCamera;
        if not a5a53a0c then
            return
        end;
        bbaf3.Position = Vector2.new(a5a53a0c.ViewportSize.X / 2, a5a53a0c.ViewportSize.Y / 2);
        bbaf3.Radius = b4d24a0bd.bulletFov;
        bbaf3.Thickness = 2;
        bbaf3.Color = cdb82(b4d24a0bd.bulletColor);
        bbaf3.Visible = b4d24a0bd.bulletEnabled and b4d24a0bd.bulletShowFov
    end);
    local f4e8396 = {enabled = false, prediction = false, teamCheck = false, wallCheck = false, showFov = false, showCrosshair = false, showTracer = false,
        friendCheck = false, onlyPolice = false, onlyCivilian = false, combatCheck = false, fov = 50, smoothness = 1, targetMode = "准心最近", targetPart = "头", color = "红色",
        fovThickness = 2};
    local e5fe99aca7 = Drawing.new("Circle");
    e5fe99aca7.Filled = false;
    e5fe99aca7.NumSides = 64;
    local e74b45c = Drawing.new("Line");
    local c47d7305 = {Top = Drawing.new("Line"), Bottom = Drawing.new("Line"), Left = Drawing.new("Line"), Right = Drawing.new("Line"), Center = Drawing.new("Line")
        };
    for b8c7c1c, fe87a in pairs(c47d7305) do
        fe87a.Thickness = 2;
        fe87a.Visible = false
    end;
    local ba00530 = {["头"] = {"Head"},["胸"] = {"UpperTorso", "Torso"},["左手"] = {"LeftHand", "Left Arm"},["右手"] = {"RightHand", "Right Arm"},["左腿"] = {"LeftFoot",
        "Left Leg"},["右腿"] = {"RightFoot", "Right Leg"}};
    local function c64a75(b10050a2a)
        for fc4b4427, e5a4b in ipairs(ba00530[f4e8396.targetPart] or {"Head"}) do
            local b2480a8 = b10050a2a:FindFirstChild(e5a4b);
            if b2480a8 then
                return b2480a8
            end
        end;
        return b10050a2a:FindFirstChild("HumanoidRootPart")
    end;
    local function b365da041(dc7ecf)
        if not f4e8396.wallCheck then
            return true
        end;
        local bfdcc32a = b04c096bf.CurrentCamera;
        local c7c40f = RaycastParams.new();
        c7c40f.FilterDescendantsInstances = {d66b472b1.Character, bfdcc32a};
        c7c40f.FilterType = Enum.RaycastFilterType.Exclude;
        c7c40f.IgnoreWater = true;
        local d4a5651946 = b04c096bf:Raycast(bfdcc32a.CFrame.Position, dc7ecf.Position - bfdcc32a.CFrame.Position, c7c40f);
        return not d4a5651946 or d4a5651946.Instance:IsDescendantOf(dc7ecf.Parent)
    end;
    local function e08747930e()
        local fdf3e6ef7 = b04c096bf.CurrentCamera;
        if not fdf3e6ef7 then
            return
        end;
        local dcdec2a = Vector2.new(fdf3e6ef7.ViewportSize.X / 2, fdf3e6ef7.ViewportSize.Y / 2);
        local dd3ab11555, f8a4bb0;
        for d6ea4, df49749bec in ipairs(ab5c49a3:GetPlayers()) do
            if df49749bec ~= d66b472b1 and a4153(df49749bec) and da01964b55(df49749bec, f4e8396.onlyPolice, f4e8396.onlyCivilian) and e92b3d2f(df49749bec,
                f4e8396.combatCheck) then
                if f4e8396.teamCheck and d66b472b1.Team and df49749bec.Team == d66b472b1.Team then
                    continue
                end;
                if f4e8396.friendCheck then
                    local f3bc1, d4ccd037eb = pcall(function()
                        return d66b472b1:IsFriendsWith(df49749bec.UserId)
                    end);
                    if f3bc1 and d4ccd037eb then
                        continue
                    end
                end;
                local dba6b9402 = df49749bec.Character;
                local f3f5addca = dba6b9402 and c64a75(dba6b9402);
                local fe7f16, ed7acb38a, c13c6 = fabd2b41f(df49749bec);
                if f3f5addca and ed7acb38a and c13c6 and b365da041(f3f5addca) then
                    local b427ca, e1e25c8a5c = fdf3e6ef7:WorldToViewportPoint(f3f5addca.Position);
                    if e1e25c8a5c then
                        local ad537e23e =(Vector2.new(b427ca.X, b427ca.Y) - dcdec2a).Magnitude;
                        if ad537e23e <= f4e8396.fov then
                            local b5c35c6;
                            if f4e8396.targetMode == "距离最近" then
                                local bc9a958e8, e130b6ca7, f9e6943e07 = fabd2b41f(d66b472b1);
                                b5c35c6 = f9e6943e07 and(f9e6943e07.Position - c13c6.Position).Magnitude or math.huge
                            elseif f4e8396.targetMode == "血量最低" then
                                b5c35c6 = ed7acb38a.Health
                            else
                                b5c35c6 = ad537e23e
                            end;
                            if not f8a4bb0 or b5c35c6 < f8a4bb0 then
                                f8a4bb0 = b5c35c6;
                                dd3ab11555 = {player = df49749bec, part = f3f5addca, screen = b427ca}
                            end
                        end
                    end
                end
            end
        end;
        return dd3ab11555
    end;
    c857f04192.RenderStepped:Connect(function(e54d00)
        local a18c3 = b04c096bf.CurrentCamera;
        if not a18c3 then
            return
        end;
        local efdcd0cc = Vector2.new(a18c3.ViewportSize.X / 2, a18c3.ViewportSize.Y / 2);
        local dc65a3eb = cdb82(f4e8396.color);
        e5fe99aca7.Position = efdcd0cc;
        e5fe99aca7.Radius = f4e8396.fov;
        e5fe99aca7.Thickness = f4e8396.fovThickness;
        e5fe99aca7.Color = dc65a3eb;
        e5fe99aca7.Visible = f4e8396.enabled and f4e8396.showFov;
        local a0663112, f7f22 = 5, 15;
        c47d7305.Top.From = Vector2.new(efdcd0cc.X, efdcd0cc.Y - a0663112);
        c47d7305.Top.To = Vector2.new(efdcd0cc.X, efdcd0cc.Y - a0663112 - f7f22);
        c47d7305.Bottom.From = Vector2.new(efdcd0cc.X, efdcd0cc.Y + a0663112);
        c47d7305.Bottom.To = Vector2.new(efdcd0cc.X, efdcd0cc.Y + a0663112 + f7f22);
        c47d7305.Left.From = Vector2.new(efdcd0cc.X - a0663112, efdcd0cc.Y);
        c47d7305.Left.To = Vector2.new(efdcd0cc.X - a0663112 - f7f22, efdcd0cc.Y);
        c47d7305.Right.From = Vector2.new(efdcd0cc.X + a0663112, efdcd0cc.Y);
        c47d7305.Right.To = Vector2.new(efdcd0cc.X + a0663112 + f7f22, efdcd0cc.Y);
        c47d7305.Center.From = Vector2.new(efdcd0cc.X - 2, efdcd0cc.Y);
        c47d7305.Center.To = Vector2.new(efdcd0cc.X + 2, efdcd0cc.Y);
        for f2dab, c1e0e31 in pairs(c47d7305) do
            c1e0e31.Color = dc65a3eb;
            c1e0e31.Visible = f4e8396.showCrosshair
        end;
        e74b45c.Visible = false;
        if f4e8396.enabled then
            local d51871d = e08747930e();
            if d51871d then
                if f4e8396.showTracer then
                    e74b45c.From = efdcd0cc;
                    e74b45c.To = Vector2.new(d51871d.screen.X, d51871d.screen.Y);
                    e74b45c.Color = dc65a3eb;
                    e74b45c.Thickness = 2;
                    e74b45c.Transparency = 0.5;
                    e74b45c.Visible = true
                end;
                local df65bbfc = d51871d.part.Position;
                if f4e8396.prediction then
                    df65bbfc = df65bbfc + d51871d.part.AssemblyLinearVelocity * e54d00 * 1.5
                end;
                local aec24 = CFrame.new(a18c3.CFrame.Position, df65bbfc);
                a18c3.CFrame = f4e8396.smoothness >= 1 and aec24 or a18c3.CFrame:Lerp(aec24, f4e8396.smoothness)
            end
        end
    end);
    local e06756c = {enabled = false, range = 150, interval = 0.05, bodyPart = "Head", jobCheck = false, wallCheck = false, aliveCheck = false, combatCheck = false,
        policeLock = false, civilianLock = false, beam = false};
    local bb967f2696 = {["头部"] = "Head",["躯干"] = "Torso",["左臂"] = "LeftArm",["右臂"] = "RightArm",["左腿"] = "LeftLeg",["右腿"] = "RightLeg"};
    local function e922b(c5647e, c52734fb)
        local acd4cd14 = Instance.new("Part");
        local b4422102d2 = Instance.new("Part");
        for ceffd8f93a, fbc84 in ipairs({acd4cd14, b4422102d2}) do
            fbc84.Anchored = true;
            fbc84.CanCollide = false;
            fbc84.Transparency = 1;
            fbc84.Size = Vector3.new(0.1, 0.1, 0.1);
            fbc84.Parent = b04c096bf
        end;
        acd4cd14.Position = c5647e;
        b4422102d2.Position = c52734fb;
        local e14aab1 = Instance.new("Attachment", acd4cd14);
        local e4d3b193 = Instance.new("Attachment", b4422102d2);
        local f32553 = Instance.new("Beam", acd4cd14);
        f32553.Attachment0 = e14aab1;
        f32553.Attachment1 = e4d3b193;
        f32553.Width0 = 0.15;
        f32553.Width1 = 0.15;
        f32553.Color = ColorSequence.new(Color3.fromRGB(180, 200, 255));
        task.delay(0.8, function() pcall(function() acd4cd14:Destroy();
                b4422102d2:Destroy()
            end)
        end)
    end;
    task.spawn(function()
        while true do
            if e06756c.enabled and bbd13dabe6 then
                local abea2c5, cd17eb9, b4200c7 = fabd2b41f(d66b472b1);
                if b4200c7 then
                    f2097();
                    local d6c806fe1a = b4200c7.Position;
                    local aa98db5 = e0845d2(d66b472b1);
                    for d2dd3, fba5b2 in ipairs(ab5c49a3:GetPlayers()) do
                        if fba5b2 ~= d66b472b1 and da01964b55(fba5b2, e06756c.policeLock, e06756c.civilianLock) and e92b3d2f(fba5b2, e06756c.combatCheck) then
                            local d4fcc, f36d8f3c, a81bd973 = fabd2b41f(fba5b2);
                            if d4fcc and f36d8f3c and a81bd973 and(not e06756c.aliveCheck or f36d8f3c.Health > 0) then
                                if e06756c.jobCheck and e0845d2(fba5b2) == aa98db5 then
                                    continue
                                end;
                                if(a81bd973.Position - d6c806fe1a).Magnitude <= e06756c.range then
                                    if e06756c.wallCheck then
                                        local a1a0aa = RaycastParams.new();
                                        a1a0aa.FilterDescendantsInstances = {d66b472b1.Character, b04c096bf.CurrentCamera};
                                        a1a0aa.FilterType = Enum.RaycastFilterType.Exclude;
                                        local cee2d6b0a1 = b04c096bf:Raycast(b04c096bf.CurrentCamera.CFrame.Position, a81bd973.Position - b04c096bf.CurrentCamera.CFrame.Position,
                                            a1a0aa);
                                        if cee2d6b0a1 and not cee2d6b0a1.Instance:IsDescendantOf(d4fcc) then
                                            continue
                                        end
                                    end;
                                    pcall(function() bbd13dabe6:FireServer("damage", {bodyParts = {{e06756c.bodyPart, 1}}, shotCode = {d6c806fe1a,(a81bd973.Position - d6c806fe1a)
                                        .Unit}, pos = a81bd973.Position, target = fba5b2, damageFactor = 1.5, bulletProofTool = false});
                                        if e06756c.beam then
                                            e922b(d6c806fe1a, a81bd973.Position)
                                        end
                                    end)
                                end
                            end
                        end
                    end
                end
            end;
            task.wait(e06756c.interval)
        end
    end);
    local d2142e13c = {active = false, size = 10, transparency = 0.7, teamCheck = false, color = "红色", material = "Neon", rainbow = false, checkCorpses = false,
        outline = false, collision = false, glow = false, pulse = false, affectNPC = false};
    local ac21d7 = {};
    local function ad86892(de374)
        local a36243d4 = de374 and de374:FindFirstChild("HumanoidRootPart");
        if not a36243d4 then
            return
        end;
        local c54eb2aa9 = ac21d7[a36243d4];
        if c54eb2aa9 then
            a36243d4.Size = c54eb2aa9.Size;
            a36243d4.Transparency = c54eb2aa9.Transparency;
            a36243d4.Material = c54eb2aa9.Material;
            a36243d4.CanCollide = c54eb2aa9.CanCollide;
            a36243d4.Color = c54eb2aa9.Color
        end;
        local e75ba1d1 = a36243d4:FindFirstChild("NF_HitboxHighlight");
        if e75ba1d1 then
            e75ba1d1:Destroy()
        end;
        local f30ad886 = a36243d4:FindFirstChild("NF_HitboxLight");
        if f30ad886 then
            f30ad886:Destroy()
        end
    end;
    local function a94703ad5(d4594333e8)
        local fb13197d0f = d4594333e8 and d4594333e8:FindFirstChild("HumanoidRootPart");
        if not fb13197d0f then
            return
        end;
        if not ac21d7[fb13197d0f] then
            ac21d7[fb13197d0f] = {Size = fb13197d0f.Size, Transparency = fb13197d0f.Transparency, Material = fb13197d0f.Material, CanCollide = fb13197d0f.CanCollide,
                Color = fb13197d0f.Color}
        end;
        if not d2142e13c.active then
            ad86892(d4594333e8);
            return
        end;
        local ab3eca70 = d4594333e8:FindFirstChildOfClass("Humanoid");
        if d2142e13c.checkCorpses and ab3eca70 and ab3eca70.Health <= 0 then
            ad86892(d4594333e8);
            return
        end;
        local b59bd9 = d2142e13c.size;
        if d2142e13c.pulse then
            b59bd9 = b59bd9 *(math.sin(tick() * 2) * 0.2 + 1)
        end;
        fb13197d0f.Size = Vector3.new(b59bd9, b59bd9, b59bd9);
        fb13197d0f.Transparency = d2142e13c.transparency;
        fb13197d0f.Material = Enum.Material[d2142e13c.material] or Enum.Material.Neon;
        fb13197d0f.CanCollide = d2142e13c.collision;
        fb13197d0f.Color = d2142e13c.rainbow and acaafec(5) or cdb82(d2142e13c.color);
        if d2142e13c.outline then
            local d133f8cd04 = fb13197d0f:FindFirstChild("NF_HitboxHighlight") or Instance.new("Highlight");
            d133f8cd04.Name = "NF_HitboxHighlight";
            d133f8cd04.FillTransparency = 1;
            d133f8cd04.OutlineColor = fb13197d0f.Color;
            d133f8cd04.OutlineTransparency = d2142e13c.transparency;
            d133f8cd04.Parent = fb13197d0f
        else
            local e310780 = fb13197d0f:FindFirstChild("NF_HitboxHighlight");
            if e310780 then
                e310780:Destroy()
            end
        end;
        if d2142e13c.glow then
            local cd66445277 = fb13197d0f:FindFirstChild("NF_HitboxLight") or Instance.new("PointLight");
            cd66445277.Name = "NF_HitboxLight";
            cd66445277.Brightness = 5;
            cd66445277.Range = 15;
            cd66445277.Color = fb13197d0f.Color;
            cd66445277.Parent = fb13197d0f
        else
            local a3723435 = fb13197d0f:FindFirstChild("NF_HitboxLight");
            if a3723435 then
                a3723435:Destroy()
            end
        end
    end;
    c857f04192.Heartbeat:Connect(function()
        for f3f51e, a0365129 in ipairs(ab5c49a3:GetPlayers()) do
            if a0365129 ~= d66b472b1 and a0365129.Character then
                if d2142e13c.teamCheck and d66b472b1.Team and a0365129.Team == d66b472b1.Team then
                    ad86892(a0365129.Character)
                else
                    a94703ad5(a0365129.Character)
                end
            end
        end;
        if d2142e13c.affectNPC then
            for d1e5e0d56, dead48099 in ipairs(b04c096bf:GetDescendants()) do
                if dead48099:IsA("Model") and dead48099:FindFirstChildOfClass("Humanoid") and not ab5c49a3:GetPlayerFromCharacter(dead48099) then
                    a94703ad5(dead48099)
                end
            end
        end
    end);
    local f196ebe8c = {enabled = false, name = true, distance = true, health = true, highlight = true, tracer = false, tracerOrigin = "屏幕底部", showFugitive = true,
        selectedTeams = {Chef = true, Civilian = true, Delivery = true, Farmer = true, Fire = true, Police = true, Medical = true, Prisoner = true,["Road Service"] = true,
        Transit = true}, trackers = {}};
    local d192e143 = {Chef = "厨师", Civilian = "平民", Delivery = "配送员", Farmer = "农民", Fire = "消防员", Police = "警察", Medical = "医护人员", Prisoner = "囚犯",["Road Service"] = "道路服务",
        Transit = "交通"};
    local f8f4a5 = {Chef = Color3.fromRGB(249, 160, 6), Civilian = Color3.fromRGB(100, 200, 255), Delivery = Color3.fromRGB(250, 178, 55), Farmer = Color3.fromRGB(50,
        200, 145), Fire = Color3.fromRGB(255, 50, 50), Police = Color3.fromRGB(50, 100, 255), Medical = Color3.fromRGB(65, 219, 240), Prisoner = Color3.fromRGB(174,
        225, 231),["Road Service"] = Color3.fromRGB(251, 197, 104), Transit = Color3.fromRGB(100, 255, 255)};
    local function c29134d98c(adfdba691)
        return adfdba691.Team and adfdba691.Team.Name == "Civilian" and(adfdba691:GetAttribute("CombatMode") or adfdba691:GetAttribute("Pursuit"))
    end;
    local function dd138(dbefe)
        if not f196ebe8c.enabled or dbefe == d66b472b1 or not dbefe.Character then
            return false
        end;
        if f196ebe8c.showFugitive and c29134d98c(dbefe) then
            return true
        end;
        local a40f97d = dbefe.Team and dbefe.Team.Name;
        return a40f97d and f196ebe8c.selectedTeams[a40f97d] == true
    end;
    local function a4d158365(b6aecfe)
        local ce654b = f196ebe8c.trackers[b6aecfe];
        if not ce654b then
            return
        end;
        for bdadfc1, b5914 in pairs(ce654b) do
            pcall(function()
                if typeof(b5914) == "RBXScriptConnection" then
                    b5914:Disconnect()
                elseif typeof(b5914) == "Instance" then
                    b5914:Destroy()
                elseif type(b5914) == "userdata" and b5914.Remove then
                    b5914:Remove()
                end
            end)
        end;
        f196ebe8c.trackers[b6aecfe] = nil
    end;
    local function f97e6e0(a97d6e7d) a4d158365(a97d6e7d);
        if not dd138(a97d6e7d) then
            return
        end;
        local b5822d2 = a97d6e7d.Character;
        local ca0414 = b5822d2 and b5822d2:FindFirstChild("HumanoidRootPart");
        if not ca0414 then
            return
        end;
        local d4804 = e6831c8 or c46d96344();
        if not d4804 then
            return
        end;
        local fee19b662 = Instance.new("BillboardGui");
        fee19b662.Name = "PlayerESP_" .. a97d6e7d.Name;
        fee19b662.AlwaysOnTop = true;
        fee19b662.Size = UDim2.new(4, 0, 4, 0);
        fee19b662.StudsOffset = Vector3.new(0, 3, 0);
        fee19b662.Adornee = ca0414;
        fee19b662.Parent = d4804;
        local c0441 = Instance.new("Frame");
        c0441.BackgroundTransparency = 1;
        c0441.Size = UDim2.fromScale(1, 1);
        c0441.Parent = fee19b662;
        local d1d572a = Instance.new("TextLabel");
        d1d572a.Size = UDim2.new(1, 0, 0.5, 0);
        d1d572a.BackgroundTransparency = 1;
        d1d572a.Font = Enum.Font.SourceSansBold;
        d1d572a.TextSize = 14;
        d1d572a.TextStrokeTransparency = 0.5;
        d1d572a.Parent = c0441;
        local d9687d24 = Instance.new("TextLabel");
        d9687d24.Size = UDim2.new(1, 0, 0.5, 0);
        d9687d24.Position = UDim2.new(0, 0, 0.5, 0);
        d9687d24.BackgroundTransparency = 1;
        d9687d24.Font = Enum.Font.SourceSans;
        d9687d24.TextSize = 12;
        d9687d24.TextStrokeTransparency = 0.5;
        d9687d24.Parent = c0441;
        local bdbff8f = Instance.new("Highlight");
        bdbff8f.Name = "PlayerESP_Highlight";
        bdbff8f.Adornee = b5822d2;
        bdbff8f.FillTransparency = 0.7;
        bdbff8f.OutlineTransparency = 0;
        bdbff8f.Parent = d4804;
        local b797ea = Drawing.new("Line");
        b797ea.Thickness = 1;
        b797ea.Transparency = 0.5;
        b797ea.Visible = false;
        local e72a5 = c857f04192.Heartbeat:Connect(function()
            if not dd138(a97d6e7d) or not a97d6e7d.Character or not ca0414.Parent then
                b797ea.Visible = false;
                if fee19b662.Parent then
                    fee19b662.Enabled = false
                end;
                return
            end;
            fee19b662.Enabled = true;
            local aa4454927 = f196ebe8c.showFugitive and c29134d98c(a97d6e7d);
            local c220499 = a97d6e7d.Team and a97d6e7d.Team.Name;
            local b94e1 = aa4454927 and Color3.fromRGB(255, 0, 0) or f8f4a5[c220499] or Color3.fromRGB(23, 232, 155);
            local bd85283 = aa4454927 and "逃犯" or d192e143[c220499] or(c220499 or "未知");
            d1d572a.Text = "[" .. bd85283 .. "] " .. a97d6e7d.Name;
            d1d572a.TextColor3 = b94e1;
            d1d572a.Visible = f196ebe8c.name;
            bdbff8f.FillColor = b94e1;
            bdbff8f.OutlineColor = b94e1;
            bdbff8f.Enabled = f196ebe8c.highlight;
            local dd0e656f24, ee983d123 = fabd2b41f(a97d6e7d);
            local d64b23, a968b, b852381e4 = fabd2b41f(d66b472b1);
            local cfc4e21f = {};
            if f196ebe8c.distance and b852381e4 then
                table.insert(cfc4e21f, string.format("%.1f",(b852381e4.Position - ca0414.Position).Magnitude))
            end;
            if f196ebe8c.health and ee983d123 then
                table.insert(cfc4e21f, tostring(math.floor(ee983d123.Health)))
            end;
            d9687d24.Text = # cfc4e21f > 0 and("[" .. table.concat(cfc4e21f, "/") .. "]") or "";
            d9687d24.TextColor3 = b94e1;
            d9687d24.Visible = f196ebe8c.distance or f196ebe8c.health;
            local f2c3ea8c5e = b04c096bf.CurrentCamera;
            if f196ebe8c.tracer and f2c3ea8c5e then
                local e0d2c472, cf968c25b3 = f2c3ea8c5e:WorldToViewportPoint(ca0414.Position);
                if cf968c25b3 then
                    local a2620 = f2c3ea8c5e.ViewportSize;
                    if f196ebe8c.tracerOrigin == "屏幕中心" then
                        b797ea.From = Vector2.new(a2620.X / 2, a2620.Y / 2)
                    elseif f196ebe8c.tracerOrigin == "屏幕顶部" then
                        b797ea.From = Vector2.new(a2620.X / 2, 0)
                    else
                        b797ea.From = Vector2.new(a2620.X / 2, a2620.Y)
                    end;
                    b797ea.To = Vector2.new(e0d2c472.X, e0d2c472.Y);
                    b797ea.Color = b94e1;
                    b797ea.Visible = true
                else
                    b797ea.Visible = false
                end
            else
                b797ea.Visible = false
            end
        end);
        f196ebe8c.trackers[a97d6e7d] = {bill = fee19b662, highlight = bdbff8f, tracer = b797ea, update = e72a5}
    end;
    local function ae4b0()
        for db8b81704 in pairs(f196ebe8c.trackers) do
            if not dd138(db8b81704) then
                a4d158365(db8b81704)
            end
        end;
        if f196ebe8c.enabled then
            for a8d9648, f87e445f26 in ipairs(ab5c49a3:GetPlayers()) do
                if f87e445f26 ~= d66b472b1 and dd138(f87e445f26) and not f196ebe8c.trackers[f87e445f26] then
                    f97e6e0(f87e445f26)
                end
            end
        end
    end;
    ab5c49a3.PlayerAdded:Connect(function(db84d) db84d.CharacterAdded:Connect(function() task.wait(0.5);
            if f196ebe8c.enabled then
                f97e6e0(db84d)
            end
        end)
    end);
    ab5c49a3.PlayerRemoving:Connect(a4d158365);
    c857f04192.Heartbeat:Connect(function()
        if f196ebe8c.enabled then
            ae4b0()
        end
    end);
    local d3202 = {range = 200, delay = 0.5, combatCheck = false, teleport = false};
    local b5319;
    local function cc73c378bc()
        if b5319 then
            return
        end;
        b5319 = task.spawn(function()
            while a0a1e65a.autoCuff do
                local ee33a1, b520b88c90, c9070c = fabd2b41f(d66b472b1);
                if c9070c and ad5d7ce3 then
                    for bb304a, a98d867a8 in ipairs(ab5c49a3:GetPlayers()) do
                        if a98d867a8 ~= d66b472b1 and a4153(a98d867a8) and e92b3d2f(a98d867a8, d3202.combatCheck) then
                            local c0f0eca1, a29350d, e9811b9b41 = fabd2b41f(a98d867a8);
                            if e9811b9b41 and(e9811b9b41.Position - c9070c.Position).Magnitude <= d3202.range then
                                pcall(function() ad5d7ce3:InvokeServer("handcuff", a98d867a8, false)
                                end)
                            end
                        end
                    end;
                    if d3202.teleport then
                        local a60c7d0263, ff2b489b;
                        for f0f36, d42801bd5 in ipairs(ab5c49a3:GetPlayers()) do
                            if d42801bd5 ~= d66b472b1 and d42801bd5.Team and d42801bd5.Team.Name == "Civilian" and(d42801bd5:GetAttribute("WantedLevel") or 0) > 0 then
                                local c5894d02b, c46192a2, f5a0d7733 = fabd2b41f(d42801bd5);
                                if f5a0d7733 then
                                    local b0e16e5 =(f5a0d7733.Position - c9070c.Position).Magnitude;
                                    if b0e16e5 <= d3202.range and(not ff2b489b or b0e16e5 < ff2b489b) then
                                        a60c7d0263, ff2b489b = d42801bd5, b0e16e5
                                    end
                                end
                            end
                        end;
                        if a60c7d0263 then
                            local f7514710f4, efb2def4, f20e3b13 = fabd2b41f(a60c7d0263);
                            if f20e3b13 then
                                c9070c.CFrame = CFrame.new(f20e3b13.Position - f20e3b13.CFrame.LookVector * 3)
                            end
                        end
                    end
                end;
                task.wait(d3202.delay)
            end;
            b5319 = nil
        end)
    end;
    local bdea745 = {walkEnabled = false, walkSpeed = 200, jumpEnabled = false, jumpPower = 50, jumpMultiplier = 1, infiniteJump = false, flyEnabled = false,
        flySpeed = 12, flyMode = "物理", noclip = false};
    local fd42b63 = {walkConn = nil, jumpConn = nil, flyConn = nil, bodyVelocity = nil, bodyGyro = nil, noclipConn = nil, collisionCache = {}};
    local de6b88;
    local ee5ab0f;
    local a0634b = false;
    local e8460b8 = false;
    local f571c8c6 = UDim2.new(0, 100, 0.5, - 25);
    local a38e0322;
    local c23df6df;
    local e8916d1835 = nil;
    pcall(function() e8916d1835 = require(d66b472b1.PlayerScripts:WaitForChild("PlayerModule", 3)):GetControls()
    end);
    local function e503a485b9()
        if fd42b63.walkConn then
            fd42b63.walkConn:Disconnect();
            fd42b63.walkConn = nil
        end
    end;
    local function ad31f3d7() e503a485b9();
        if not bdea745.walkEnabled then
            return
        end;
        fd42b63.walkConn = c857f04192.Heartbeat:Connect(function()
            local f6e8ad4c, ea7ea4b = fabd2b41f(d66b472b1);
            if ea7ea4b and bdea745.walkEnabled then
                ea7ea4b.WalkSpeed = bdea745.walkSpeed
            end
        end)
    end;
    local function a68b7ad51d(c74d10)
        if not c74d10 then
            return false
        end;
        local a96653 = c74d10:GetState();
        return a96653 == Enum.HumanoidStateType.Landed or a96653 == Enum.HumanoidStateType.Running or a96653 == Enum.HumanoidStateType.RunningNoPhysics
    end;
    local function bacb6c3822()
        if fd42b63.jumpConn then
            fd42b63.jumpConn:Disconnect();
            fd42b63.jumpConn = nil
        end
    end;
    local function db467d19() bacb6c3822();
        if not bdea745.jumpEnabled then
            return
        end;
        fd42b63.jumpConn = cafedc5.JumpRequest:Connect(function()
            if not bdea745.jumpEnabled then
                return
            end;
            local f3d509f7ce, aefdcfe4, dc97adf6bd = fabd2b41f(d66b472b1);
            if not aefdcfe4 or not dc97adf6bd or aefdcfe4.Health <= 0 then
                return
            end;
            if not bdea745.infiniteJump and not a68b7ad51d(aefdcfe4) then
                return
            end;
            local daffe = bdea745.jumpPower * bdea745.jumpMultiplier * 0.1;
            dc97adf6bd.CFrame = dc97adf6bd.CFrame + Vector3.new(0, daffe, 0)
        end)
    end;
    local function e14f511d86()
        if fd42b63.flyConn then
            fd42b63.flyConn:Disconnect();
            fd42b63.flyConn = nil
        end;
        if fd42b63.bodyVelocity then
            fd42b63.bodyVelocity:Destroy();
            fd42b63.bodyVelocity = nil
        end;
        if fd42b63.bodyGyro then
            fd42b63.bodyGyro:Destroy();
            fd42b63.bodyGyro = nil
        end;
        local b20448f478, d4ac2 = fabd2b41f(d66b472b1);
        if d4ac2 then
            d4ac2.PlatformStand = false;
            d4ac2.AutoRotate = true
        end
    end;
    local function b834144bbd()
        if fd42b63.flyConn then
            fd42b63.flyConn:Disconnect();
            fd42b63.flyConn = nil
        end;
        local aa3863719, f11de01ca = fabd2b41f(d66b472b1);
        if f11de01ca then
            f11de01ca.AutoRotate = true
        end
    end;
    local function e7bed462()
        if not ee5ab0f then
            return
        end;
        ee5ab0f.Text = bdea745.flyEnabled and "飞行: 开" or "飞行: 关";
        ee5ab0f.TextColor3 = bdea745.flyEnabled and Color3.fromRGB(23, 232, 155) or Color3.fromRGB(255, 0, 0)
    end;
    local function c76922d() e14f511d86();
        b834144bbd();
        bdea745.flyEnabled = false;
        e7bed462()
    end;
    local function aa8981() e14f511d86();
        b834144bbd();
        local ec10c43, b20c8a, e6d448a = fabd2b41f(d66b472b1);
        if not e6d448a or not b20c8a then
            return
        end;
        bdea745.flyEnabled = true;
        b20c8a.AutoRotate = false;
        fd42b63.flyConn = c857f04192.RenderStepped:Connect(function(af4b1856)
            if not bdea745.flyEnabled or bdea745.flyMode ~= "传送" then
                return
            end;
            local c09bc566, ab4054, b3697232b1 = fabd2b41f(d66b472b1);
            local f6eb2d = b04c096bf.CurrentCamera;
            if not b3697232b1 or not ab4054 or not f6eb2d then
                return
            end;
            local d6745e6a = e8916d1835 and e8916d1835:GetMoveVector() or Vector3.zero;
            local fd0d3a = f6eb2d.CFrame.LookVector * - d6745e6a.Z + f6eb2d.CFrame.RightVector * d6745e6a.X;
            local ebfe375 = 0;
            if cafedc5:IsKeyDown(Enum.KeyCode.Space) then
                ebfe375 = 1
            elseif cafedc5:IsKeyDown(Enum.KeyCode.LeftControl) then
                ebfe375 = - 1
            end;
            local cdc50 =(fd0d3a + Vector3.new(0, ebfe375, 0)) * bdea745.flySpeed * af4b1856;
            b3697232b1.CFrame = b3697232b1.CFrame + cdc50;
            b3697232b1.AssemblyLinearVelocity = Vector3.zero;
            b3697232b1.AssemblyAngularVelocity = Vector3.zero;
            ab4054:ChangeState(Enum.HumanoidStateType.Climbing)
        end);
        e7bed462()
    end;
    local function d651f0f232() b834144bbd();
        e14f511d86();
        local ade368, e843c5, ed9f3 = fabd2b41f(d66b472b1);
        if not ed9f3 or not e843c5 then
            return
        end;
        bdea745.flyEnabled = true;
        local e091124017 = Instance.new("BodyVelocity");
        e091124017.Name = "NFPlayerFlyVelocity";
        e091124017.MaxForce = Vector3.new(9000000000, 9000000000, 9000000000);
        e091124017.Velocity = Vector3.zero;
        e091124017.Parent = ed9f3;
        fd42b63.bodyVelocity = e091124017;
        local c21a9b4 = Instance.new("BodyGyro");
        c21a9b4.Name = "NFPlayerFlyGyro";
        c21a9b4.MaxTorque = Vector3.new(9000000000, 9000000000, 9000000000);
        c21a9b4.P = 90000;
        c21a9b4.Parent = ed9f3;
        fd42b63.bodyGyro = c21a9b4;
        e843c5.PlatformStand = true;
        e843c5.AutoRotate = false;
        fd42b63.flyConn = c857f04192.RenderStepped:Connect(function()
            if not bdea745.flyEnabled or bdea745.flyMode ~= "物理" then
                return
            end;
            local f6586, a207b3, d119982dd5 = fabd2b41f(d66b472b1);
            local e95a454 = b04c096bf.CurrentCamera;
            if not d119982dd5 or not a207b3 or not e95a454 then
                return
            end;
            if fd42b63.bodyVelocity and fd42b63.bodyGyro then
                local fd0510e8ac = e8916d1835 and e8916d1835:GetMoveVector() or Vector3.zero;
                local bee7afcc = e95a454.CFrame.LookVector * - fd0510e8ac.Z + e95a454.CFrame.RightVector * fd0510e8ac.X;
                local f34425c8b9 = 0;
                if cafedc5:IsKeyDown(Enum.KeyCode.Space) then
                    f34425c8b9 = 1
                elseif cafedc5:IsKeyDown(Enum.KeyCode.LeftControl) then
                    f34425c8b9 = - 1
                end;
                fd42b63.bodyVelocity.Velocity =(bee7afcc + Vector3.new(0, f34425c8b9, 0)) * bdea745.flySpeed;
                fd42b63.bodyGyro.CFrame = e95a454.CFrame
            end
        end);
        e7bed462()
    end;
    local function ba9d2a()
        if bdea745.flyMode == "物理" then
            d651f0f232()
        else
            aa8981()
        end
    end;
    local function a95d3()
        if a38e0322 then
            a38e0322:Disconnect();
            a38e0322 = nil
        end;
        if de6b88 then
            de6b88:Destroy();
            de6b88 = nil;
            ee5ab0f = nil
        end
    end;
    local function ae7ab2() a95d3();
        if not a0634b then
            return
        end;
        de6b88 = Instance.new("ScreenGui");
        de6b88.Name = "PlayerFlyQuickSwitch";
        de6b88.ResetOnSpawn = false;
        de6b88.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
        de6b88.Parent = e6831c8 or c46d96344();
        ee5ab0f = Instance.new("TextButton");
        ee5ab0f.Name = "PlayerFlyButton";
        ee5ab0f.Size = UDim2.new(0, 80, 0, 35);
        ee5ab0f.Position = f571c8c6;
        ee5ab0f.BackgroundColor3 = Color3.fromRGB(14, 18, 23);
        ee5ab0f.BackgroundTransparency = 0.4;
        ee5ab0f.BorderSizePixel = 0;
        ee5ab0f.Font = Enum.Font.GothamSemibold;
        ee5ab0f.TextSize = 12;
        ee5ab0f.TextWrapped = true;
        ee5ab0f.Active = not e8460b8;
        ee5ab0f.Draggable = not e8460b8;
        ee5ab0f.Selectable = not e8460b8;
        ee5ab0f.Parent = de6b88;
        local b979afe033 = Instance.new("UICorner");
        b979afe033.CornerRadius = UDim.new(0, 8);
        b979afe033.Parent = ee5ab0f;
        local f9711 = Instance.new("UIStroke");
        f9711.Name = "RainbowStroke";
        f9711.Thickness = 1.5;
        f9711.Parent = ee5ab0f;
        a38e0322 = c857f04192.RenderStepped:Connect(function()
            if f9711.Parent then
                f9711.Color = acaafec(5)
            end
        end);
        e7bed462();
        ee5ab0f.MouseButton1Click:Connect(function()
            if bdea745.flyEnabled then
                c76922d()
            else
                ba9d2a()
            end;
            if c23df6df and type(c23df6df.SetState) == "function" then
                c23df6df:SetState(bdea745.flyEnabled)
            end
        end);
        ee5ab0f:GetPropertyChangedSignal("Position"):Connect(function()
            if not e8460b8 then
                f571c8c6 = ee5ab0f.Position
            end
        end)
    end;
    local function df1bf04b8()
        for d562f270, fdc28e6 in pairs(fd42b63.collisionCache) do
            if d562f270 and d562f270.Parent then
                pcall(function() d562f270.CanCollide = fdc28e6
                end)
            end
        end;
        fd42b63.collisionCache = {}
    end;
    local function da727()
        if fd42b63.noclipConn then
            fd42b63.noclipConn:Disconnect();
            fd42b63.noclipConn = nil
        end;
        df1bf04b8()
    end;
    local function c66ac863() da727();
        if not bdea745.noclip then
            return
        end;
        fd42b63.noclipConn = c857f04192.Stepped:Connect(function()
            if not bdea745.noclip then
                return
            end;
            local ab1a1e19f = d66b472b1.Character;
            if not ab1a1e19f then
                return
            end;
            for e7d7d55, cba88b4be in ipairs(ab1a1e19f:GetDescendants()) do
                if cba88b4be:IsA("BasePart") then
                    if fd42b63.collisionCache[cba88b4be] == nil then
                        fd42b63.collisionCache[cba88b4be] = cba88b4be.CanCollide
                    end;
                    cba88b4be.CanCollide = false
                end
            end
        end)
    end;
    d66b472b1.CharacterAdded:Connect(function() task.wait(0.5);
        fd42b63.collisionCache = {};
        if bdea745.walkEnabled then
            ad31f3d7()
        end;
        if bdea745.jumpEnabled then
            db467d19()
        end;
        if bdea745.noclip then
            c66ac863()
        end;
        if bdea745.flyEnabled then
            local bf2b76f = bdea745.flyMode;
            bdea745.flyEnabled = false;
            task.wait(0.2);
            bdea745.flyMode = bf2b76f;
            ba9d2a()
        end
    end);
    local f07ff2c = {active = false, speed = 50, bv = nil, bg = nil, conn = nil};
    local ae2b6;
    local ab62a4b;
    local cbafb58c = false;
    local b155826ff = false;
    local e42a00c = UDim2.new(0, 10, 0.5, - 25);
    local de0166ae0;
    local function d7177af91()
        if ab62a4b then
            ab62a4b.Text = f07ff2c.active and "飞车: 开" or "飞车: 关";
            ab62a4b.TextColor3 = f07ff2c.active and Color3.fromRGB(23, 232, 155) or Color3.fromRGB(255, 0, 0)
        end
    end;
    local function ccd497e4a3() f07ff2c.active = false;
        if f07ff2c.conn then
            f07ff2c.conn:Disconnect();
            f07ff2c.conn = nil
        end;
        if f07ff2c.bv then
            f07ff2c.bv:Destroy();
            f07ff2c.bv = nil
        end;
        if f07ff2c.bg then
            f07ff2c.bg:Destroy();
            f07ff2c.bg = nil
        end;
        d7177af91()
    end;
    local function cc7e2()
        local b067c198, f99e551, ee0972a05d = fabd2b41f(d66b472b1);
        if not ee0972a05d then
            return
        end;
        ccd497e4a3();
        f07ff2c.active = true;
        f07ff2c.bv = Instance.new("BodyVelocity");
        f07ff2c.bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge);
        f07ff2c.bv.Parent = ee0972a05d;
        f07ff2c.bg = Instance.new("BodyGyro");
        f07ff2c.bg.MaxTorque = Vector3.new(math.huge, math.huge, math.huge);
        f07ff2c.bg.Parent = ee0972a05d;
        f07ff2c.conn = c857f04192.Heartbeat:Connect(function()
            local bf6178da0c = b04c096bf.CurrentCamera;
            if f07ff2c.active and bf6178da0c and f07ff2c.bv and f07ff2c.bg then
                f07ff2c.bg.CFrame = bf6178da0c.CFrame;
                f07ff2c.bv.Velocity = bf6178da0c.CFrame.LookVector * f07ff2c.speed
            end
        end);
        d7177af91()
    end;
    local function e3fe3cec()
        if de0166ae0 then
            de0166ae0:Disconnect();
            de0166ae0 = nil
        end;
        if ae2b6 then
            ae2b6:Destroy();
            ae2b6 = nil;
            ab62a4b = nil
        end
    end;
    local function af3561() e3fe3cec();
        if not cbafb58c then
            return
        end;
        ae2b6 = Instance.new("ScreenGui");
        ae2b6.Name = "VehicleFlyQuickSwitch";
        ae2b6.ResetOnSpawn = false;
        ae2b6.Parent = e6831c8 or c46d96344();
        ab62a4b = Instance.new("TextButton");
        ab62a4b.Size = UDim2.new(0, 80, 0, 35);
        ab62a4b.Position = e42a00c;
        ab62a4b.BackgroundColor3 = Color3.fromRGB(14, 18, 23);
        ab62a4b.BackgroundTransparency = 0.4;
        ab62a4b.BorderSizePixel = 0;
        ab62a4b.Font = Enum.Font.GothamSemibold;
        ab62a4b.TextSize = 12;
        ab62a4b.Parent = ae2b6;
        ab62a4b.Active = not b155826ff;
        ab62a4b.Draggable = not b155826ff;
        local a7db7d99 = Instance.new("UICorner", ab62a4b);
        a7db7d99.CornerRadius = UDim.new(0, 8);
        local adbb2b5 = Instance.new("UIStroke", ab62a4b);
        adbb2b5.Thickness = 1.5;
        de0166ae0 = c857f04192.RenderStepped:Connect(function()
            if adbb2b5.Parent then
                adbb2b5.Color = acaafec(5)
            end
        end);
        d7177af91();
        ab62a4b.MouseButton1Click:Connect(function()
            if f07ff2c.active then
                ccd497e4a3()
            else
                cc7e2()
            end
        end);
        ab62a4b:GetPropertyChangedSignal("Position"):Connect(function()
            if not b155826ff then
                e42a00c = ab62a4b.Position
            end
        end)
    end;
    local bbe93 = false;
    local d7339b23e;
    pcall(function()
        local d079250d83 = require(b4b54.Modules.Algorithms);
        d7339b23e = d079250d83.getSpeedLimitAtPos;
        d079250d83.getSpeedLimitAtPos = function(...)
            if bbe93 then
                return 9999
            end;
            return d7339b23e(...)
        end
    end);
    local function b513558321()
        if c527d85 then
            pcall(function() c527d85:Destroy()
            end);
            c527d85 = nil
        end;
        c527d85 = d81b7;
        fbaaa8e = true;
        pcall(function()
            if getgenv().__NFSCALE_CONN then
                pcall(function() getgenv().__NFSCALE_CONN:Disconnect()
                end);
                getgenv().__NFSCALE_CONN = nil
            end;
            local b139e1844 = workspace.CurrentCamera;
            local f12da = function()
                local b9ae5e1d7b = workspace.CurrentCamera;
                if not b9ae5e1d7b then
                    return
                end;
                local a1a0b2c1e8 = b9ae5e1d7b.ViewportSize;
                if a1a0b2c1e8.X < 1 or a1a0b2c1e8.Y < 1 then
                    return
                end;
                local fcb7dcf04 = math.min(a1a0b2c1e8.X / 1330, a1a0b2c1e8.Y / 790);
                fcb7dcf04 = math.clamp(fcb7dcf04, 0.48, 1);
                if type(c527d85.SetDPIScale) == "function" then
                    c527d85:SetDPIScale(fcb7dcf04)
                elseif type(eb835.SetUIScale) == "function" then
                    eb835:SetUIScale(fcb7dcf04)
                elseif eb835 and eb835.UIScaleObj then
                    eb835.UIScaleObj.Scale = fcb7dcf04
                end
            end;
            f12da();
            task.delay(1.1, f12da);
            task.delay(2.6, f12da);
            if b139e1844 then
                getgenv().__NFSCALE_CONN = b139e1844:GetPropertyChangedSignal("ViewportSize"):Connect(function() task.wait(0.3);
                    f12da()
                end)
            end
        end);
        local d8b22e5 = c527d85.Parent;
        if d8b22e5 then
            local function e3baf(db4b17)
                if db4b17:IsA("TextLabel") or db4b17:IsA("TextButton") then
                    if db4b17.Font ~= Enum.Font.Code then
                        db4b17.Font = Enum.Font.PermanentMarker
                    end
                end
            end;
            for b60a7338be, a9bfb5e1ab in ipairs(d8b22e5:GetDescendants()) do
                e3baf(a9bfb5e1ab)
            end;
            d8b22e5.DescendantAdded:Connect(e3baf)
        end;
        local ede0af17dd = c527d85:Tag({Title = "当前时间: 00:00:00", Icon = "clock", Color = Color3.fromHex("#FFFFFF"), Border = true});
        local c2c0ad3cb = 0;
        c857f04192.Heartbeat:Connect(function()
            if tick() - c2c0ad3cb >= 0.1 then
                ede0af17dd:SetTitle("当前时间: " .. os.date("!%H:%M:%S", os.time() + 28800));
                c2c0ad3cb = tick()
            end
        end);
        c527d85:EditOpenButton({Title = b1dd70e or(cf5e21 .. "<font color='#00E5FF'>" .. tostring(c092a.ver or "1.0") .. "</font>"), Icon = "crown",
            CornerRadius = UDim.new(1, 16), StrokeThickness = 1.5, Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromHex("26D6ED")),
            ColorSequenceKeypoint.new(0.3, Color3.fromHex("74E5F4")), ColorSequenceKeypoint.new(0.6, Color3.fromHex("C6EAEF")), ColorSequenceKeypoint.new(1, Color3.fromHex("CEEDF1")
            )}), Draggable = true});
        local bed48 = c527d85.UIElements.Main;
        if bed48 then
            local d933a495 = Instance.new("UIStroke");
            d933a495.Name = "MainBorder";
            d933a495.Thickness = 3;
            d933a495.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
            d933a495.LineJoinMode = Enum.LineJoinMode.Round;
            d933a495.Enabled = b6d598b.borderEnabled;
            d933a495.Parent = bed48;
            local b60234 = Instance.new("UIGradient");
            b60234.Name = "BorderGradient";
            b60234.Parent = d933a495;
            e7dd89(nil, b6d598b.isBorderRainbow ~= false)
        end;
        local f626227fc = c527d85:Tab({Title = "主页", Icon = "home", Locked = false});
        f626227fc:Paragraph({Title = "NF", Desc = "NF 精简版", Image = "zap", ImageSize = 32});
        f626227fc:Paragraph({Title = "玩家", Desc = "当前服务器ID: " .. game.PlaceId, Image = "users", ImageSize = 32});
        local cd6d9aca1 = c527d85:Tab({Title = "UI设置", Icon = "settings", Locked = false});
        cd6d9aca1:Paragraph({Title = "安全提示", Desc = "官方服务器建议用小号，先只开自动化和界面辅助；自瞄、透视、传送这类容易被举报，别一次全开。私人服再放开。", Image = "shield", ImageSize = 32});
        cd6d9aca1:Toggle({Title = "自定义光标", Value = false, Callback = function(ae52396) pcall(function()
                if type(c527d85.ToggleCustomCursor) == "function" then
                    c527d85:ToggleCustomCursor(ae52396)
                end
            end)
        end});
        local b140aa1c = cd6d9aca1:Toggle({Title = "在线面板", Value = false, Callback = function(c0fd3ba77) pcall(function()
                local a77f6777a = f587ca().__NF_PANEL;
                if typeof(a77f6777a) == "Instance" then
                    a77f6777a.Visible = c0fd3ba77
                end
            end)
        end});
        f587ca().__NF_PANEL_TG = b140aa1c;
        cd6d9aca1:Dropdown({Title = "通知位置", Values = {"左", "右"}, Value = "右", Callback = function(d2c3747f) pcall(function()
                if type(eb835.SetNotifySide) == "function" then
                    eb835:SetNotifySide(d2c3747f == "左" and "Left" or "Right")
                elseif type(eb835.SetNotificationLower) == "function" then
                    eb835:SetNotificationLower(d2c3747f == "左")
                end
            end)
        end});
        cd6d9aca1:Dropdown({Title = "DPI缩放", Values = {"50%", "75%", "100%", "125%", "150%", "175%", "200%"}, Value = "100%", Callback = function(a5c05acc)
            local a7229899 = tonumber(a5c05acc:gsub("%%", ""));
            if a7229899 then
                pcall(function()
                    if type(c527d85.SetDPIScale) == "function" then
                        c527d85:SetDPIScale(a7229899 / 100)
                    elseif type(eb835.SetUIScale) == "function" then
                        eb835:SetUIScale(a7229899 / 100)
                    elseif eb835 and eb835.UIScaleObj then
                        eb835.UIScaleObj.Scale = a7229899 / 100
                    end
                end)
            end
        end});
        cd6d9aca1:Keybind({Title = "菜单按键", Value = "RightShift", Callback = function(a1f11b7ca) c527d85:SetToggleKey(Enum.KeyCode[a1f11b7ca])
        end});
        cd6d9aca1:Divider();
        cd6d9aca1:Toggle({Title = "随机背景图", Value = b6d598b.randomBg, Callback = function(f7988d9d59) b6d598b.randomBg = f7988d9d59;
            a547449e1()
        end});
        cd6d9aca1:Divider();
        cd6d9aca1:Toggle({Title = "启用边框颜色", Value = b6d598b.borderEnabled, Callback = function(e28e44b0) b6d598b.borderEnabled = e28e44b0;
            a547449e1();
            local c1fd7b7d = c527d85 and c527d85.UIElements and c527d85.UIElements.Main;
            local e23eb9632e = c1fd7b7d and c1fd7b7d:FindFirstChild("MainBorder");
            if e23eb9632e then
                e23eb9632e.Enabled = e28e44b0
            end
        end});
        cd6d9aca1:Dropdown({Title = "边框颜色", Values = {"旋转彩虹", "默认白色", "红色", "橙色", "黄色", "绿色", "青色", "蓝色", "紫色", "粉色"}, Value = b6d598b.isBorderRainbow and "旋转彩虹" or "默认白色",
            Callback = function(cdb6b)
            if cdb6b == "旋转彩虹" then
                e7dd89(nil, true)
            elseif cdb6b == "默认白色" then
                e7dd89(Color3.new(1, 1, 1), false)
            else
                e7dd89(cdb82(cdb6b), false)
            end
        end});
        cd6d9aca1:Divider();
        cd6d9aca1:Dropdown({Title = "文字颜色", Values = {"默认", "青色", "粉色", "紫色", "橙色", "红色", "绿色", "蓝色", "黄色", "白色", "彩虹"}, Value = "默认", Callback = function(e39443a)
            ced8bd2e54 = e39443a
        end});
        cd6d9aca1:Button({Title = "确认应用文字颜色", Icon = "check", Callback = function()
            local c20683c8d = eb835.GetThemes();
            if not c20683c8d or not c20683c8d.Dark then
                return
            end;
            if b30eb840 then
                b30eb840:Disconnect();
                b30eb840 = nil
            end;
            if ced8bd2e54 == "彩虹" then
                b30eb840 = c857f04192.Heartbeat:Connect(function()
                    local c91a7c457 = acaafec(5);
                    c20683c8d.Dark.Text = c91a7c457;
                    c20683c8d.Dark.Placeholder = c91a7c457;
                    c20683c8d.Dark.Button = c91a7c457;
                    c20683c8d.Dark.TabTitle = c91a7c457;
                    eb835:SetTheme("Dark")
                end)
            elseif ced8bd2e54 and ced8bd2e54 ~= "默认" then
                local cfb479c213 = cdb82(ced8bd2e54);
                c20683c8d.Dark.Text = cfb479c213;
                c20683c8d.Dark.Placeholder = cfb479c213;
                c20683c8d.Dark.Button = cfb479c213;
                c20683c8d.Dark.TabTitle = cfb479c213;
                eb835:SetTheme("Dark")
            else
                eb835:SetTheme("Dark")
            end
        end});
        local c42976 =(tostring(game.PlaceId) == "104841616983113");
        if not c42976 then
            local aa4e8, da3b856 = pcall(function()
                return game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name
            end);
            if aa4e8 and da3b856 then
                local c6aa434 = string.lower(tostring(da3b856));
                if string.find(c6aa434, "aurelio") or string.find(tostring(da3b856), "圣奥里") then
                    c42976 = true
                end
            end
        end;
        local ae3e4 = c527d85:Section({Title = "功能", Opened = true});
        local cce19bddc = ae3e4:Tab({Title = "主要功能", Icon = "sliders-h"});
        cce19bddc:Toggle({Title = "无限体力", Default = false, Callback = function(ba9fe710e4) a0a1e65a.stamina = ba9fe710e4
        end});
        cce19bddc:Toggle({Title = "无限饥饿", Default = false, Callback = function(d84c5042) a0a1e65a.food = d84c5042
        end});
        cce19bddc:Toggle({Title = "隐身", Default = false, Callback = b91f92});
        cce19bddc:Toggle({Title = "显示隐身悬浮窗", Default = false, Callback = function(d994b644f7) accb72 = d994b644f7;
            if d994b644f7 then
                a37310f1()
            else
                e6cd6c212()
            end
        end});
        cce19bddc:Toggle({Title = "锁定隐身悬浮窗位置", Default = false, Callback = function(c40ee5152) a22a29addc = c40ee5152;
            if c6a8e8 then
                c6a8e8.Active = not c40ee5152;
                c6a8e8.Draggable = not c40ee5152
            end
        end});
        cce19bddc:Toggle({Title = "自动捡钱", Default = false, Callback = function(caf116b750) a0a1e65a.autoMoney = caf116b750
        end});
        cce19bddc:Toggle({Title = "无限子弹", Default = false, Callback = function(b93787512) a0a1e65a.infiniteAmmo = b93787512
        end});
        cce19bddc:Toggle({Title = "防摔伤", Default = false, Callback = function(c61c36) a0a1e65a.noFallDamage = c61c36
        end});
        cce19bddc:Toggle({Title = "防布娃娃", Default = false, Callback = function(f77abd5a) a0a1e65a.noRagdoll = f77abd5a
        end});
        cce19bddc:Toggle({Title = "防越狱拉回", Default = false, Callback = d49f8e});
        cce19bddc:Toggle({Title = "战斗拦截", Default = false, Callback = e425b228});
        cce19bddc:Toggle({Title = "快速射击", Default = false, Callback = function(e646db) a0a1e65a.rapidFire = e646db;
            if e646db then
                bbad68()
            end
        end});
        local d1338 = ae3e4:Tab({Title = "战斗", Icon = "crosshairs"});
        d1338:Toggle({Title = "杀戮光环", Default = false, Callback = function(ebb02c4de0) b4d24a0bd.auraEnabled = ebb02c4de0
        end});
        d1338:Toggle({Title = "只攻击警察", Default = false, Callback = function(d618417012) b4d24a0bd.auraOnlyPolice = d618417012;
            if d618417012 then
                b4d24a0bd.auraOnlyCivilian = false
            end
        end});
        d1338:Toggle({Title = "只攻击平民", Default = false, Callback = function(bdfa80) b4d24a0bd.auraOnlyCivilian = bdfa80;
            if bdfa80 then
                b4d24a0bd.auraOnlyPolice = false
            end
        end});
        d1338:Toggle({Title = "战斗检测", Default = false, Callback = function(a8b58c) b4d24a0bd.auraCombatCheck = a8b58c
        end});
        d1338:Slider({Title = "攻击范围", Value = {Min = 10, Max = 500, Default = 50}, Callback = function(e4fa4df) b4d24a0bd.auraRange = e4fa4df
        end});
        d1338:Slider({Title = "伤害倍率", Value = {Min = 1, Max = 100, Default = 5}, Callback = function(e090269) b4d24a0bd.auraDamage = e090269
        end});
        local c751fd60f = ae3e4:Tab({Title = "自瞄", Icon = "crosshairs"});
        c751fd60f:Toggle({Title = "开启/关闭自瞄", Default = false, Callback = function(d8c36ca5e) f4e8396.enabled = d8c36ca5e
        end});
        c751fd60f:Toggle({Title = "显示Fov圈", Default = false, Callback = function(e127dda8) f4e8396.showFov = e127dda8
        end});
        c751fd60f:Toggle({Title = "显示准心", Default = false, Callback = function(bac6a9c2fc) f4e8396.showCrosshair = bac6a9c2fc
        end});
        c751fd60f:Toggle({Title = "显示追踪线", Default = false, Callback = function(e5d48dc) f4e8396.showTracer = e5d48dc
        end});
        c751fd60f:Toggle({Title = "队伍检测", Default = false, Callback = function(d988453) f4e8396.teamCheck = d988453
        end});
        c751fd60f:Toggle({Title = "好友检测", Default = false, Callback = function(fa93c0) f4e8396.friendCheck = fa93c0
        end});
        c751fd60f:Toggle({Title = "墙壁检测", Default = false, Callback = function(ecb03) f4e8396.wallCheck = ecb03
        end});
        c751fd60f:Toggle({Title = "预判自瞄", Default = false, Callback = function(d8c1d4b1) f4e8396.prediction = d8c1d4b1
        end});
        c751fd60f:Toggle({Title = "只自瞄警察", Default = false, Callback = function(ab1871) f4e8396.onlyPolice = ab1871;
            if ab1871 then
                f4e8396.onlyCivilian = false
            end
        end});
        c751fd60f:Toggle({Title = "只自瞄平民", Default = false, Callback = function(d204f989) f4e8396.onlyCivilian = d204f989;
            if d204f989 then
                f4e8396.onlyPolice = false
            end
        end});
        c751fd60f:Toggle({Title = "战斗检测", Default = false, Callback = function(d60bf3a31) f4e8396.combatCheck = d60bf3a31
        end});
        c751fd60f:Dropdown({Title = "优先锁定模式", Values = {"准心最近", "距离最近", "血量最低"}, Value = "准心最近", Callback = function(e2ff47a07e) f4e8396.targetMode = e2ff47a07e
        end});
        c751fd60f:Dropdown({Title = "瞄准身体部位", Values = {"头", "胸", "左手", "右手", "左腿", "右腿"}, Value = "头", Callback = function(e442d7338) f4e8396.targetPart = e442d7338
        end});
        c751fd60f:Slider({Title = "Fov圈大小", Value = {Min = 1, Max = 500, Default = 50}, Callback = function(d47c993f56) f4e8396.fov = d47c993f56
        end});
        c751fd60f:Slider({Title = "自瞄平滑度", Value = {Min = 1, Max = 10, Default = 10}, Callback = function(a1cb7a905) f4e8396.smoothness = a1cb7a905 / 10
        end});
        c751fd60f:Slider({Title = "Fov圈厚度", Value = {Min = 1, Max = 5, Default = 2}, Callback = function(a1aad) f4e8396.fovThickness = a1aad
        end});
        c751fd60f:Dropdown({Title = "颜色选择", Values = {"红色", "黄色", "绿色", "蓝色", "紫色", "白色", "黑色", "彩虹色"}, Value = "红色", Callback = function(b74d8167c) f4e8396.color = b74d8167c
        end});
        local a5cf06 = ae3e4:Tab({Title = "Ragebot", Icon = "bot"});
        a5cf06:Toggle({Title = "Ragebot", Default = false, Callback = function(cadf761a0c) e06756c.enabled = cadf761a0c
        end});
        a5cf06:Slider({Title = "攻击距离", Value = {Min = 10, Max = 500, Default = 150}, Step = 1, Callback = function(f8735) e06756c.range = f8735
        end});
        a5cf06:Slider({Title = "攻击间隔", Value = {Min = 0.01, Max = 1, Default = 0.05}, Step = 0.01, Callback = function(ed0c175a) e06756c.interval = ed0c175a
        end});
        a5cf06:Dropdown({Title = "攻击部位", Values = {"头部", "躯干", "左臂", "右臂", "左腿", "右腿"}, Value = "头部", Callback = function(fc9004d5) e06756c.bodyPart = bb967f2696[fc9004d5] or "Head"
        end});
        a5cf06:Toggle({Title = "职业检测", Default = false, Callback = function(fb7d2b) e06756c.jobCheck = fb7d2b
        end});
        a5cf06:Toggle({Title = "墙壁检测", Default = false, Callback = function(ea774c) e06756c.wallCheck = ea774c
        end});
        a5cf06:Toggle({Title = "活体检测", Default = false, Callback = function(a073b33b9) e06756c.aliveCheck = a073b33b9
        end});
        a5cf06:Toggle({Title = "战斗状态检测", Default = false, Callback = function(ffd19f77) e06756c.combatCheck = ffd19f77
        end});
        a5cf06:Toggle({Title = "锁定警察", Default = false, Callback = function(bcb29ff) e06756c.policeLock = bcb29ff;
            if bcb29ff then
                e06756c.civilianLock = false
            end
        end});
        a5cf06:Toggle({Title = "锁定平民", Default = false, Callback = function(a4ae86fa6) e06756c.civilianLock = a4ae86fa6;
            if a4ae86fa6 then
                e06756c.policeLock = false
            end
        end});
        a5cf06:Toggle({Title = "弹道显示", Default = false, Callback = function(b0b49c8f) e06756c.beam = b0b49c8f
        end});
        local d831446f0 = ae3e4:Tab({Title = "范围", Icon = "bullseye"});
        d831446f0:Toggle({Title = "开启/关闭范围", Default = false, Callback = function(e3566c) d2142e13c.active = e3566c;
            if not e3566c then
                for ab2265f91, a1d853a3 in ipairs(ab5c49a3:GetPlayers()) do
                    if a1d853a3.Character then
                        ad86892(a1d853a3.Character)
                    end
                end
            end
        end});
        d831446f0:Input({Title = "范围大小设置", Value = "10", Callback = function(d47d561b)
            local f103ebb712 = tonumber(d47d561b);
            if f103ebb712 and f103ebb712 > 0 then
                d2142e13c.size = f103ebb712
            end
        end});
        d831446f0:Input({Title = "范围透明度设置(0-1)", Value = "0.7", Callback = function(f89ac54d74)
            local d069fe = tonumber(f89ac54d74);
            if d069fe and d069fe >= 0 and d069fe <= 1 then
                d2142e13c.transparency = d069fe
            end
        end});
        d831446f0:Dropdown({Title = "选择范围颜色", Values = {"红色", "蓝色", "黄色", "绿色", "青色", "橙色", "紫色", "白色", "黑色", "彩虹色"}, Value = "红色", Callback = function(cc1a5)
            d2142e13c.color = cc1a5;
            d2142e13c.rainbow =(cc1a5 == "彩虹色")
        end});
        d831446f0:Dropdown({Title = "选择范围材质", Values = {"Neon", "Plastic", "Wood", "Slate", "Concrete", "Metal", "SmoothPlastic"}, Value = "Neon", Callback = function(dc9859)
            d2142e13c.material = dc9859
        end});
        d831446f0:Toggle({Title = "NPC范围", Default = false, Callback = function(f336ad) d2142e13c.affectNPC = f336ad
        end});
        d831446f0:Toggle({Title = "队伍检测", Default = false, Callback = function(e5a54) d2142e13c.teamCheck = e5a54
        end});
        d831446f0:Toggle({Title = "活体检测", Default = false, Callback = function(b68418) d2142e13c.checkCorpses = b68418
        end});
        d831446f0:Toggle({Title = "显示轮廓", Default = false, Callback = function(fb442f6c) d2142e13c.outline = fb442f6c
        end});
        d831446f0:Toggle({Title = "启用/禁用碰撞", Default = false, Callback = function(b0e4ce) d2142e13c.collision = b0e4ce
        end});
        d831446f0:Toggle({Title = "发光效果", Default = false, Callback = function(ecaa6) d2142e13c.glow = ecaa6
        end});
        d831446f0:Toggle({Title = "脉动效果", Default = false, Callback = function(d1798) d2142e13c.pulse = d1798
        end});
        local f12f47d2 = ae3e4:Tab({Title = "玩家", Icon = "user"});
        f12f47d2:Toggle({Title = "开启/关闭跳跃", Default = false, Callback = function(b7a2734396) bdea745.jumpEnabled = b7a2734396;
            if b7a2734396 then
                db467d19()
            else
                bacb6c3822()
            end
        end});
        f12f47d2:Slider({Title = "设置跳跃高度", Value = {Min = 50, Max = 400, Default = 50}, Callback = function(d9861dd) bdea745.jumpPower = d9861dd
        end});
        f12f47d2:Slider({Title = "设置跳跃倍数", Value = {Min = 1, Max = 10, Default = 1}, Callback = function(fb626) bdea745.jumpMultiplier = fb626
        end});
        f12f47d2:Toggle({Title = "无限跳跃", Default = false, Callback = function(d5bed94af6) bdea745.infiniteJump = d5bed94af6
        end});
        local cb7582 = f12f47d2:Toggle({Title = "飞行", Default = false, Callback = function(c4970ad8)
            if c4970ad8 then
                if tostring(game.PlaceId) == "104841616983113" then
                    pcall(function() f415b500("圣奥里有服务端反作弊，飞行属于高风险，建议小号，速度别拉满", 8)
                    end)
                end;
                ba9d2a()
            else
                c76922d()
            end
        end});
        c23df6df = cb7582;
        f12f47d2:Dropdown({Title = "飞行模式", Values = {"物理", "传送"}, Value = "物理", Callback = function(f0b2af) bdea745.flyMode = f0b2af;
            if bdea745.flyEnabled then
                c76922d();
                task.defer(function() ba9d2a()
                end)
            end
        end});
        f12f47d2:Slider({Title = "飞行速度", Value = {Min = 5, Max = 120, Default = 12}, Step = 1, Callback = function(dc9e7) bdea745.flySpeed = dc9e7
        end});
        f12f47d2:Toggle({Title = "悬浮飞行按钮", Default = false, Callback = function(a0ac9d63) a0634b = a0ac9d63;
            ae7ab2()
        end});
        f12f47d2:Toggle({Title = "走路加速", Default = false, Callback = function(d51777678) bdea745.walkEnabled = d51777678;
            if d51777678 then
                ad31f3d7()
            else
                e503a485b9()
            end
        end});
        f12f47d2:Slider({Title = "走路速度", Value = {Min = 16, Max = 500, Default = 200}, Step = 1, Callback = function(bc2c365f) bdea745.walkSpeed = bc2c365f
        end});
        f12f47d2:Toggle({Title = "穿墙", Default = false, Callback = function(ef60f3) bdea745.noclip = ef60f3;
            if ef60f3 then
                c66ac863()
            else
                da727()
            end
        end});
        f12f47d2:Toggle({Title = "载具飞行（飞车）", Default = false, Callback = function(a72f5e43)
            if a72f5e43 then
                cc7e2()
            else
                ccd497e4a3()
            end
        end});
        f12f47d2:Toggle({Title = "悬浮飞车按钮", Default = false, Callback = function(b6ba9) cbafb58c = b6ba9;
            af3561()
        end});
        if c42976 then
            local a36593d = ae3e4:Tab({Title = "警察功能", Icon = "handcuffs"});
            a36593d:Toggle({Title = "自动铐", Default = false, Callback = function(c9ce7bd8) a0a1e65a.autoCuff = c9ce7bd8;
                if c9ce7bd8 then
                    cc73c378bc()
                end
            end});
            a36593d:Toggle({Title = "自动传送", Default = false, Callback = function(e34ba2f) d3202.teleport = e34ba2f
            end});
            a36593d:Toggle({Title = "战斗检测", Default = false, Callback = function(b92c6732a7) d3202.combatCheck = b92c6732a7
            end});
            a36593d:Slider({Title = "范围", Value = {Min = 10, Max = 500, Default = 200}, Step = 5, Callback = function(bb187b646) d3202.range = bb187b646
            end});
            a36593d:Slider({Title = "间隔", Value = {Min = 0.1, Max = 3, Default = 0.5}, Step = 0.1, Callback = function(c60458f01) d3202.delay = c60458f01
            end})
        end;
        local e4bcdcac = ae3e4:Tab({Title = "ESP", Icon = "eye"});
        e4bcdcac:Toggle({Title = "玩家透视总开关", Default = false, Callback = function(e367d53b) f196ebe8c.enabled = e367d53b;
            if not e367d53b then
                for e29c894 in pairs(f196ebe8c.trackers) do
                    a4d158365(e29c894)
                end
            else
                ae4b0()
            end
        end});
        e4bcdcac:Toggle({Title = "显示名字", Default = true, Callback = function(ca2100) f196ebe8c.name = ca2100
        end});
        e4bcdcac:Toggle({Title = "显示距离", Default = true, Callback = function(e70517cce) f196ebe8c.distance = e70517cce
        end});
        e4bcdcac:Toggle({Title = "显示血量", Default = true, Callback = function(b68012f826) f196ebe8c.health = b68012f826
        end});
        e4bcdcac:Toggle({Title = "显示高亮", Default = true, Callback = function(e9bd50fba) f196ebe8c.highlight = e9bd50fba
        end});
        e4bcdcac:Toggle({Title = "显示追踪线", Default = false, Callback = function(b403d) f196ebe8c.tracer = b403d
        end});
        e4bcdcac:Dropdown({Title = "追踪线起点", Values = {"屏幕底部", "屏幕中心", "屏幕顶部"}, Value = "屏幕底部", Callback = function(a768d) f196ebe8c.tracerOrigin = a768d
        end});
        local ea3425 = {"逃犯", "厨师", "平民", "配送员", "农民", "消防员", "警察", "医护人员", "囚犯", "道路服务", "交通"};
        e4bcdcac:Dropdown({Title = "选择透视队伍", Values = ea3425, Value = ea3425, Multi = true, AllowNone = true, Callback = function(b341502697)
            for bb035 in pairs(f196ebe8c.selectedTeams) do
                f196ebe8c.selectedTeams[bb035] = false
            end;
            f196ebe8c.showFugitive = false;
            for eab8829, cb2b9 in ipairs(b341502697) do
                if cb2b9 == "逃犯" then
                    f196ebe8c.showFugitive = true
                else
                    for e70eda1cd, e95bd81b in pairs(d192e143) do
                        if e95bd81b == cb2b9 then
                            f196ebe8c.selectedTeams[e70eda1cd] = true
                        end
                    end
                end
            end;
            ae4b0()
        end});
        c527d85:OnClose(function() fbaaa8e = false;
            c527d85 = nil
        end);
        c527d85:OnDestroy(function() fbaaa8e = false;
            c527d85 = nil
        end)
    end;
    do
        local f548e8e = f587ca();
        if f548e8e.__NF_SPLASHED then
            b513558321()
        else
            f548e8e.__NF_SPLASHED = true;
            local e658e3aeb4 = nil;
            pcall(function() e658e3aeb4 = gethui()
            end);
            if not e658e3aeb4 then
                e658e3aeb4 = game:GetService("CoreGui")
            end;
            local c9263224 = Instance.new("ScreenGui");
            c9263224.Name = "NFSplash";
            c9263224.IgnoreGuiInset = true;
            c9263224.ResetOnSpawn = false;
            c9263224.DisplayOrder = 200;
            pcall(function() c9263224.Parent = e658e3aeb4
            end);
            if not c9263224.Parent then
                pcall(function() c9263224.Parent = d66b472b1:FindFirstChild("PlayerGui")
                end)
            end;
            if not c9263224.Parent then
                pcall(function() c9263224:Destroy()
                end);
                b513558321();
                f415b500("界面库加载完成", 4);
                return
            end;
            local bfb117f896 = Instance.new("Frame");
            bfb117f896.Size = UDim2.new(0, 660, 0, 480);
            bfb117f896.Position = UDim2.new(0.5, 0, 0.42, 0);
            bfb117f896.AnchorPoint = Vector2.new(0.5, 0.5);
            bfb117f896.BackgroundColor3 = Color3.fromRGB(9, 9, 11);
            bfb117f896.BackgroundTransparency = 0;
            bfb117f896.BorderSizePixel = 0;
            bfb117f896.Parent = c9263224;
            local bf032b0 = Instance.new("UICorner");
            bf032b0.CornerRadius = UDim.new(0, 18);
            bf032b0.Parent = bfb117f896;
            local cecd55ea6 = Instance.new("UIStroke");
            cecd55ea6.Color = Color3.fromRGB(34, 34, 40);
            cecd55ea6.Thickness = 1;
            cecd55ea6.Parent = bfb117f896;
            local ea6aefc = Instance.new("TextLabel");
            ea6aefc.Size = UDim2.new(0, 420, 0, 30);
            ea6aefc.Position = UDim2.new(0, 24, 0, 26);
            ea6aefc.BackgroundTransparency = 1;
            ea6aefc.Text = cf5e21;
            ea6aefc.TextXAlignment = Enum.TextXAlignment.Left;
            ea6aefc.Font = Enum.Font.GothamBlack;
            ea6aefc.TextSize = 24;
            ea6aefc.TextColor3 = Color3.fromRGB(238, 127, 180);
            ea6aefc.Parent = bfb117f896;
            local eb44e04e5 = Instance.new("TextLabel");
            eb44e04e5.Size = UDim2.new(0, 420, 0, 20);
            eb44e04e5.Position = UDim2.new(0, 24, 0, 58);
            eb44e04e5.BackgroundTransparency = 1;
            eb44e04e5.Text = "脚本加载器 · 冰蓝版";
            eb44e04e5.TextXAlignment = Enum.TextXAlignment.Left;
            eb44e04e5.Font = Enum.Font.GothamMedium;
            eb44e04e5.TextSize = 13;
            eb44e04e5.TextColor3 = Color3.fromRGB(138, 140, 148);
            eb44e04e5.Parent = bfb117f896;
            local f65375be2f = Instance.new("TextLabel");
            f65375be2f.Size = UDim2.new(0, 612, 0, 150);
            f65375be2f.Position = UDim2.new(0, 24, 0, 112);
            f65375be2f.BackgroundTransparency = 1;
            f65375be2f.RichText = true;
            f65375be2f.TextXAlignment = Enum.TextXAlignment.Left;
            f65375be2f.TextYAlignment = Enum.TextYAlignment.Top;
            f65375be2f.Font = Enum.Font.GothamMedium;
            f65375be2f.TextSize = 17;
            f65375be2f.TextWrapped = true;
            f65375be2f.TextColor3 = Color3.fromRGB(236, 238, 243);
            local b275fa2 = tostring(NFB_USER or(d66b472b1 and d66b472b1.DisplayName) or "玩家");
            local d65a13c = tostring(c092a.ver or "2026.11.29df");
            f65375be2f.Text = "尊敬的用户 <font color='#9ED8F5'>" .. b275fa2 .. "</font>\n您使用的 " .. cf5e21 .. " 当前版本号是: <font color='#9ED8F5'>" .. d65a13c .. "</font>\n<font color='#8B8F98'>脚本已就绪！</font>";
            f65375be2f.Parent = bfb117f896;
            local e7440 = Instance.new("TextButton");
            e7440.Size = UDim2.new(0, 96, 0, 40);
            e7440.Position = UDim2.new(0, 416, 0, 416);
            e7440.BackgroundColor3 = Color3.fromRGB(30, 30, 34);
            e7440.BorderSizePixel = 0;
            e7440.Text = "取消";
            e7440.Font = Enum.Font.GothamMedium;
            e7440.TextSize = 14;
            e7440.TextColor3 = Color3.fromRGB(228, 230, 236);
            e7440.AutoButtonColor = true;
            e7440.Parent = bfb117f896;
            local b72cf1 = Instance.new("UICorner");
            b72cf1.CornerRadius = UDim.new(0, 10);
            b72cf1.Parent = e7440;
            local d59c75 = Instance.new("TextButton");
            d59c75.Size = UDim2.new(0, 112, 0, 40);
            d59c75.Position = UDim2.new(0, 524, 0, 416);
            d59c75.BackgroundColor3 = Color3.fromRGB(62, 62, 68);
            d59c75.BorderSizePixel = 0;
            d59c75.Text = "→  执行";
            d59c75.Font = Enum.Font.GothamMedium;
            d59c75.TextSize = 14;
            d59c75.TextColor3 = Color3.fromRGB(244, 246, 250);
            d59c75.AutoButtonColor = true;
            d59c75.Parent = bfb117f896;
            local c471c83 = Instance.new("UICorner");
            c471c83.CornerRadius = UDim.new(0, 10);
            c471c83.Parent = d59c75;
            task.delay(9, function()
                if c9263224.Parent then
                    pcall(function() c9263224:Destroy()
                    end);
                    pcall(function() b513558321()
                    end);
                    f415b500("脚本已就绪", 5)
                end
            end);
            d59c75.MouseButton1Click:Connect(function() pcall(function() c9263224:Destroy()
                end);
                b513558321();
                f415b500("欢迎 " .. b275fa2 .. "，脚本已就绪", 6)
            end);
            e7440.MouseButton1Click:Connect(function() pcall(function() c9263224:Destroy()
                end);
                pcall(function() c527d85 = nil;
                    d81b7:Destroy()
                end)
            end)
        end
    end
end;
function bc2813(b862e692fc, b9d1f8a)
    local f37a4 = b61920a4a;
    local b5f556 = {minutes = "∞", role = "创作者", color = "青色", animate = true, roleH = 27, minSize = 24};
    local c43b24983 = {purple = {a = Color3.fromRGB(18, 75, 140), b = Color3.fromRGB(103, 167, 240), c = Color3.fromRGB(210, 229, 250), stroke = Color3.fromRGB(128,
        181, 242), shine = Color3.fromRGB(223, 237, 252)}, gold = {a = Color3.fromRGB(117, 79, 13), b = Color3.fromRGB(251, 190, 84), c = Color3.fromRGB(253, 231,
        192), stroke = Color3.fromRGB(250, 182, 65), shine = Color3.fromRGB(254, 242, 221)}, red = {a = Color3.fromRGB(120, 10, 20), b = Color3.fromRGB(255, 70, 90)
        , c = Color3.fromRGB(212, 239, 243), stroke = Color3.fromRGB(255, 90, 110), shine = Color3.fromRGB(232, 246, 248)}, cyan = {a = Color3.fromRGB(0, 90, 120),
        b = Color3.fromRGB(60, 220, 255), c = Color3.fromRGB(200, 250, 255), stroke = Color3.fromRGB(90, 230, 255), shine = Color3.fromRGB(220, 252, 255)}, white = {
        a = Color3.fromRGB(141, 148, 159), b = Color3.fromRGB(255, 255, 255), c = Color3.fromRGB(255, 255, 255), stroke = Color3.fromRGB(217, 219, 223), shine = Color3.fromRGB(255,
        255, 255)}};
    local function abc58d()
        return c43b24983[b5f556.color] or c43b24983.purple
    end;
    local function b7c03de65(c77fa5)
        return ColorSequence.new({ColorSequenceKeypoint.new(0, c77fa5.a), ColorSequenceKeypoint.new(0.25, c77fa5.b), ColorSequenceKeypoint.new(0.5, c77fa5.c),
            ColorSequenceKeypoint.new(0.75, c77fa5.b), ColorSequenceKeypoint.new(1, c77fa5.a)})
    end;
    local function e94b6db()
        local cb8b38f5 = f37a4.Character;
        local a6d38cbf44 = cb8b38f5 and cb8b38f5:FindFirstChild("Head");
        local cb517 = a6d38cbf44 and a6d38cbf44:FindFirstChild("CustomOverheadTag");
        return cb517 and cb517:FindFirstChild("Container")
    end;
    local function f30f9227()
        for dd0adc732, d7a9e364 in ipairs(f98570d19:GetPlayers()) do
            if d7a9e364 ~= f37a4 and d7a9e364.Character and d7a9e364.Character:FindFirstChild("Head") then
                local e9ff1a3 = d7a9e364.Character.Head:FindFirstChild("CustomOverheadTag");
                local c5c85a85 = e9ff1a3 and e9ff1a3:FindFirstChild("Container");
                local af7fdb754 = c5c85a85 and c5c85a85:FindFirstChild("Role");
                if af7fdb754 and af7fdb754:FindFirstChild("StyleFx") and af7fdb754.StyleFx:FindFirstChild("Glow") then
                    return af7fdb754
                end
            end
        end
    end;
    local function da447a(e8e63e82dc, c5edcb87, d844597f07)
        if e8e63e82dc:IsA("UIGradient") then
            e8e63e82dc.Color = d844597f07
        end;
        if e8e63e82dc:IsA("UIStroke") then
            e8e63e82dc.Color = c5edcb87.stroke
        end;
        if e8e63e82dc:IsA("ImageLabel") and e8e63e82dc.Image ~= "" then
            e8e63e82dc.ImageColor3 = c5edcb87.b
        end;
        for f5d9561aa, ddad0 in ipairs(e8e63e82dc:GetChildren()) do
            da447a(ddad0, c5edcb87, d844597f07)
        end
    end;
    local function e132e483e(a0a11f1c12)
        local ea9910262 = a0a11f1c12:FindFirstChild("Role");
        if ea9910262 and not(ea9910262:FindFirstChild("StyleFx") and ea9910262.StyleFx:FindFirstChild("Glow")) then
            local c1783950 = f30f9227();
            if c1783950 then
                ea9910262:Destroy();
                ea9910262 = nil
            end
        end;
        if not ea9910262 then
            local fb0fc20c31 = f30f9227();
            if fb0fc20c31 then
                ea9910262 = fb0fc20c31:Clone();
                ea9910262.Parent = a0a11f1c12
            else
                ea9910262 = Instance.new("TextLabel");
                ea9910262.Name = "Role";
                ea9910262.BackgroundTransparency = 1;
                ea9910262.BorderSizePixel = 0;
                ea9910262.Font = Enum.Font.FredokaOne;
                ea9910262.TextScaled = true;
                ea9910262.TextColor3 = Color3.new(1, 1, 1);
                ea9910262.ZIndex = 2;
                ea9910262.Parent = a0a11f1c12;
                local a4a7ad = Instance.new("Frame");
                a4a7ad.Name = "StyleFx";
                a4a7ad.BackgroundTransparency = 1;
                a4a7ad.Size = UDim2.fromScale(1, 1);
                a4a7ad.Position = UDim2.fromScale(0.5, 0.5);
                a4a7ad.AnchorPoint = Vector2.new(0.5, 0.5);
                a4a7ad.Parent = ea9910262;
                for d771d41a2, ea1c24cd5f in ipairs({"Outer", "Main", "Shine"}) do
                    local cdc06 = Instance.new("TextLabel");
                    cdc06.Name = ea1c24cd5f;
                    cdc06.BackgroundTransparency = 1;
                    cdc06.BorderSizePixel = 0;
                    cdc06.Font = Enum.Font.FredokaOne;
                    cdc06.TextScaled = true;
                    cdc06.Size = UDim2.fromScale(1, 1);
                    cdc06.Position = UDim2.fromScale(0.5, 0.5);
                    cdc06.AnchorPoint = Vector2.new(0.5, 0.5);
                    cdc06.ZIndex = 4 + d771d41a2;
                    cdc06.Parent = a4a7ad;
                    local b1979f8 = Instance.new("UIStroke");
                    b1979f8.Parent = cdc06;
                    b1979f8.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
                end
            end
        end;
        ea9910262.LayoutOrder = - 5;
        local b66a4bcfc = tonumber(b5f556.roleH) or 27;
        ea9910262.Size = UDim2.fromOffset(math.floor(b66a4bcfc * 11.1 + 0.5), b66a4bcfc);
        ea9910262.Position = UDim2.fromScale(0.5, 0);
        ea9910262.AnchorPoint = Vector2.new(0.5, 0);
        return ea9910262
    end;
    local function f68f7(ea4b55f48)
        local ceccb468c = abc58d();
        local f2fa8 = b7c03de65(ceccb468c);
        ea4b55f48.Text = b5f556.role;
        local eaf3a5b2f8 = ea4b55f48:FindFirstChild("UIGradient");
        if not eaf3a5b2f8 then
            eaf3a5b2f8 = Instance.new("UIGradient");
            eaf3a5b2f8.Parent = ea4b55f48
        end;
        eaf3a5b2f8.Color = f2fa8;
        local e3716a9feb = ea4b55f48:FindFirstChild("StyleFx");
        if e3716a9feb then
            pcall(da447a, ea4b55f48, ceccb468c, f2fa8);
            for d32ed878, a54ad2 in ipairs({"Outer", "Main", "Shine"}) do
                local f7f31553 = e3716a9feb:FindFirstChild(a54ad2);
                if f7f31553 then
                    f7f31553.Text = b5f556.role;
                    f7f31553.TextColor3 =(a54ad2 == "Outer") and ceccb468c.stroke or Color3.new(1, 1, 1)
                end
            end
        end
    end;
    local function faf725b()
        if type(getgenv) == "function" then
            return getgenv()
        end;
        return _G
    end;
    local e32f056e0 =((faf725b().__NF_HEADTAG or 0) + 1);
    faf725b().__NF_HEADTAG = e32f056e0;
    task.spawn(function()
        local b32699dfb = os.clock();
        local d55df;
        while faf725b().__NF_HEADTAG == e32f056e0 do
            local cd64e9 = e94b6db();
            if cd64e9 then
                local acc522 = cd64e9:FindFirstChild("Minutes");
                if acc522 and acc522:IsA("TextLabel") then
                    local ee6a047a7c =(b5f556.minutes == "∞" or b5f556.minutes == "") and "∞ MINUTES" or(tostring(b5f556.minutes) .. " MINUTES");
                    if acc522.Text ~= ee6a047a7c then
                        acc522.Text = ee6a047a7c
                    end;
                    if acc522.TextScaled then
                        acc522.TextScaled = false
                    end;
                    if acc522.TextSize ~= b5f556.minSize then
                        acc522.TextSize = b5f556.minSize
                    end;
                    if acc522.AutomaticSize ~= Enum.AutomaticSize.X then
                        acc522.AutomaticSize = Enum.AutomaticSize.X
                    end;
                    if acc522.TextXAlignment ~= Enum.TextXAlignment.Center then
                        acc522.TextXAlignment = Enum.TextXAlignment.Center
                    end;
                    local acbd4f = acc522:FindFirstChildOfClass("UITextSizeConstraint");
                    if acbd4f and acbd4f.MaxTextSize < b5f556.minSize then
                        acbd4f.MaxTextSize = b5f556.minSize + 4
                    end
                end;
                local bb1920b = e132e483e(cd64e9);
                local e1bb0f9fe8 = b5f556.role .. "|" .. b5f556.color .. "|" .. tostring(b5f556.roleH) .. "|" .. tostring(b5f556.minSize);
                if bb1920b and e1bb0f9fe8 ~= d55df then
                    d55df = e1bb0f9fe8;
                    pcall(f68f7, bb1920b)
                end;
                if bb1920b and b5f556.animate then
                    local e60ea = os.clock() - b32699dfb;
                    local d499e09 = bb1920b:FindFirstChild("UIGradient");
                    if d499e09 then
                        d499e09.Rotation =(e60ea * 70) % 360
                    end;
                    local a5aefe = bb1920b:FindFirstChild("StyleFx");
                    if a5aefe then
                        local f57028ff, e620a2cfc5, adb9702 = a5aefe:FindFirstChild("Main"), a5aefe:FindFirstChild("Shine"), a5aefe:FindFirstChild("Outer");
                        local d0bd4f0 = abc58d();
                        if f57028ff then
                            local cbb638a8fd = f57028ff:FindFirstChild("UIGradient");
                            if cbb638a8fd then
                                cbb638a8fd.Rotation =(- e60ea * 55) % 360
                            end;
                            local ea70e14a0a = f57028ff:FindFirstChild("UIStroke");
                            if ea70e14a0a then
                                ea70e14a0a.Transparency = 0.05 + 0.25 *(0.5 + 0.5 * math.sin(e60ea * 2.4))
                            end
                        end;
                        if e620a2cfc5 then
                            local fb39f6c1 = e620a2cfc5:FindFirstChild("UIGradient");
                            if fb39f6c1 then
                                fb39f6c1.Offset = Vector2.new(math.sin(e60ea * 1.8) * 0.7, 0)
                            end;
                            e620a2cfc5.TextTransparency = 0.15 + 0.35 *(0.5 + 0.5 * math.sin(e60ea * 3.2))
                        end;
                        if adb9702 then
                            local b1b66b0f3 = adb9702:FindFirstChild("UIStroke");
                            if b1b66b0f3 then
                                b1b66b0f3.Thickness = 2 + math.sin(e60ea * 2.6) * 0.6
                            end
                        end
                    end
                end
            end;
            d994902.RenderStepped:Wait()
        end
    end);
    local c6b5a02 = {["紫色"] = "purple",["红色"] = "red",["金色"] = "gold",["青色"] = "cyan",["白色"] = "white"};
    local f41742fb7 = b862e692fc:Tab({Title = "头顶标签", Icon = "tag", Locked = false});
    f41742fb7:Paragraph({Title = "头顶称号", Desc = "改完即时生效，游戏里自带称号的服才生效", Image = "tag", ImageSize = 28});
    f41742fb7:Input({Title = "称号文字", Value = "创作者", PlaceholderText = "输入称号文字", Callback = function(c814a8)
        if type(c814a8) == "string" and c814a8 ~= "" then
            b5f556.role = c814a8
        end
    end});
    f41742fb7:Input({Title = "显示时长", Value = "∞", PlaceholderText = "∞ 或数字", Callback = function(e303bde63) b5f556.minutes =(type(e303bde63) == "string" and e303bde63 ~= "")
        and e303bde63 or "∞"
    end});
    f41742fb7:Slider({Title = "称号字号", Value = {Min = 12, Max = 60, Default = 27}, Callback = function(bfbbe) b5f556.roleH = math.floor(bfbbe + 0.5)
    end});
    f41742fb7:Slider({Title = "时长字号", Value = {Min = 10, Max = 48, Default = 24}, Callback = function(eb515e) b5f556.minSize = math.floor(eb515e + 0.5)
    end});
    f41742fb7:Dropdown({Title = "配色", Values = {"紫色", "金色", "红色", "青色", "白色"}, Value = "紫色", Callback = function(a5eaab) b5f556.color = c6b5a02[a5eaab] or "purple"
    end});
    f41742fb7:Toggle({Title = "流光动画", Default = true, Callback = function(a0a695b54a) b5f556.animate = a0a695b54a
    end});
    f41742fb7:Button({Title = "恢复默认称号", Icon = "clock", Callback = function() b5f556.role = "创作者";
        b5f556.minutes = "∞";
        b5f556.color = "青色";
        b5f556.roleH = 27;
        b5f556.minSize = 24;
        f415b500("头顶标签已恢复默认")
    end})
end;
local NFXa = function()
    local Players = game:GetService("Players")
    local CoreGui = game:GetService("CoreGui")
    local Lighting = game:GetService("Lighting")
    local StarterGui = game:GetService("StarterGui")
    local RunService = game:GetService("RunService")
    local UserInputService = game:GetService("UserInputService")
    local HttpService = game:GetService("HttpService")
    local SoundService = game:GetService("SoundService")
    local TweenService = game:GetService("TweenService")
    local TeleportService = game:GetService("TeleportService")
    local TextChatService = game:GetService("TextChatService")
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local MarketplaceService = game:GetService("MarketplaceService")
    local ProximityPromptService = game:GetService("ProximityPromptService")
    local VirtualInputManager = Instance.new("VirtualInputManager")
    local VirtualUser = cloneref and cloneref(game:GetService("VirtualUser")) or game:GetService("VirtualUser")
    local LocalPlayer = Players.LocalPlayer
    local Camera = workspace.CurrentCamera
    local Mouse = LocalPlayer:GetMouse()
    local ESPLibrary =(function()
        local groups = {}
        local function clearTag(tag)
            local g = groups[tag]
            if g then
                for i = 1, # g do
                    pcall(function() g[i]:Destroy()
                    end)
                end
                groups[tag] = nil
            end
        end
        local function add(model, name, color, dist, tag)
            if not model or not model.Parent then
                return
            end
            tag = tag or "default" groups[tag] = groups[tag] or {}
            local okHl, hl = pcall(function()
                local h = Instance.new("Highlight") h.FillColor = color or Color3.new(1, 1, 1) h.OutlineColor = color or Color3.new(1, 1, 1) h.FillTransparency = 0.55 h.OutlineTransparency = 0 h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop h.Adornee = model h.Parent = model
                return h
            end)
            if okHl and hl then
                groups[tag][# groups[tag] + 1] = hl
            end
            local okBb, bb = pcall(function()
                local b = Instance.new("BillboardGui") b.Adornee = model b.Size = UDim2.new(0, 150, 0, 30) b.StudsOffset = Vector3.new(0, 3.2, 0) b.AlwaysOnTop = true b.MaxDistance = dist or 200 b.Parent = model
                local t = Instance.new("TextLabel") t.Size = UDim2.new(1, 0, 1, 0) t.BackgroundTransparency = 1 t.Text = tostring(name) t.TextColor3 = color or Color3.new(1,
                    1, 1) t.TextStrokeTransparency = 0.35 t.TextScaled = true t.Parent = b
                return b
            end)
            if okBb and bb then
                groups[tag][# groups[tag] + 1] = bb
            end
        end
        return {Add = add, Clear = clearTag, Remove = clearTag}
    end)()
    local NFCore = {} do
        local Players = game:GetService("Players")
        local UIS = game:GetService("UserInputService")
        local ACCENT = Color3.fromRGB(116, 229, 244)
        local BG = Color3.fromRGB(11, 20, 33)
        local PANEL = Color3.fromRGB(19, 33, 53)
        local LINE = Color3.fromRGB(58, 76, 96)
        local TEXT = Color3.fromRGB(238, 244, 250)
        local SUB = Color3.fromRGB(158, 173, 190)
        local function mk(class, props, parent)
            local o = Instance.new(class)
            for k, v in pairs(props or {}) do
                pcall(function() o[k] = v
                end)
            end
            if parent then
                o.Parent = parent
            end
            return o
        end
        local function corner(o, r)
            local c = Instance.new("UICorner") c.CornerRadius = UDim.new(0, r or 6) c.Parent = o
            return c
        end
        local function stroke(o, color, t)
            local s = Instance.new("UIStroke") s.Color = color or LINE s.Thickness = t or 1 s.Parent = o
            return s
        end
        local function parse(...)
            local nums, strs, tabs, bools, cb, enum = {}, {}, {}, {}, nil, nil
            for i = 1, select("#", ...) do
                local v = select(i, ...)
                local t = type(v)
                if t == "number" then
                    table.insert(nums, v)
                elseif t == "string" then
                    table.insert(strs, v)
                elseif t == "boolean" then
                    table.insert(bools, v)
                elseif t == "table" then
                    table.insert(tabs, v)
                elseif t == "function" then
                    cb = v
                elseif typeof then
                    local okE, isE = pcall(function()
                        return typeof(v) == "EnumItem"
                    end)
                    if okE and isE then
                        enum = v
                    end
                end
            end
            return nums, strs, tabs, bools, cb, enum
        end
        local function titleOf(t1, strs)
            if type(t1) == "table" then
                if type(t1.Title) == "string" then
                    return t1.Title
                end
                if type(t1.Name) == "string" then
                    return t1.Name
                end
            end
            return(strs and strs[1]) or ""
        end
        local screenGui = mk("ScreenGui", {Name = "NFCore", ResetOnSpawn = false, IgnoreGuiInset = true, ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
            DisplayOrder = 20}, nil) pcall(function()
            local parent = nil
            if type(gethui) == "function" then
                parent = gethui()
            end
            screenGui.Parent = parent or game:GetService("CoreGui")
        end)
        local notifHolder = mk("Frame", {Name = "Notifs", Size = UDim2.new(0, 300, 1, - 40), Position = UDim2.new(1, - 310, 0, 20), BackgroundTransparency = 1},
            screenGui) mk("UIListLayout", {Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, HorizontalAlignment = Enum.HorizontalAlignment.Right},
            notifHolder)
        local function pushNotify(title, text, dur) pcall(function()
                local card = mk("Frame", {Size = UDim2.new(1, 0, 0, 54), BackgroundColor3 = PANEL, BackgroundTransparency = 0.05, BorderSizePixel = 0},
                    notifHolder) corner(card, 8) stroke(card, LINE) mk("Frame", {Size = UDim2.new(0, 3, 1, - 14), Position = UDim2.new(0, 0, 0, 7), BackgroundColor3 = ACCENT,
                    BorderSizePixel = 0}, card) mk("TextLabel", {Size = UDim2.new(1, - 20, 0, 18), Position = UDim2.new(0, 12, 0, 8), BackgroundTransparency = 1,
                    Text = tostring(title or "NF"), TextColor3 = ACCENT, Font = Enum.Font.GothamBold, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left},
                    card) mk("TextLabel", {Size = UDim2.new(1, - 20, 0, 24), Position = UDim2.new(0, 12, 0, 26), BackgroundTransparency = 1, Text = tostring(text or "")
                    , TextColor3 = TEXT, Font = Enum.Font.Gotham, TextSize = 12, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left}, card) task.delay(math.max(tonumber(dur)
                    or 3, 1), function() pcall(function() card:Destroy()
                    end)
                end)
            end)
        end
        NFCore.Notify = pushNotify NFCore.flags = setmetatable({}, {__index = function(_, k)
            local low = string.lower(tostring(k))
            if low:find("distance") or low:find("range") or low:find("radius") or low:find("height") or low:find("speed") or low:find("strength") or low:find("max")
                or low:find("torque") or low:find("ping") or low:find("delay") then
                return 0
            end
            if low:find("name") then
                return "用户名(UserName)"
            end
            return false
        end})
        local activeScroll = nil
        local tabRecords = {}
        local function makeRow(parent)
            local r = mk("Frame", {Size = UDim2.new(1, - 12, 0, 32), BackgroundColor3 = Color3.fromRGB(14, 26, 43), BackgroundTransparency = 0.42,
                BorderSizePixel = 0}, parent) corner(r, 6)
            return r
        end
        local function makeSection(scroll, hideHead)
            local frame = mk("Frame", {Size = UDim2.new(1, - 10, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = Color3.fromRGB(24, 42, 66),
                BackgroundTransparency = 0.15, BorderSizePixel = 0}, scroll) corner(frame, 7) stroke(frame, Color3.fromRGB(42, 63, 95)) mk("UIListLayout", {Padding = UDim.new(0,
                4), SortOrder = Enum.SortOrder.LayoutOrder}, frame) mk("UIPadding", {PaddingTop = UDim.new(0, 5), PaddingBottom = UDim.new(0, 5), PaddingLeft = UDim.new(0,
                6), PaddingRight = UDim.new(0, 6)}, frame)
            local head = mk("TextButton", {Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, LayoutOrder = 0},
                frame)
            if hideHead then
                head.Size = UDim2.new(1, 0, 0, 0) head.Visible = false
            end
            local label = mk("TextLabel", {Size = UDim2.new(1, - 26, 1, 0), BackgroundTransparency = 1, Text = "", TextColor3 = ACCENT, Font = Enum.Font.GothamBold,
                TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left}, head)
            local arrow = mk("TextLabel", {Size = UDim2.new(0, 18, 1, 0), Position = UDim2.new(1, - 18, 0, 0), BackgroundTransparency = 1, Text = "–",
                TextColor3 = SUB, Font = Enum.Font.GothamBold, TextSize = 14}, head)
            local body = mk("Frame", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = 1}, frame)
                mk("UIListLayout", {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}, body)
            local api = {} function api.setTitle(v) label.Text = tostring(v)
            end
            head.MouseButton1Click:Connect(function() body.Visible = not body.Visible arrow.Text = body.Visible and "–" or "+"
            end) function api.Toggle(...)
                local nums, strs, tabs, bools, cb = parse(...)
                local t1 = tabs[1]
                local ttl = titleOf(t1, strs)
                local def = false
                if type(t1) == "table" and type(t1.Default) == "boolean" then
                    def = t1.Default
                elseif # bools > 0 then
                    def = bools[1]
                end
                local callback = cb
                if type(t1) == "table" and type(t1.Callback) == "function" then
                    callback = t1.Callback
                end
                local r = makeRow(body) mk("TextLabel", {Size = UDim2.new(1, - 76, 1, 0), Position = UDim2.new(0, 10, 0, 0), BackgroundTransparency = 1, Text = ttl,
                    TextColor3 = TEXT, Font = Enum.Font.Gotham, TextSize = 12.5, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd},
                    r)
                local track = mk("Frame", {Size = UDim2.new(0, 40, 0, 20), Position = UDim2.new(1, - 52, 0.5, - 10), BackgroundColor3 = Color3.fromRGB(44, 60,
                    82), BorderSizePixel = 0}, r) corner(track, 10)
                local knob = mk("Frame", {Size = UDim2.new(0, 16, 0, 16), Position = UDim2.new(0, 2, 0.5, - 8), BackgroundColor3 = Color3.fromRGB(200, 215, 230)
                    , BorderSizePixel = 0}, track) corner(knob, 8)
                local btn = mk("TextButton", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = ""}, track)
                local state = def
                local function apply(v, silent) state = v track.BackgroundColor3 = v and ACCENT or Color3.fromRGB(44, 60, 82) knob.Position = v and UDim2.new(1,
                    - 18, 0.5, - 8) or UDim2.new(0, 2, 0.5, - 8)
                    if not silent and callback then
                        task.spawn(function() pcall(callback, v)
                        end)
                    end
                end
                btn.MouseButton1Click:Connect(function() apply(not state)
                end) apply(def, true)
                local proxy = {} proxy.Set = function(_, v) apply(v)
                end
                proxy.Get = function()
                    return state
                end
                return proxy
            end
            function api.Slider(...)
                local nums, strs, tabs, bools, cb = parse(...)
                local t1 = tabs[1]
                local ttl = titleOf(t1, strs)
                local def = nums[1] or 0
                local mn = nums[2] or 0
                local mx = nums[3] or 100
                if mx <= mn then
                    mx = mn + 100
                end
                local callback = cb
                if type(t1) == "table" then
                    if type(t1.Default) == "number" then
                        def = t1.Default
                    end
                    if type(t1.Min) == "number" then
                        mn = t1.Min
                    end
                    if type(t1.Max) == "number" then
                        mx = t1.Max
                    end
                    if type(t1.Callback) == "function" then
                        callback = t1.Callback
                    end
                end
                local r = mk("Frame", {Size = UDim2.new(1, - 12, 0, 42), BackgroundColor3 = Color3.fromRGB(14, 26, 43), BackgroundTransparency = 0.42,
                    BorderSizePixel = 0}, body) corner(r, 6) mk("TextLabel", {Size = UDim2.new(1, - 70, 0, 18), Position = UDim2.new(0, 10, 0, 4),
                    BackgroundTransparency = 1, Text = ttl, TextColor3 = TEXT, Font = Enum.Font.Gotham, TextSize = 12.5, TextXAlignment = Enum.TextXAlignment.Left},
                    r)
                local valLabel = mk("TextLabel", {Size = UDim2.new(0, 58, 0, 18), Position = UDim2.new(1, - 64, 0, 4), BackgroundTransparency = 1, Text = tostring(def)
                    , TextColor3 = ACCENT, Font = Enum.Font.GothamBold, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Right}, r)
                local track = mk("Frame", {Size = UDim2.new(1, - 20, 0, 8), Position = UDim2.new(0, 10, 0, 28), BackgroundColor3 = Color3.fromRGB(44, 60, 82),
                    BorderSizePixel = 0}, r) corner(track, 4)
                local fill = mk("Frame", {Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = ACCENT, BorderSizePixel = 0}, track) corner(fill, 4)
                local btn = mk("TextButton", {Size = UDim2.new(1, 14, 1, 16), Position = UDim2.new(0, - 7, 0, - 8), BackgroundTransparency = 1, Text = ""},
                    track)
                local cur = def
                local dragging = false
                local function applyPos(a) cur = mn +(mx - mn) * a
                    if mx - mn > 20 then
                        cur = math.floor(cur + 0.5)
                    else
                        cur = math.floor(cur * 100 + 0.5) / 100
                    end
                    fill.Size = UDim2.new(a, 0, 1, 0) valLabel.Text = tostring(cur)
                    if callback then
                        task.spawn(function() pcall(callback, cur)
                        end)
                    end
                end
                btn.MouseButton1Down:Connect(function() dragging = true
                end) UIS.InputChanged:Connect(function(input)
                    if dragging and(input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                        local w = track.AbsoluteSize.X
                        if w > 2 then
                            applyPos(math.clamp((input.Position.X - track.AbsolutePosition.X) / w, 0, 1))
                        end
                    end
                end) UIS.InputEnded:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        dragging = false
                    end
                end) task.spawn(function() task.wait(0.25) pcall(function() fill.Size = UDim2.new(math.clamp((cur - mn) /(mx - mn), 0, 1), 0, 1, 0)
                    end)
                end)
                local proxy = {} proxy.Set = function(_, v) cur = v pcall(function() fill.Size = UDim2.new(math.clamp((v - mn) /(mx - mn), 0, 1), 0, 1, 0)
                    end) valLabel.Text = tostring(v)
                end
                proxy.Get = function()
                    return cur
                end
                return proxy
            end
            function api.Dropdown(...)
                local nums, strs, tabs, bools, cb = parse(...)
                local t1 = tabs[1]
                local ttl = titleOf(t1, strs)
                local values = nil
                for _, tv in ipairs(tabs) do
                    if type(tv) == "table" and type(tv.Values) == "table" then
                        values = tv.Values
                    end
                end
                if not values then
                    for _, tv in ipairs(tabs) do
                        if type(tv) == "table" and # tv > 0 then
                            values = tv
                        end
                    end
                end
                values = values or {}
                local callback = cb
                if type(t1) == "table" and type(t1.Callback) == "function" then
                    callback = t1.Callback
                end
                local def = ""
                if type(t1) == "table" and t1.Value ~= nil then
                    def = tostring(t1.Value)
                elseif # values > 0 then
                    if # nums > 0 and values[nums[1]] then
                        def = tostring(values[nums[1]])
                    else
                        def = tostring(values[1])
                    end
                end
                local r = makeRow(body) mk("TextLabel", {Size = UDim2.new(0.5, - 14, 1, 0), Position = UDim2.new(0, 10, 0, 0), BackgroundTransparency = 1, Text = ttl,
                    TextColor3 = TEXT, Font = Enum.Font.Gotham, TextSize = 12.5, TextXAlignment = Enum.TextXAlignment.Left}, r)
                local box = mk("TextButton", {Size = UDim2.new(0.46, 0, 0, 24), Position = UDim2.new(0.52, 0, 0.5, - 12), BackgroundColor3 = Color3.fromRGB(30,
                    48, 72), BorderSizePixel = 0, Text = def, TextColor3 = ACCENT, Font = Enum.Font.Gotham, TextSize = 12, AutoButtonColor = false}, r) corner(box,
                    6) stroke(box, LINE)
                local list = mk("ScrollingFrame", {Size = UDim2.new(0, 180, 0, 120),}, nil)
                local function rebuild()
                    for _, child in ipairs(list:GetChildren()) do
                        if child:IsA("TextButton") then
                            child:Destroy()
                        end
                    end
                    local h = 0
                    for i, v in ipairs(values) do
                        local b = mk("TextButton", {Size = UDim2.new(1, 0, 0, 24), Position = UDim2.new(0, 0, 0, h), BackgroundColor3 = Color3.fromRGB(18, 32,
                            52), BorderSizePixel = 0, Text = tostring(v), TextColor3 = TEXT, Font = Enum.Font.Gotham, TextSize = 12, AutoButtonColor = true}, list)
                            h = h + 24 b.MouseButton1Click:Connect(function() box.Text = tostring(v) list.Visible = false
                            if callback then
                                task.spawn(function() pcall(callback, v)
                                end)
                            end
                        end)
                    end
                    list.CanvasSize = UDim2.new(0, 0, 0, h)
                end
                rebuild()
                local holder = mk("Frame", {Size = UDim2.new(0, 180, 0, 124), BackgroundColor3 = Color3.fromRGB(15, 27, 44), BorderSizePixel = 0, Visible = false,
                    ZIndex = 60}, screenGui) corner(holder, 6) stroke(holder, LINE) list.Parent = holder list.Size = UDim2.new(1, 0, 1, 0) list.BackgroundTransparency = 1 list.BorderSizePixel = 0 list.ScrollBarThickness = 4 list.ZIndex = 61
                local function placeList()
                    local ap = box.AbsolutePosition
                    local sz = box.AbsoluteSize holder.Position = UDim2.new(0, ap.X, 0, ap.Y + sz.Y + 2)
                end
                box.MouseButton1Click:Connect(function() holder.Visible = not holder.Visible
                    if holder.Visible then
                        placeList()
                    end
                end) UIS.InputBegan:Connect(function(input, gp)
                    if holder.Visible and not gp and input.UserInputType == Enum.UserInputType.MouseButton1 then
                        local mp = UIS:GetMouseLocation()
                        local ap = holder.AbsolutePosition
                        if mp.X < ap.X or mp.Y < ap.Y or mp.X > ap.X + holder.AbsoluteSize.X or mp.Y > ap.Y + holder.AbsoluteSize.Y then
                            if mp.X < box.AbsolutePosition.X or mp.Y < box.AbsolutePosition.Y or mp.X > box.AbsolutePosition.X + box.AbsoluteSize.X or mp.Y > box.AbsolutePosition.Y + box.AbsoluteSize.Y then
                                holder.Visible = false
                            end
                        end
                    end
                end)
                local proxy = {} proxy.Set = function(_, v) box.Text = tostring(v)
                end
                proxy.Refresh = function(_, nv)
                    if type(nv) == "table" then
                        values = nv rebuild()
                    end
                end
                proxy.Get = function()
                    return box.Text
                end
                return proxy
            end
            function api.Button(...)
                local nums, strs, tabs, bools, cb = parse(...)
                local t1 = tabs[1]
                local ttl = titleOf(t1, strs)
                local callback = cb
                if type(t1) == "table" and type(t1.Callback) == "function" then
                    callback = t1.Callback
                end
                local r = mk("TextButton", {Size = UDim2.new(1, - 12, 0, 30), BackgroundColor3 = Color3.fromRGB(30, 48, 72), BorderSizePixel = 0, Text = ttl,
                    TextColor3 = ACCENT, Font = Enum.Font.GothamMedium, TextSize = 12.5, AutoButtonColor = false}, body) corner(r, 6)
                local st = stroke(r, Color3.fromRGB(42, 63, 95)) r.MouseEnter:Connect(function() st.Color = ACCENT
                end) r.MouseLeave:Connect(function() st.Color = Color3.fromRGB(42, 63, 95)
                end) r.MouseButton1Click:Connect(function()
                    if callback then
                        task.spawn(function() pcall(callback)
                        end)
                    end
                end)
                return r
            end
            function api.Label(...)
                local nums, strs, tabs, bools, cb = parse(...)
                local t1 = tabs[1]
                local txt = titleOf(t1, strs)
                local l = mk("TextLabel", {Size = UDim2.new(1, - 12, 0, 22), BackgroundTransparency = 1, Text = tostring(txt), TextColor3 = SUB, Font = Enum.Font.Gotham,
                    TextSize = 12, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left}, body)
                local proxy = {} proxy.Set = function(_, v) l.Text = tostring(v)
                end
                return proxy
            end
            function api.Paragraph(...)
                local nums, strs, tabs, bools, cb = parse(...)
                local t1 = tabs[1]
                local ttl = ""
                local desc = ""
                if type(t1) == "table" then
                    ttl = type(t1.Title) == "string" and t1.Title or "" desc = type(t1.Desc) == "string" and t1.Desc or(type(t1.Content) == "string" and t1.Content or "")
                else
                    ttl = strs[1] or "" desc = strs[2] or ""
                end
                local r = mk("Frame", {Size = UDim2.new(1, - 12, 0, desc ~= "" and 54 or 30), BackgroundColor3 = Color3.fromRGB(14, 26, 43),
                    BackgroundTransparency = 0.42, BorderSizePixel = 0}, body) corner(r, 6) mk("TextLabel", {Size = UDim2.new(1, - 16, 0, 18), Position = UDim2.new(0,
                    10, 0, 5), BackgroundTransparency = 1, Text = ttl, TextColor3 = ACCENT, Font = Enum.Font.GothamBold, TextSize = 12.5, TextXAlignment = Enum.TextXAlignment.Left}
                    , r)
                if desc ~= "" then
                    mk("TextLabel", {Size = UDim2.new(1, - 16, 0, 28), Position = UDim2.new(0, 10, 0, 23), BackgroundTransparency = 1, Text = desc, TextColor3 = SUB,
                        Font = Enum.Font.Gotham, TextSize = 11.5, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left}, r)
                end
                return r
            end
            function api.Textbox(...)
                local nums, strs, tabs, bools, cb = parse(...)
                local t1 = tabs[1]
                local ttl = titleOf(t1, strs)
                local def = ""
                if type(t1) == "table" then
                    if type(t1.Value) == "string" then
                        def = t1.Value
                    elseif type(t1.Default) == "string" then
                        def = t1.Default
                    end
                elseif # strs > 1 then
                    def = strs[2]
                end
                local callback = cb
                if type(t1) == "table" and type(t1.Callback) == "function" then
                    callback = t1.Callback
                end
                local r = makeRow(body) mk("TextLabel", {Size = UDim2.new(0.42, - 12, 1, 0), Position = UDim2.new(0, 10, 0, 0), BackgroundTransparency = 1, Text = ttl,
                    TextColor3 = TEXT, Font = Enum.Font.Gotham, TextSize = 12.5, TextXAlignment = Enum.TextXAlignment.Left}, r)
                local box = mk("TextBox", {Size = UDim2.new(0.54, 0, 0, 24), Position = UDim2.new(0.44, 0, 0.5, - 12), BackgroundColor3 = Color3.fromRGB(30, 48,
                    72), BorderSizePixel = 0, Text = def, TextColor3 = TEXT, Font = Enum.Font.Gotham, TextSize = 12, ClearTextOnFocus = false}, r) corner(box, 6)
                    stroke(box, LINE) box.FocusLost:Connect(function()
                    if callback then
                        task.spawn(function() pcall(callback, box.Text)
                        end)
                    end
                end)
                local proxy = {} proxy.Get = function()
                    return box.Text
                end
                proxy.Set = function(_, v) box.Text = tostring(v)
                end
                return proxy
            end
            function api.Keybind(...)
                local nums, strs, tabs, bools, cb, enum = parse(...)
                local t1 = tabs[1]
                local ttl = titleOf(t1, strs)
                local key = enum
                if type(t1) == "table" and t1.Value ~= nil then
                    key = t1.Value
                end
                local callback = cb
                if type(t1) == "table" and type(t1.Callback) == "function" then
                    callback = t1.Callback
                end
                local r = makeRow(body) mk("TextLabel", {Size = UDim2.new(0.62, - 12, 1, 0), Position = UDim2.new(0, 10, 0, 0), BackgroundTransparency = 1, Text = ttl,
                    TextColor3 = TEXT, Font = Enum.Font.Gotham, TextSize = 12.5, TextXAlignment = Enum.TextXAlignment.Left}, r)
                local box = mk("TextButton", {Size = UDim2.new(0.32, 0, 0, 24), Position = UDim2.new(0.66, 0, 0.5, - 12), BackgroundColor3 = Color3.fromRGB(30,
                    48, 72), BorderSizePixel = 0, Text = key and tostring(key.Name) or "设置", TextColor3 = ACCENT, Font = Enum.Font.Gotham, TextSize = 11.5,
                    AutoButtonColor = false}, r) corner(box, 6) stroke(box, LINE)
                local waiting = false box.MouseButton1Click:Connect(function() waiting = true box.Text = "按一个键…"
                end) UIS.InputBegan:Connect(function(input, gp)
                    if waiting and not gp and input.UserInputType == Enum.UserInputType.Keyboard then
                        waiting = false key = input.KeyCode box.Text = tostring(key.Name)
                        if callback then
                            task.spawn(function() pcall(callback, key)
                            end)
                        end
                    end
                end)
                return box
            end
            function api.Divider()
                local d = mk("Frame", {Size = UDim2.new(1, - 12, 0, 1), BackgroundColor3 = LINE, BorderSizePixel = 0}, body)
                return d
            end
            function api.Tab(self, a, b)
                local nm = "分组"
                if type(a) == "string" then
                    nm = a
                elseif type(a) == "table" then
                    nm = a.Title or a.Name or nm
                end
                local sub = makeSection(body) pcall(function() sub.setTitle(nm)
                end)
                return sub
            end
            return api
        end
        function NFCore:CreateWindow(a, b)
            local cfg = {}
            local wtitle = "NF"
            if type(a) == "table" then
                cfg = a wtitle = cfg.Title or "NF"
            elseif type(a) == "string" then
                wtitle = a
                if type(b) == "table" then
                    cfg = b
                end
            end
            local w, h = 660, 480 pcall(function()
                if cfg.Size then
                    if cfg.Size.X.Offset and cfg.Size.X.Offset > 300 then
                        w = cfg.Size.X.Offset
                    end
                    if cfg.Size.Y.Offset and cfg.Size.Y.Offset > 240 then
                        h = cfg.Size.Y.Offset
                    end
                end
            end)
            local main = mk("Frame", {Name = "NFWindow", Size = UDim2.fromOffset(w, h), Position = UDim2.new(0.5, - math.floor(w / 2), 0.5, - math.floor(h / 2))
                , BackgroundColor3 = BG, BackgroundTransparency = 0.04, BorderSizePixel = 0}, screenGui) corner(main, 12) stroke(main, Color3.fromRGB(40, 62, 92), 1)
            local bar = mk("Frame", {Name = "Bar", Size = UDim2.new(1, 0, 0, 42), BackgroundColor3 = Color3.fromRGB(15, 27, 44), BorderSizePixel = 0}, main)
                corner(bar, 12) mk("Frame", {Size = UDim2.new(1, 0, 0, 14), Position = UDim2.new(0, 0, 1, - 14), BackgroundColor3 = Color3.fromRGB(15, 27, 44),
                BorderSizePixel = 0}, bar) mk("TextLabel", {Size = UDim2.new(1, - 150, 0, 21), Position = UDim2.new(0, 16, 0, 5), BackgroundTransparency = 1, Text = wtitle,
                TextColor3 = ACCENT, Font = Enum.Font.GothamBold, TextSize = 16, TextXAlignment = Enum.TextXAlignment.Left}, bar) mk("TextLabel", {Size = UDim2.new(1,
                - 150, 0, 14), Position = UDim2.new(0, 16, 0, 24), BackgroundTransparency = 1, Text = type(cfg.Subtitle) == "string" and cfg.Subtitle or "NF",
                TextColor3 = SUB, Font = Enum.Font.Gotham, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left}, bar)
            local close = mk("TextButton", {Size = UDim2.new(0, 26, 0, 26), Position = UDim2.new(1, - 34, 0, 8), BackgroundColor3 = Color3.fromRGB(46, 26, 34),
                BorderSizePixel = 0, Text = "×", TextColor3 = Color3.fromRGB(255, 150, 170), Font = Enum.Font.GothamBold, TextSize = 15, AutoButtonColor = true},
                bar) corner(close, 6) close.MouseButton1Click:Connect(function() main.Visible = false
            end)
            local side = mk("Frame", {Size = UDim2.new(0, 170, 1, - 52), Position = UDim2.new(0, 8, 0, 48), BackgroundColor3 = Color3.fromRGB(16, 29, 47),
                BackgroundTransparency = 0.25, BorderSizePixel = 0}, main) corner(side, 8)
            local sideScroll = mk("ScrollingFrame", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 4,
                CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y}, side) mk("UIListLayout", {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}
                , sideScroll) mk("UIPadding", {PaddingTop = UDim.new(0, 6), PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6)}, sideScroll)
            local content = mk("Frame", {Size = UDim2.new(1, - 194, 1, - 52), Position = UDim2.new(0, 186, 0, 48), BackgroundTransparency = 1}, main)
            local win = {} win.flags = NFCore.flags
            local order = 0 function win.Tab(self, a, b) order = order + 1
                local name = "页签"
                if type(a) == "string" then
                    name = a
                elseif type(a) == "table" then
                    name = a.Title or a.Name or name
                end
                local scroll = mk("ScrollingFrame", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 5,
                    CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y, Visible = false}, content) mk("UIListLayout", {Padding = UDim.new(0,
                    6), SortOrder = Enum.SortOrder.LayoutOrder}, scroll) mk("UIPadding", {PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 8), PaddingLeft = UDim.new(0,
                    2), PaddingRight = UDim.new(0, 2)}, scroll)
                local btn = mk("TextButton", {Size = UDim2.new(1, 0, 0, 30), BackgroundColor3 = Color3.fromRGB(24, 42, 66), BackgroundTransparency = 0.5,
                    BorderSizePixel = 0, Text = "  " .. name, TextColor3 = SUB, Font = Enum.Font.GothamMedium, TextSize = 12.5, AutoButtonColor = false, LayoutOrder = order,
                    TextXAlignment = Enum.TextXAlignment.Left}, sideScroll) corner(btn, 6)
                local st = stroke(btn, Color3.fromRGB(34, 52, 80))
                local tabApi = {name = name, scroll = scroll}
                local defSec = makeSection(scroll, true) function tabApi.Toggle(self2, ...)
                    return defSec.Toggle(...)
                end
                function tabApi.Slider(self2, ...)
                    return defSec.Slider(...)
                end
                function tabApi.Dropdown(self2, ...)
                    return defSec.Dropdown(...)
                end
                function tabApi.Button(self2, ...)
                    return defSec.Button(...)
                end
                function tabApi.Label(self2, ...)
                    return defSec.Label(...)
                end
                function tabApi.Paragraph(self2, ...)
                    return defSec.Paragraph(...)
                end
                function tabApi.Textbox(self2, ...)
                    return defSec.Textbox(...)
                end
                function tabApi.Keybind(self2, ...)
                    return defSec.Keybind(...)
                end
                function tabApi.Divider(self2, ...)
                    return defSec.Divider(...)
                end
                function tabApi.SubTab(self2, a2, b2)
                    local nm2 = "子页签"
                    if type(a2) == "table" then
                        nm2 = a2.Title or a2.Name or nm2
                    elseif type(a2) == "string" then
                        nm2 = a2
                    end
                    local sub2 = makeSection(scroll) pcall(function() sub2.setTitle(nm2)
                    end)
                    return sub2
                end
                function tabApi.Section(self2, sa, sb)
                    local nm = "分组"
                    if type(sa) == "string" then
                        nm = sa
                    elseif type(sa) == "table" then
                        nm = sa.Title or sa.Name or nm
                    end
                    local sec = makeSection(scroll) pcall(function() sec.setTitle(nm)
                    end)
                    return sec
                end
                btn.MouseButton1Click:Connect(function()
                    if activeScroll == scroll then
                        return
                    end
                    for _, rec in ipairs(tabRecords) do
                        rec.scroll.Visible = false pcall(function() rec.btn.BackgroundColor3 = Color3.fromRGB(24, 42, 66) rec.btn.TextColor3 = SUB rec.stroke.Color = Color3.fromRGB(34,
                            52, 80)
                        end)
                    end
                    scroll.Visible = true activeScroll = scroll pcall(function() btn.BackgroundColor3 = ACCENT btn.TextColor3 = Color3.fromRGB(6, 16, 25) st.Color = ACCENT
                    end)
                end) table.insert(tabRecords, {btn = btn, scroll = scroll, stroke = st})
                if not activeScroll then
                    activeScroll = scroll scroll.Visible = true pcall(function() btn.BackgroundColor3 = ACCENT btn.TextColor3 = Color3.fromRGB(6, 16, 25) st.Color = ACCENT
                    end)
                end
                return tabApi
            end
            function win.SelectTab(self, name) pcall(function()
                    for _, rec in ipairs(tabRecords) do
                        if rec.btn.Text:gsub("%s", "") == tostring(name) then
                            rec.btn.MouseButton1Click:Fire()
                        end
                    end
                end)
            end
            function win.Show(self) main.Visible = true
            end
            function win.Hide(self) main.Visible = false
            end
            function win.Destroy(self) pcall(function() main:Destroy()
                end)
            end
            function win.Notify(self, t, txt, d)
                if type(t) == "table" then
                    pushNotify(t.Title, t.Content or t.Desc, t.Duration)
                else
                    pushNotify(t, txt, d)
                end
            end
            local dragging = false
            local dragStart, startPos bar.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    dragging = true dragStart = input.Position startPos = main.Position
                end
            end) bar.InputEnded:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    dragging = false
                end
            end) UIS.InputChanged:Connect(function(input)
                if dragging and(input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                    local d = input.Position - dragStart main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
                end
            end) pcall(function()
                local kb = cfg.Keybind
                if kb ~= nil then
                    local key = kb
                    if type(key) == "string" then
                        key = Enum.KeyCode[key]
                    end
                    if typeof(key) == "EnumItem" then
                        UIS.InputBegan:Connect(function(input, gp)
                            if not gp and input.KeyCode == key then
                                main.Visible = not main.Visible
                            end
                        end)
                    end
                end
            end)
            if getgenv then
                getgenv().__NFUISCALE = main
            end
            return win
        end
    end
    local UI = NFCore
    local Notify = {Notify = function(t, txt, d) NFCore.Notify(t, txt, d)
    end}
    local flags = UI.flags
    local connections = {}
    local guiConnections = {}
    local function addConnection(conn) table.insert(connections, conn)
    end
    local function cleanup()
        for _, conn in ipairs(connections) do
            pcall(function() conn:Disconnect()
            end)
        end
        connections = {}
    end
    local function notification(title, text, duration) pcall(function() StarterGui:SetCore("SendNotification", {Title = title, Text = text, Duration = duration or 5}
        )
        end)
    end
    local screenOffsetX, screenOffsetY =(function()
        local gui = Instance.new("ScreenGui", CoreGui) gui.Enabled = false
        local frame = Instance.new("Frame", gui)
        local clone = gui:Clone() gui.SafeAreaCompatibility = Enum.SafeAreaCompatibility.FullscreenExtension gui.ScreenInsets = Enum.ScreenInsets.None
        local dx, dy = clone.AbsolutePosition.X - gui.AbsolutePosition.X, clone.AbsolutePosition.Y - gui.AbsolutePosition.Y gui:Destroy() clone:Destroy()
        return dx, dy
    end)()
    local isMobile = table.find({Enum.Platform.Android, Enum.Platform.IOS}, UserInputService:GetPlatform()) ~= nil
    local friendList = {} task.spawn(function()
        local success, friends = pcall(function()
            return LocalPlayer:GetFriendsAsync()
        end)
        if success and friends then
            while true do
                local page = friends:GetCurrentPage()
                for _, friend in ipairs(page) do
                    table.insert(friendList, friend.Id)
                end
                if friends.IsFinished then
                    break
                end
                friends:AdvanceToNextPageAsync()
            end
        end
    end)
    local proximityPrompts = {}
    local clickDetectors = {}
    local touchTransmitters = {}
    local npcModels = {}
    local unanchoredParts = {}
    local partCallbacks = {}
    local function isNPC(model)
        return model:IsA("Model") and model.Parent and model.Parent:IsA("Model")
    end
    local function canNetworkOwn(part)
        return not part:IsGrounded() and not part.Anchored and part.ReceiveAge == 0
    end
    task.spawn(function()
        for _, descendant in ipairs(workspace:GetDescendants()) do
            if isNPC(descendant) then
                npcModels[descendant.Parent] = true
            end
            if descendant:IsA("BasePart") and not descendant.Anchored then
                table.insert(unanchoredParts, descendant)
            else
                if not proximityPrompts[descendant.ClassName] then
                    proximityPrompts[descendant.ClassName] = {}
                end
                table.insert(proximityPrompts[descendant.ClassName], descendant)
            end
        end
    end) workspace.DescendantAdded:Connect(function(instance)
        if isNPC(instance) then
            npcModels[instance.Parent] = true
        elseif instance:IsA("BasePart") and not instance.Anchored then
            table.insert(unanchoredParts, instance)
        else
            if not proximityPrompts[instance.ClassName] then
                proximityPrompts[instance.ClassName] = {}
            end
            table.insert(proximityPrompts[instance.ClassName], instance)
            for _, callback in pairs(partCallbacks) do
                task.spawn(callback, instance)
            end
        end
    end) workspace.DescendantRemoving:Connect(function(instance)
        if isNPC(instance) then
            npcModels[instance.Parent] = nil
        end
    end)
    local function getTargets(includePlayers, includeNPCs, teamCheck)
        local targets = {}
        if includePlayers then
            for _, player in ipairs(Players:GetPlayers()) do
                if player ~= LocalPlayer and player.Character then
                    local skip = false
                    if teamCheck then
                        local okTeam, sameTeam = pcall(function()
                            return player.Team == LocalPlayer.Team
                        end)
                        if okTeam and sameTeam then
                            skip = true
                        end
                    end
                    if not skip then
                        table.insert(targets, player.Character)
                    end
                end
            end
        end
        if includeNPCs then
            for model, _ in pairs(npcModels) do
                if model ~= LocalPlayer.Character then
                    table.insert(targets, model)
                end
            end
        end
        return targets
    end
    flags.typeofName = "用户名(UserName)"
    local playerNames = {}
    local function updatePlayerNames() playerNames = {"All"}
        if flags.typeofName == "用户名(UserName)" then
            for _, player in ipairs(Players:GetChildren()) do
                table.insert(playerNames, player.Name)
            end
        elseif flags.typeofName == "昵称(DisplayName)" then
            for _, player in ipairs(Players:GetChildren()) do
                table.insert(playerNames, player.DisplayName)
            end
        end
        task.wait() table.sort(playerNames, function(a, b)
            return a:lower() < b:lower()
        end)
    end
    updatePlayerNames()
    local function findPlayer(name, showError)
        local searchName = name:gsub("%s+", "")
        for _, player in ipairs(Players:GetPlayers()) do
            if player.Name:lower():match("^" .. searchName:lower()) or player.DisplayName:lower():match("^" .. searchName:lower()) then
                return player
            end
        end
        if showError then
            notification("NF：错误", "未找到玩家", 5)
        end
        return nil
    end
    local flingQueue = {}
    local function startFling()
        if not selectedPlayer then
            return
        end
        local targetPlayers = {}
        if selectedPlayer == "All" then
            targetPlayers = Players:GetPlayers()
        else
            targetPlayers = {findPlayer(selectedPlayer)}
        end
        local originalCFrame = LocalPlayer.Character.HumanoidRootPart.CFrame
        local originalVelocity = LocalPlayer.Character.HumanoidRootPart.Velocity
        local originalDestroyHeight = workspace.FallenPartsDestroyHeight LocalPlayer.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
            workspace.FallenPartsDestroyHeight = 0 / 0
        for _, target in pairs(targetPlayers) do
            local targetChar = target.Character
            if targetChar then
                local humanoid = targetChar:FindFirstChildOfClass("Humanoid")
                local hrp = targetChar:FindFirstChild("HumanoidRootPart")
                if humanoid and hrp and humanoid.Health > 0 and target ~= LocalPlayer then
                    local startTime = tick()
                    local startPos = hrp.Position Camera.CameraSubject = targetChar
                    if not target[getPlayerCheck] then
                        local function flingSequence(cframeOffset, angle) LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(hrp.Position) * cframeOffset * angle LocalPlayer.Character.HumanoidRootPart.Velocity = Vector3.new(0,
                            1000000, 0)
                        end
                        task.wait()
                        local speed = hrp.Velocity.Magnitude
                        local moveDir = targetChar.Humanoid.MoveDirection
                        local angles = CFrame.Angles(math.rad(100), 0, 0) flingSequence(CFrame.new(0, 1.5, 0) + moveDir * speed / 1.25, angles) task.wait()
                            flingSequence(CFrame.new(0, - 1.5, 0) + moveDir * speed / 1.25, angles) task.wait() flingSequence(CFrame.new(2.25, 1.5, - 2.25) + moveDir * speed / 1.25,
                            angles) task.wait() flingSequence(CFrame.new(- 2.25, - 1.5, 2.25) + moveDir * speed / 1.25, angles) task.wait() flingSequence(CFrame.new(0,
                            1.5, 0) + moveDir, angles) task.wait() flingSequence(CFrame.new(0, - 1.5, 0) + moveDir, angles)
                    end
                end
            end
        end
        LocalPlayer.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
        if(LocalPlayer.Character.HumanoidRootPart.Position - originalCFrame.Position).Magnitude < 20 then
            LocalPlayer.Character.HumanoidRootPart.CFrame = originalCFrame * CFrame.new(0, 0.5, 0)
        end
        LocalPlayer.Character.Humanoid:ChangeState(Enum.HumanoidStateType.GettingUp) Camera.CameraSubject = LocalPlayer.Character.Humanoid
        for _, part in ipairs(LocalPlayer.Character:GetChildren()) do
            if part:IsA("BasePart") then
                part.Velocity = Vector3.zero part.RotVelocity = Vector3.zero
            end
        end
        task.wait()
        if not LocalPlayer.Character.HumanoidRootPart then
            workspace.FallenPartsDestroyHeight = originalDestroyHeight
            return true
        end
        return(LocalPlayer.Character.HumanoidRootPart.Position - originalCFrame.Position).Magnitude < 20
    end
    local function validatePlayer()
        if not selectedPlayer then
            notification("NF：错误", "请先选择玩家", 5)
            return true
        end
        if selectedPlayer ~= "All" and not Players:FindFirstChild(selectedPlayer) then
            notification("NF：错误", "该玩家已离开", 5)
            return true
        end
        return false
    end
    local function formatTime(seconds)
        return string.format("%02d:%02d", math.floor(seconds / 60), seconds % 60)
    end
    local function sendMessage(message, useVirtualUser, skipChat)
        if useVirtualUser then
            local chatBar = LocalPlayer.PlayerGui.Chat.Frame.ChatBarParentFrame.Frame.BoxFrame.Frame.ChatBar chatBar:SetTextFromInput(message, VirtualUser:CaptureController()
                ) VirtualUser:TypeKey("0x0D", chatBar:CaptureFocus())
        elseif not skipChat then
            if TextChatService:FindFirstChild("TextChannels") then
                TextChatService.TextChannels.RBXGeneral:SendAsync(message)
            else
                ReplicatedStorage.DefaultChatSystemChatEvents.SayMessageRequest:FireServer(message, "All")
            end
        end
    end
    local function getDirectionCFrame()
        if flags.Direction == "前" then
            return CFrame.new(0, 0, - flags.TPdistance)
        elseif flags.Direction == "后" then
            return CFrame.new(0, 0, flags.TPdistance)
        elseif flags.Direction == "左" then
            return CFrame.new(- flags.TPdistance, 0, 0)
        elseif flags.Direction == "右" then
            return CFrame.new(flags.TPdistance, 0, 0)
        elseif flags.Direction == "上" then
            return CFrame.new(0, flags.TPdistance, 0)
        elseif flags.Direction == "下" then
            return CFrame.new(0, - flags.TPdistance, 0)
        end
        return CFrame.new()
    end
    local function formatDuration(totalSeconds)
        local hours = math.floor(totalSeconds / 3600)
        local minutes = math.floor((totalSeconds % 3600) / 60)
        local seconds = totalSeconds % 60
        return string.format("%02d:%02d:%02d", hours, minutes, seconds)
    end
    local function waitForChildOfClass(parent, className)
        local child = parent:FindFirstChildOfClass(className)
        if child then
            return child
        end
        while parent.Parent do
            local newChild = parent.ChildAdded:Wait()
            if newChild:IsA(className) then
                return newChild
            end
        end
        return nil
    end
    local fovCircle = Drawing.new("Circle") fovCircle.Thickness = 2 fovCircle.Color = Color3.fromRGB(255, 255, 255) fovCircle.Filled = false fovCircle.Radius = 60 fovCircle.Position = Camera.ViewportSize / 2 fovCircle.Visible = false
    local screenGui = Instance.new("ScreenGui") screenGui.Parent = CoreGui
    local targetBox = Instance.new("Frame", screenGui) targetBox.BackgroundColor3 = Color3.fromRGB(85, 170, 255) targetBox.Size = UDim2.new(0, 15, 0, 15)
        targetBox.Visible = false
    local targetText = Instance.new("TextLabel", screenGui) targetText.Size = UDim2.new(0, 50, 0, 10) targetText.Position = UDim2.new(0, 100, 0, 50) targetText.TextSize = 16 targetText.Font = Enum.Font.SourceSansBold targetText.Text = "当前瞄准：无" targetText.TextColor3 = Color3.new(1,
        1, 1) targetText.TextStrokeColor3 = Color3.new(0, 0, 0) targetText.TextStrokeTransparency = 0.6 targetText.BackgroundTransparency = 1 targetText.ZIndex = 50 targetText.Visible = false
    local targetCorner = Instance.new("UICorner") targetCorner.Parent = targetBox targetCorner.CornerRadius = UDim.new(0, 10)
    local targetStroke = Instance.new("UIStroke") targetStroke.Parent = targetBox targetStroke.Thickness = 1.5 targetStroke.Color = Color3.fromRGB(255, 255, 255)
    local tracerLine = Drawing.new("Line") tracerLine.Color = Color3.new(1, 1, 1) tracerLine.Thickness = 1 tracerLine.Visible = false
    local crosshairH = Drawing.new("Line") crosshairH.Color = Color3.new(1, 1, 1) crosshairH.Thickness = 1 crosshairH.Visible = false
    local crosshairV = Drawing.new("Line") crosshairV.Color = Color3.new(1, 1, 1) crosshairV.Thickness = 1 crosshairV.Visible = false
    local center = Camera.ViewportSize / 2 crosshairH.From = Vector2.new(center.X - 10, center.Y) crosshairH.To = Vector2.new(center.X + 10, center.Y)
        crosshairV.From = Vector2.new(center.X, center.Y - 10) crosshairV.To = Vector2.new(center.X, center.Y + 10)
    local shootButton = Instance.new("TextButton", screenGui) shootButton.Text = "射击" shootButton.TextColor3 = Color3.fromRGB(255, 255, 255) shootButton.BackgroundColor3 = Color3.fromRGB(22,
        27, 35) shootButton.BackgroundTransparency = 0.5 shootButton.Position = UDim2.new(0, 645, 0, 165) shootButton.Size = UDim2.new(0, 55, 0, 55) shootButton.Draggable = true shootButton.Visible = false shootButton.ZIndex = 5 Instance.new("UICorner",
        shootButton)
    local aimbotToggle = Instance.new("TextButton", screenGui) aimbotToggle.TextSize = 10 aimbotToggle.TextColor3 = Color3.fromRGB(255, 255, 255) aimbotToggle.BackgroundColor3 = Color3.fromRGB(255,
        0, 0) aimbotToggle.BackgroundTransparency = 0.5 aimbotToggle.Size = UDim2.new(0, 48, 0, 48) aimbotToggle.Text = "OFF" aimbotToggle.Position = UDim2.new(0,
        16, 0, 48) aimbotToggle.Draggable = true aimbotToggle.Visible = false Instance.new("UICorner", aimbotToggle)
    local aimbotConfig = {Enabled = false, FovPosition = "准星", LockMethod = "相机", AimPart = "Head", TeamCheck = false, WallCheck = false, AliveCheck = false,
        MaxDistance = 400, Smoothness = 0.6, Prediction = 0.15, Targets = {Players = true, NPCs = false}, FacingWhenAimbot = false}
    local bulletTrackConfig = {Enabled = false, Method = "Raycast", HitChance = 100, Wallbang = false, ShowTarget = false}
    local autoClickerConfig = {Enabled = false, DelayAmount = 0}
    local function applyAimbot(target)
        if not target then
            return
        end
        if aimbotConfig.LockMethod == "鼠标" then
            local mousePos = UserInputService:GetMouseLocation()
            local screenPos = Camera:WorldToViewportPoint(target.Position + target.Velocity * aimbotConfig.Prediction)
            local delta = Vector2.new(screenPos.X, screenPos.Y) - Vector2.new(mousePos.X, mousePos.Y) mousemoverel(delta.X * aimbotConfig.Smoothness, delta.Y * aimbotConfig.Smoothness)
        elseif aimbotConfig.LockMethod == "相机" then
            local lookAt = CFrame.lookAt(Camera.CFrame.Position, Camera.CFrame.Position +(target.Position + target.Velocity * aimbotConfig.Prediction - Camera.CFrame.Position)
                .Unit)
            if aimbotConfig.Smoothness > 0 then
                Camera.CFrame = Camera.CFrame:Lerp(lookAt, aimbotConfig.Smoothness)
            else
                Camera.CFrame = lookAt
            end
        else
            local screenPos = Camera:WorldToViewportPoint(target.Position + target.Velocity * aimbotConfig.Prediction)
            local viewCenter = Camera.ViewportSize / 2
            if screenPos then
                local delta = Vector2.new(screenPos.X, screenPos.Y) - viewCenter VirtualInputManager:SendTouchEvent(1, 0, 0, 0) VirtualInputManager:SendTouchEvent(1,
                    1, delta.X * aimbotConfig.Smoothness, delta.Y * aimbotConfig.Smoothness) VirtualInputManager:SendTouchEvent(1, 2, delta.X * aimbotConfig.Smoothness,
                    delta.Y * aimbotConfig.Smoothness)
            end
            if aimbotConfig.FacingWhenAimbot then
                LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(LocalPlayer.Character.HumanoidRootPart.Position, target.Position)
            end
        end
    end
    local function checkWall(target, ignoreList)
        if not aimbotConfig.WallCheck then
            return true
        end
        local origin = Camera.CFrame.Position
        return workspace:FindPartOnRayWithIgnoreList(Ray.new(origin, target.Position - origin), ignoreList) == nil
    end
    local validAimParts = {"Head", "HumanoidRootPart"}
    local currentTarget = nil
    local closestDistance = math.huge
    local switchIdx = 1
    local switchAt = 0
    local function findBestTarget() closestDistance = math.huge
        local targets = getTargets(aimbotConfig.Targets.Players, aimbotConfig.Targets.NPCs, aimbotConfig.TeamCheck or aimbotConfig.OnlyEnemies)
        local candidates = {}
        for _, target in pairs(targets) do
            if target and LocalPlayer.Character and LocalPlayer.Character.HumanoidRootPart then
                local aimPart = target:FindFirstChild(aimbotConfig.AimPart == "随机" and validAimParts[math.random(2)] or aimbotConfig.AimPart)
                if aimPart then
                    local inRange =(LocalPlayer.Character.HumanoidRootPart.Position - aimPart.Position).Magnitude < aimbotConfig.MaxDistance
                    if aimbotConfig.AliveCheck then
                        local aimHum = target:FindFirstChildOfClass("Humanoid")
                        if not aimHum or aimHum.Health <= 0 then
                            inRange = false
                        end
                    end
                    if aimPart and inRange then
                        local screenPos, onScreen = Camera:WorldToViewportPoint(aimPart.Position)
                        if onScreen then
                            local fovCenter = aimbotConfig.FovPosition == "准星" and Camera.ViewportSize / 2 or UserInputService:GetMouseLocation()
                            local distance =(fovCenter - Vector2.new(screenPos.X, screenPos.Y)).Magnitude
                            if distance <= fovCircle.Radius then
                                local visible = checkWall(aimPart, {LocalPlayer.Character, target})
                                if distance < closestDistance and visible then
                                    currentTarget = aimPart closestDistance = distance
                                end
                                if visible then
                                    table.insert(candidates, aimPart)
                                end
                            end
                        end
                    end
                end
            end
        end
        if aimbotConfig.SwitchTarget and # candidates > 0 then
            local now = os.clock()
            if now >= switchAt then
                switchAt = now + 1.5 switchIdx = switchIdx + 1
            end
            return candidates[((switchIdx - 1) % # candidates) + 1]
        end
        return currentTarget
    end
    addConnection(RunService.RenderStepped:Connect(function()
        local nfAimNow = os.clock()
        if nfAimNow -(getgenv().__NFAimAt or 0) <(getgenv().__NFSlow and 0.13 or 0.055) then
            return
        end
        getgenv().__NFAimAt = nfAimNow
        local target = findBestTarget()
        if aimbotConfig.Enabled then
            applyAimbot(target)
        end
        local fovPos = aimbotConfig.FovPosition == "准星" and Camera.ViewportSize / 2 or UserInputService:GetMouseLocation()
        if fovCircle.Visible then
            fovCircle.Position = fovPos
        end
        if bulletTrackConfig.ShowTarget and target then
            local screenPos = Camera:WorldToScreenPoint(target.Position)
            if screenPos then
                targetBox.Position = UDim2.new(0, screenPos.X - targetBox.AbsoluteSize.X / 2, 0, screenPos.Y - targetBox.AbsoluteSize.Y / 2) targetBox.Visible = true targetText.Text = "当前瞄准：" .. target.Parent.Name
            else
                targetBox.Visible = false targetText.Text = "当前瞄准：无"
            end
        else
            targetBox.Visible = false targetText.Text = "当前瞄准：无"
        end
        if flags.TargetLine and target then
            local screenPos = Camera:WorldToViewportPoint(target.Position)
            if screenPos then
                tracerLine.From = fovPos tracerLine.To = Vector2.new(screenPos.X, screenPos.Y) tracerLine.Visible = true
            end
        end
    end)) shootButton.MouseButton1Click:Connect(function()
        if not currentTarget then
            return
        end
        local screenPos = Camera:WorldToViewportPoint(currentTarget.Position)
        if screenPos then
            local touchId = math.random(999) VirtualInputManager:SendTouchEvent(touchId, 0, screenPos.X + screenOffsetX, screenPos.Y) VirtualInputManager:SendTouchEvent(touchId,
                2, screenPos.X + screenOffsetX, screenPos.Y)
        end
    end)
    local function capitalize(str)
        return str:sub(1, 1):upper() .. str:sub(2)
    end
    bulletTrackConfig.Init = function()
        local raycastParams = RaycastParams.new() raycastParams.FilterType = Enum.RaycastFilterType.Include
        local originalNamecall = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
            local method = capitalize(getnamecallmethod())
            if not checkcaller() and bulletTrackConfig.Enabled and bulletTrackConfig.Method == method and math.random(1, 100) <= bulletTrackConfig.HitChance then
                if self == workspace and method == "Raycast" then
                    local args = {...}
                    if currentTarget then
                        local direction =(currentTarget.Position - args[1]).Unit
                        local length =(flags.RayLength == "1000" and 1000 or args[2].Magnitude) args[2] = direction * length
                    end
                    if bulletTrackConfig.Wallbang and currentTarget then
                        raycastParams.FilterDescendantsInstances = {currentTarget} args[3] = raycastParams
                    end
                    return originalNamecall(self, unpack(args))
                elseif self == workspace and method:match("FindPartOnRay") then
                    local args = {...}
                    local origin = args[1].Origin
                    if currentTarget then
                        local direction =(currentTarget.Position - origin).Unit
                        local length =(flags.RayLength == "1000" and 1000 or args[1].Direction.Magnitude) args[1] = Ray.new(origin, direction * length)
                    end
                    if bulletTrackConfig.Wallbang and currentTarget then
                        return workspace:FindPartOnRayWithWhitelist(args[1], {currentTarget})
                    end
                    return originalNamecall(self, unpack(args))
                elseif self == Camera and method:match("PointToRay") then
                    if table.find({"ControlScript", "ControlModule"}, tostring(getcallingscript())) then
                        return originalNamecall(self, ...)
                    end
                    local cameraPos = Camera.CFrame.Position
                    local direction =(currentTarget.Position - cameraPos).Unit
                    local args = {...}
                    local distance = args[3] or 0
                    return Ray.new(cameraPos +(distance > 0 and direction * distance or Vector3.zero), direction)
                end
            end
            return originalNamecall(self, ...)
        end))
        local originalIndex = hookmetamethod(game, "__index", newcclosure(function(self, key)
            if not checkcaller() and bulletTrackConfig.Enabled and math.random(1, 100) <= bulletTrackConfig.HitChance and currentTarget then
                if self:IsA("Mouse") and bulletTrackConfig.Method == "Mouse.Hit/Target" then
                    local lowerKey = key:lower()
                    if lowerKey == "target" then
                        return currentTarget.Parent
                    elseif lowerKey == "hit" then
                        return currentTarget.CFrame + currentTarget.Velocity * aimbotConfig.Prediction
                    end
                elseif self == Camera and bulletTrackConfig.Method == "Camera.CFrame" and(key == "CFrame" or key == "CoordinateFrame") then
                    if tostring(getcallingscript()) == "CameraModule" then
                        return originalIndex(self, key)
                    end
                    return CFrame.new(originalIndex(self, key).Position, currentTarget.Position)
                end
            end
            return originalIndex(self, key)
        end))
        local originalRayNew = hookfunction(Ray.new, function(origin, direction)
            if not checkcaller() and bulletTrackConfig.Enabled and bulletTrackConfig.Method == "Ray.new" and math.random(1, 100) <= bulletTrackConfig.HitChance then
                if currentTarget then
                    return originalRayNew(origin,(currentTarget.Position - origin).Unit *(flags.RayLength == "1000" and 1000 or direction.Magnitude))
                end
            end
            return originalRayNew(origin, direction)
        end)
    end
    local menu = UI:CreateWindow("NF", {Subtitle = "作者 NF", Icon = "104645605199482", Keybind = Enum.KeyCode.RightControl})
    local mainTab = menu:Tab("通用", "6035145364")
    local infoSection = mainTab:Section("信息", false) infoSection:Label("您的用户名：" .. LocalPlayer.Name) infoSection:Label("您的昵称：" .. LocalPlayer.DisplayName)
        infoSection:Label("UserId：" .. LocalPlayer.UserId) infoSection:Label("账号年龄：" .. LocalPlayer.AccountAge) infoSection:Label("注入器名称：" .. identifyexecutor())
        infoSection:Label("注入器等级：" ..(getthreadidentity or function()
        return "未知"
    end)())
    local serverNameLabel = infoSection:Label("服务器名称：加载中") task.spawn(function()
        local success, result = pcall(function()
            return game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name
        end) serverNameLabel.Text = success and result or "无法获取"
    end) flags.CurrentPlayers = infoSection:Label("当前玩家数：加载中") infoSection:Label("最大玩家数：" .. Players.MaxPlayers) flags.RunTime = infoSection:Label("运行时间：加载中")
        infoSection:Label("GameId：" .. game.GameId) infoSection:Label("PlaceId：" .. game.PlaceId) infoSection:Label("JobId：" .. game.JobId) flags.CurrentPing = infoSection:Label("延迟：加载中")
    local pingStartTime = tick()
    local pingWarned = false addConnection(flags.CurrentPing:GetPropertyChangedSignal("Text"):Connect(function() pingStartTime = tick() pingWarned = false
    end))
    local playerSelectSection = mainTab:Section("选择玩家", false) playerSelectSection:Label("提示：All代表所有人") playerSelectSection:Dropdown("名称类型", "typeofName", {
        "用户名(UserName)", "昵称(DisplayName)"}, 2, function(value) flags.typeofName = value updatePlayerNames() playerDropdown:SetOptions(playerNames)
    end)
    local playerDropdown = playerSelectSection:Dropdown("选择玩家", "Dropdown", playerNames, function(value)
        if value == "All" then
            tpDelayUI.Visible = true
        else
            tpDelayUI.Visible = false
        end
        if flags.typeofName == "昵称(DisplayName)" then
            for _, player in ipairs(Players:GetChildren()) do
                if player.DisplayName == value then
                    selectedPlayer = player.Name
                    break
                end
            end
        else
            selectedPlayer = value
        end
    end) playerSelectSection:Button("传送", function()
        if validatePlayer() then
            return
        end
        if selectedPlayer == "All" then
            for _, player in ipairs(Players:GetPlayers()) do
                if player.Character then
                    LocalPlayer.Character:PivotTo(player.Character:GetPivot()) task.wait(teleportDelay)
                end
            end
        else
            local target = Players[selectedPlayer]
            if target and target.Character then
                LocalPlayer.Character:PivotTo(target.Character:GetPivot())
            end
        end
    end)
    local tpDelaySlider = playerSelectSection:Slider("传送延迟", teleportDelay or 0.5, 0, 5, true, function(value) teleportDelay = value
    end) tpDelayUI = tpDelaySlider
    local tpDelayUIFrame = tpDelaySlider tpDelayUIFrame.Visible = false playerSelectSection:Button("飞升", function()
        if validatePlayer() then
            return
        end
        startFling()
    end) playerSelectSection:Toggle("连续飞升", false, function(value)
        if value then
            if validatePlayer() then
                return
            end
            local flingResult = startFling() == true
            while not flingResult do
                if flingResult then
                    task.wait(0.5)
                end
                break
            end
            flags.LoopFling = flingResult
        end
    end) playerSelectSection:Toggle("定身", false, function(value)
        if value then
            if validatePlayer() then
                return
            end
            if selectedPlayer == "All" then
                notification("NF：错误", "暂不支持用All", 5)
                return
            end
        end
    end) playerSelectSection:Toggle("锁定玩家", false) playerSelectSection:Toggle("按住玩家", false, function(value)
        if not value then
            savedPositions = {}
        end
    end) playerSelectSection:Dropdown("方向", {"前", "后", "左", "右", "上", "下"}, 2) playerSelectSection:Slider("TP距离", 5, 0, 30, false) playerSelectSection:Toggle("镜头跟随",
        false, function(value)
        if value then
            if validatePlayer() then
                return
            end
            if selectedPlayer == "All" then
                notification("NF：错误", "暂不支持用All", 5)
                return
            end
            local targetChar = Players[selectedPlayer].Character Camera.CameraSubject = targetChar and targetChar:FindFirstChildOfClass("Humanoid")
        else
            Camera.CameraSubject = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        end
    end) addConnection(Players.PlayerAdded:Connect(function(player) updatePlayerNames() playerDropdown:SetOptions(playerNames)
    end)) addConnection(Players.PlayerRemoving:Connect(function(player)
        if flags.typeofName == "用户名(UserName)" then
            playerDropdown:RemoveOption(player.Name)
        elseif flags.typeofName == "昵称(DisplayName)" then
            playerDropdown:RemoveOption(player.DisplayName)
        end
    end))
    local playerSettingsSection = mainTab:Section("玩家设置", false) playerSettingsSection:Slider("移动速度", LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        .WalkSpeed or 16, 0, 500, false, function(value)
        if LocalPlayer.Character then
            local humanoid = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if humanoid then
                humanoid.WalkSpeed = value
            end
        end
    end) playerSettingsSection:Textbox("移动速度", LocalPlayer.Character and tostring(LocalPlayer.Character:FindFirstChildOfClass("Humanoid").WalkSpeed) or "16",
        function(value)
        if LocalPlayer.Character then
            local humanoid = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if humanoid then
                humanoid.WalkSpeed = tonumber(value) or 16
            end
        end
    end) playerSettingsSection:Toggle("无限跳跃", false) playerSettingsSection:Slider("跳跃高度", 0, 0, 200, true) playerSettingsSection:Toggle("超级跳", false)
        playerSettingsSection:Slider("跳跃倍率", 0, 0, 200, true) playerSettingsSection:Slider("跳跃力量", LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        .JumpPower or 50, 0, 500, false, function(value)
        if LocalPlayer.Character then
            local humanoid = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if humanoid then
                humanoid.JumpPower = value
            end
        end
    end) playerSettingsSection:Textbox("跳跃力量", LocalPlayer.Character and tostring(LocalPlayer.Character:FindFirstChildOfClass("Humanoid").JumpPower) or "50",
        function(value)
        if LocalPlayer.Character then
            local humanoid = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if humanoid then
                humanoid.JumpPower = tonumber(value) or 50
            end
        end
    end) playerSettingsSection:Toggle("使用跳跃力量", false, function(value)
        if LocalPlayer.Character then
            local humanoid = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if humanoid then
                humanoid.UseJumpPower = value
            end
        end
    end) playerSettingsSection:Slider("飞行速度", 0, 0, 200, true) playerSettingsSection:Slider("滑翔速度", LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        .HipHeight or 2, 0, 200, false, function(value)
        if LocalPlayer.Character then
            local humanoid = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if humanoid then
                humanoid.HipHeight = value
            end
        end
    end) playerSettingsSection:Textbox("滑翔速度", LocalPlayer.Character and tostring(LocalPlayer.Character:FindFirstChildOfClass("Humanoid").HipHeight) or "2",
        function(value)
        if LocalPlayer.Character then
            local humanoid = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if humanoid then
                humanoid.HipHeight = tonumber(value) or 2
            end
        end
    end) playerSettingsSection:Slider("最大倾斜角度", LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid").MaxSlopeAngle or 89, 0, 90,
        false, function(value)
        if LocalPlayer.Character then
            local humanoid = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if humanoid then
                humanoid.MaxSlopeAngle = value
            end
        end
    end) playerSettingsSection:Slider("视野范围", Camera.FieldOfView, 0, 120, true, function(value) Camera.FieldOfView = value
    end) playerSettingsSection:Textbox("视野范围", tostring(Camera.FieldOfView), function(value) Camera.FieldOfView = tonumber(value) or 70
    end) playerSettingsSection:Toggle("无坠落伤害", false) playerSettingsSection:Slider("重力", workspace.Gravity, 0, 200, false, function(value) workspace.Gravity = value
    end) playerSettingsSection:Textbox("重力", tostring(workspace.Gravity), function(value) workspace.Gravity = tonumber(value) or 196.2
    end) playerSettingsSection:Textbox("相机最大距离", tostring(LocalPlayer.CameraMaxZoomDistance), function(value) LocalPlayer.CameraMaxZoomDistance = tonumber(value)
        or 400
    end) playerSettingsSection:Textbox("最大血量", function(value)
        if LocalPlayer.Character then
            local humanoid = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if humanoid then
                humanoid.MaxHealth = tonumber(value) or 100
            end
        end
    end) playerSettingsSection:Textbox("血量", function(value)
        if LocalPlayer.Character then
            local humanoid = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if humanoid then
                humanoid.Health = tonumber(value) or 100
            end
        end
    end) playerSettingsSection:Dropdown("相机类型", {"Custom", "Attach", "Fixed", "Follow", "Watch", "Scriptable", "Track", "FirstPerson", "ThirdPerson"}, function(value)
        Camera.CameraType = Enum.CameraType[value]
    end) playerSettingsSection:Dropdown("相机模式", {"Classic", "LockFirstPerson"}, function(value) LocalPlayer.CameraMode = value
    end) playerSettingsSection:Toggle("相机穿透", false, function(value) LocalPlayer.DevCameraOcclusionMode = value and Enum.DevCameraOcclusionMode.Invisicam or Enum.DevCameraOcclusionMode.Zoom
    end)
    local freecam = nil
    local freecamEnabled = false
    local originalCameraType = nil
    local function loadFreecam() freecam = loadstring(nfnGet("https://raw.githubusercontent.com/Xingtaiduan/Script/refs/heads/main/Content/Freecam.lua"))(screenGui)
    end
    loadFreecam() playerSettingsSection:Toggle("自由相机", false, function(value)
        if value then
            if freecam then
                freecam()
            end
        else
            if freecam and freecam.stop then
                freecam.stop()
            end
        end
    end) playerSettingsSection:Textbox("自由相机速度", function(value)
        if freecam and freecam.setSpeed then
            freecam.setSpeed(tonumber(value))
        end
    end) playerSettingsSection:Toggle("自动跳跃", LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid").AutoJumpEnabled or false,
        function(value)
        if LocalPlayer.Character then
            local humanoid = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if humanoid then
                humanoid.AutoJumpEnabled = value
            end
        end
    end) playerSettingsSection:Button("刷新角色", function()
        if LocalPlayer.Character then
            notification("NF：提示", "已检测到角色", 5) LocalPlayer.Character = LocalPlayer.Character
            local humanoid = LocalPlayer.Character:WaitForChild("Humanoid")
            local hrp = LocalPlayer.Character:WaitForChild("HumanoidRootPart")
        else
            notification("NF：提示", "没有检测到角色", 5)
        end
    end)
    local utilitySection = mainTab:Section("工具", false) utilitySection:Button("飞行Gui V3", function() loadstring(nfnGet("https://raw.githubusercontent.com/Xingtaiduan/Script/main/Content/FlyGuiV3")
        )()
    end) utilitySection:Button("绕过闲置", function()
        for _, conn in ipairs(getconnections(LocalPlayer.Idled)) do
            if conn.Disable then
                conn:Disable()
            elseif conn.Disconnect then
                conn:Disconnect()
            end
        end
    end) utilitySection:Button("Delta键盘", function() loadstring(nfnGet("https://raw.githubusercontent.com/Xingtaiduan/Script/refs/heads/main/Content/DeltaKeyBoard.lua")
        )()
    end) utilitySection:Button("创建工具", function()
        local copyBin = Instance.new("HopperBin") copyBin.Name = "复制" copyBin.BinType = 3 copyBin.Parent = LocalPlayer.Backpack
        local deleteBin = Instance.new("HopperBin") deleteBin.Name = "删除" deleteBin.BinType = 4 deleteBin.Parent = LocalPlayer.Backpack
    end) utilitySection:Button("Infinite Yield", function() loadstring(game:GetObjects("rbxassetid://6695644299")[1].Source)()
    end) utilitySection:Button("BB+", function() loadstring(game:HttpGet("https://raw.githubusercontent.com/boyscp/scriscriptsc/main/bbn.lua"))()
    end) utilitySection:Button("重新加入", function()
        if # Players:GetPlayers() <= 1 then
            LocalPlayer:Kick("重新加入中...") wait() TeleportService:Teleport(game.PlaceId, LocalPlayer)
        else
            TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
        end
    end) utilitySection:Button("复制重连代码", function() setclipboard(string.format("game:GetService(\"TeleportService\"):Teleport(%d, game:GetService(\"Players\").LocalPlayer)",
        game.PlaceId))
    end) utilitySection:Button("复制重连实例代码", function() setclipboard(string.format("game:GetService(\"TeleportService\"):TeleportToPlaceInstance(%d, \"%s\", game:GetService(\"Players\").LocalPlayer)",
        game.PlaceId, game.JobId))
    end) utilitySection:Button("复制CFrame", function()
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            setclipboard("CFrame.new(" .. tostring(LocalPlayer.Character.HumanoidRootPart.Position) .. ")")
        end
    end) utilitySection:Button("Shiftlock", function() loadstring(nfnGet("https://raw.githubusercontent.com/Xingtaiduan/Script/refs/heads/main/Content/Shiftlock.lua")
        )()
    end) utilitySection:Button("高画质", function() loadstring(nfnGet("https://raw.githubusercontent.com/Xingtaiduan/Script/main/Content/HighQuality"))()
    end) utilitySection:Button("图形设置", function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MZEEN2424/Graphics/main/Graphics.xml"))()
    end) utilitySection:Toggle("全亮", false, function(value)
        if not value then
            Lighting.Ambient = Color3.new(0, 0, 0)
        end
        for _, effect in ipairs(Lighting:GetDescendants()) do
            if effect:IsA("PostEffect") then
                effect.Enabled = not value
            end
        end
    end) utilitySection:Toggle("去雾", false, function(value) Lighting.FogEnd = 100000
        for _, atmosphere in ipairs(Lighting:GetDescendants()) do
            if atmosphere:IsA("Atmosphere") then
                atmosphere:Destroy()
            end
        end
    end) utilitySection:Toggle("无阴影", false, function(value) Lighting.GlobalShadows = not value
    end) utilitySection:Toggle("飞行模式", false, function(value)
        if value then
            LocalPlayer.Character.Humanoid:ChangeState("Flying")
        end
    end) utilitySection:Toggle("无触碰", false, function(value)
        if not value then
            for _, part in ipairs(LocalPlayer.Character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanTouch = true
                end
            end
        end
    end) utilitySection:Button("载具飞行", function() startVehicleFly()
    end)
    local dragPart = Instance.new("Part") dragPart.Name = "_DragPart" dragPart.Anchored = true dragPart.CanCollide = false dragPart.Transparency = 1
    local dragAttachment = Instance.new("Attachment", dragPart)
    local dragging = false
    local dragUI = Instance.new("Frame", screenGui) dragUI.Position = UDim2.new(1, - 95, 1, - 90) dragUI.Size = UDim2.new(0, 70, 0, 70) dragUI.BackgroundTransparency = 1 dragUI.Visible = false
    local throwBtn = Instance.new("ImageButton", dragUI) throwBtn.Position = UDim2.new(- 0.007, 0, - 0.957, 0) throwBtn.Size = UDim2.new(0.59, 0, 0.59, 0)
        throwBtn.Image = "rbxassetid://121117383391041" throwBtn.BackgroundTransparency = 1
    local throwText = Instance.new("TextLabel", throwBtn) throwText.Position = UDim2.new(0.5, 0, 0.5, 0) throwText.AnchorPoint = Vector2.new(0.5, 0.5) throwText.Size = UDim2.new(0.7,
        0, 0.7, 0) throwText.TextSize = 14 throwText.Text = "扔" throwText.TextColor3 = Color3.new(1, 1, 1) throwText.BackgroundTransparency = 1
    local detachBtn = Instance.new("ImageButton", dragUI) detachBtn.Position = UDim2.new(- 0.787, 0, - 0.578, 0) detachBtn.Size = UDim2.new(0.59, 0, 0.59, 0)
        detachBtn.Image = "rbxassetid://121117383391041" detachBtn.BackgroundTransparency = 1
    local detachText = Instance.new("TextLabel", detachBtn) detachText.Position = UDim2.new(0.5, 0, 0.5, 0) detachText.AnchorPoint = Vector2.new(0.5, 0.5)
        detachText.Size = UDim2.new(0.7, 0, 0.7, 0) detachText.TextSize = 14 detachText.Text = "卸下" detachText.TextColor3 = Color3.new(1, 1, 1) detachText.BackgroundTransparency = 1
    local function startDrag(part) draggedPart = part dragging = true part.CanCollide = false dragUI.Visible = true
        if part:FindFirstChild("Attachment") then
            part.Attachment:Destroy()
        end
        if part:FindFirstChild("AlignPosition") then
            part.AlignPosition:Destroy()
        end
        if part:FindFirstChild("Torque") then
            part.Torque:Destroy()
        end
        local newAttachment = Instance.new("Attachment", part)
        local alignPos = Instance.new("AlignPosition", part) alignPos.MaxForce = 1000000000 alignPos.MaxVelocity = math.huge alignPos.Responsiveness = 200 alignPos.Attachment0 = newAttachment alignPos.Attachment1 = dragAttachment
        local highlight = Instance.new("Highlight", part) highlight.FillTransparency = 1 highlight.OutlineColor = Color3.new(1, 1, 1)
        if flags.ObjectTorque then
            local torque = Instance.new("Torque", part) torque.Torque = Vector3.new(1000000, 1000000, 1000000) torque.Attachment0 = newAttachment draggedTorque = torque
        end
        local function stopDrag() dragging = false part.CanCollide = true dragUI.Visible = false
            if flags.ObjectTorque then
                part.AssemblyLinearVelocity = Vector3.zero part.AssemblyAngularVelocity = Vector3.zero
                if draggedTorque then
                    draggedTorque:Destroy()
                end
            end
            newAttachment:Destroy() alignPos:Destroy() highlight:Destroy()
        end
        local function throwPart() stopDrag() part.Velocity = Camera.CFrame.LookVector * flags.ThrowStrength
        end
        throwBtn.MouseButton1Click:Connect(throwPart) detachBtn.MouseButton1Click:Connect(stopDrag)
        local dragDistance =(LocalPlayer.Character.HumanoidRootPart.Position - part:GetPivot().Position).Magnitude - 1.5 task.spawn(function()
            while true do
                if not part.Parent or not canNetworkOwn(part) then
                    stopDrag()
                    break
                end
                if not dragging then
                    break
                end
                local head = LocalPlayer.Character:FindFirstChild("Head")
                if head then
                    dragAttachment.WorldCFrame = Camera.CFrame * CFrame.new(0, 0, - dragDistance)
                else
                    if isMobile then
                        dragAttachment.WorldCFrame = CFrame.lookAlong(LocalPlayer.Character.HumanoidRootPart.Position, Camera.CFrame.LookVector * Vector3.new(1,
                            0, 1)) * CFrame.new(3, 0, - 8)
                    else
                        dragAttachment.WorldCFrame = CFrame.new(Mouse.UnitRay.Origin + Mouse.UnitRay.Direction * dragDistance)
                    end
                end
                RunService.RenderStepped:Wait()
            end
        end)
    end
    throwBtn.MouseButton1Click:Connect(function() throwPart()
    end) detachBtn.MouseButton1Click:Connect(function() stopDrag()
    end)
    local networkSection = mainTab:Section("网络所有权", false)
    local selectPlayerDropdown = nil
    local function getPlayerList()
        local list = {}
        for _, player in ipairs(Players:GetPlayers()) do
            list[player.Name] = player.Name
        end
        return list
    end
    networkSection:Dropdown("选择玩家", "SelectPlayer", getPlayerList(), function(value) selectedTargetPlayer = value
    end) addConnection(Players.PlayerAdded:Connect(function(player)
        if selectPlayerDropdown then
            selectPlayerDropdown:AddOption(player.Name)
        end
    end)) addConnection(Players.PlayerRemoving:Connect(function(player)
        if selectPlayerDropdown then
            selectPlayerDropdown:RemoveOption(player.Name)
        end
    end)) networkSection:Button("传送未锚固物体给他", function()
        if not selectedTargetPlayer then
            notification("NF：提示", "请先选择玩家", 5)
            return
        end
        if not Players[selectedTargetPlayer] or not Players[selectedTargetPlayer].Character then
            return
        end
        for _, part in pairs(unanchoredParts) do
            if part.Parent and not part:IsDescendantOf(LocalPlayer.Character) then
                if canNetworkOwn(part) then
                    part.CFrame = Players[selectedTargetPlayer].Character:GetPivot()
                end
            end
        end
    end) networkSection:Button("使用未锚固物体甩飞", function()
        if not selectedTargetPlayer then
            notification("NF：提示", "请先选择玩家", 5)
            return
        end
        local targetChar = Players[selectedTargetPlayer].Character
        if not targetChar then
            return
        end
        for _, part in pairs(unanchoredParts) do
            if part.Parent and not part:IsDescendantOf(LocalPlayer.Character) and canNetworkOwn(part) then
                if not targetChar.Parent then
                    task.wait() part.CFrame = targetChar:GetPivot() part.Velocity = Vector3.new(0, 1000000, 0)
                    if not targetChar.Parent or targetChar.PrimaryPart.Velocity.Magnitude > 200 then
                        break
                    end
                end
            end
        end
    end) networkSection:Button("传送未锚固物体至自己", function()
        for _, part in pairs(unanchoredParts) do
            if part.Parent and not part:IsDescendantOf(LocalPlayer.Character) then
                part.CFrame = LocalPlayer.Character.HumanoidRootPart.CFrame
            end
        end
    end) networkSection:Toggle("拖动未锚固物体", "DragUnanchored", false, function(value)
        if value then
            dragPart.Parent = workspace
        else
            dragPart.Parent = nil dragging = false
            if stopDrag then
                stopDrag()
            end
        end
    end) networkSection:Slider("扔的力度", "ThrowStrength", 350, 0, 500, false) networkSection:Toggle("物体旋转", "ObjectTorque", false) networkSection:Toggle("最大模拟半径",
        "MaxSimulation", false)
    local teleportSection = networkSection:Section("传送未锚固物体")
    local teleportPoint = nil teleportSection:Button("设置传送点", function() pcall(function()
            if workspace:FindFirstChild("BasedropCord") then
                workspace.BasedropCord:Destroy()
            end
        end)
        local point = Instance.new("Part") point.Name = "BasedropCord" point.Anchored = true point.CanCollide = false point.Parent = workspace point.Shape = Enum.PartType.Ball point.Size = Vector3.new(2,
            2, 2) point.Color = Color3.fromRGB(0, 217, 255) point.Material = Enum.Material.ForceField point.CFrame = LocalPlayer.Character.HumanoidRootPart.CFrame teleportPoint = point.CFrame
    end) teleportSection:Button("删除传送点", function() pcall(function()
            if workspace:FindFirstChild("BasedropCord") then
                workspace.BasedropCord:Destroy()
            end
        end)
    end)
    local selectedItems = {}
    local selectedCountLabel = teleportSection:Label("选择物品中个数：0")
    local function updateSelectedCount() selectedCountLabel.Text = "选择物品中个数：" .. # selectedItems
    end
    teleportSection:Toggle("点击以选择物品", "SelectingItems", false)
    local itemNameLabel = teleportSection:Label("物品名称：nil")
    local itemHighlight = Instance.new("Highlight", CoreGui) itemHighlight.FillColor = Color3.new(0, 1, 0) itemHighlight.OutlineColor = Color3.new(0, 1, 0)
        teleportSection:Toggle("点击以查看物品名称", "ShowItemName", false) teleportSection:Textbox("输入想选择物品的名称", "Textbox", "", function(value)
        local count = 0
        for _, descendant in ipairs(workspace:GetDescendants()) do
            if descendant:IsA("BasePart") and canNetworkOwn(descendant) then
                table.insert(selectedItems, descendant) count = count + 1
            end
        end
        updateSelectedCount() notification("NF：提示", "共找到" .. count .. "个物品", 5)
    end) teleportSection:Textbox("输入想选择物品的名称(match)", "Textbox", "", function(value)
        local count = 0
        for _, descendant in ipairs(workspace:GetDescendants()) do
            if descendant:IsA("BasePart") and canNetworkOwn(descendant) and descendant.Name:match(value) then
                table.insert(selectedItems, descendant) count = count + 1
            end
        end
        updateSelectedCount() notification("NF：提示", "共找到" .. count .. "个物品", 5)
    end) teleportSection:Button("取消选择所有物品", function()
        for _, item in pairs(selectedItems) do
            pcall(function()
                if item.Highlight then
                    item.Highlight:Destroy()
                end
            end)
        end
        selectedItems = {} updateSelectedCount()
    end) teleportSection:Button("传送物品至所选地点", function()
        if teleportPoint then
            for _, item in pairs(selectedItems) do
                item.CFrame = teleportPoint
            end
        end
    end)
    local objectOrbitSection = networkSection:Section("物体环绕", false) objectOrbitSection:Toggle("开关", "Blackhole", false) objectOrbitSection:Slider("半径",
        "RingRadius", 50, 0, 100, false) objectOrbitSection:Textbox("高度", "RingHeight", 100) objectOrbitSection:Textbox("旋转速度", "RotationSpeed", 10)
        objectOrbitSection:Textbox("吸引力强度", "AttractionStrength", 1000) addConnection(RunService.Heartbeat:Connect(function()
        if flags.MaxSimulation then
            LocalPlayer.SimulationRadius = math.huge
        end
        if flags.Blackhole then
            local center = LocalPlayer.Character.HumanoidRootPart.Position
            for _, part in pairs(unanchoredParts) do
                task.wait()
                if part.Parent and not part:IsDescendantOf(LocalPlayer.Character) then
                    if canNetworkOwn(part) then
                        part.Massless = true
                        local partPos = part.Position
                        local distance =(Vector3.new(partPos.X, center.Y, partPos.Z) - center).Magnitude
                        local angle = math.atan2(partPos.Z - center.Z, partPos.X - center.X) + math.rad(flags.RotationSpeed) part.Velocity =(Vector3.new(center.X + math.cos(angle)
                            * math.min(flags.RingRadius, distance), center.Y + flags.RingHeight * math.abs(math.sin((partPos.Y - center.Y) / flags.RingHeight)),
                            center.Z + math.sin(angle) * math.min(flags.RingRadius, distance)) - part.Position).unit * flags.AttractionStrength
                    end
                end
            end
        end
    end))
    local npcControlSection = networkSection:Section("NPC控制", false)
    local npcHighlight = Instance.new("Highlight", CoreGui) npcHighlight.FillTransparency = 1
    local selectedNPCLabel = npcControlSection:Label("当前已选择NPC：无") npcControlSection:Toggle("点击以选择NPC", "ClickNPC", false) npcControlSection:Button("杀死NPC",
        function()
        if selectedNPC and canNetworkOwn(selectedNPCPart) then
            local humanoid = selectedNPC:FindFirstChildOfClass("Humanoid")
            if humanoid then
                humanoid.Health = 0
            end
        end
    end) npcControlSection:Button("带来NPC", function()
        if selectedNPC and canNetworkOwn(selectedNPCPart) then
            selectedNPC:PivotTo(LocalPlayer.Character.HumanoidRootPart.CFrame)
        end
    end) npcControlSection:Button("传送至NPC", function()
        if selectedNPC then
            LocalPlayer.Character:PivotTo(selectedNPC:GetPivot())
        end
    end)
    local originalCharacter = nil npcControlSection:Toggle("控制NPC", "ControlNPC", false, function(value)
        if value then
            if selectedNPC and canNetworkOwn(selectedNPCPart) then
                originalCharacter = LocalPlayer.Character LocalPlayer.Character = selectedNPC
                local humanoid = selectedNPC:FindFirstChildOfClass("Humanoid")
                if humanoid then
                    Camera.CameraSubject = humanoid
                end
            end
        else
            if originalCharacter then
                LocalPlayer.Character = originalCharacter Camera.CameraSubject = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            end
        end
    end) npcControlSection:Button("甩飞NPC", function()
        if selectedNPC and selectedNPCPart and canNetworkOwn(selectedNPCPart) then
            selectedNPCPart.Velocity = Vector3.new(9000000000, 9000000000, 9000000000)
        end
    end) npcControlSection:Toggle("冻住NPC", "FreezeNPC", false, function(value)
        if value then
            if selectedNPC and canNetworkOwn(selectedNPCPart) then
                local bodyPos = Instance.new("BodyPosition") bodyPos.Name = "_BodyPosition" bodyPos.Parent = selectedNPCPart bodyPos.Position = selectedNPCPart.Position bodyPos.MaxForce = Vector3.new(math.huge,
                    math.huge, math.huge)
                local bodyGyro = Instance.new("BodyGyro") bodyGyro.Name = "_BodyGyro" bodyGyro.Parent = selectedNPCPart bodyGyro.CFrame = selectedNPCPart.CFrame bodyGyro.MaxTorque = Vector3.new(math.huge,
                    math.huge, math.huge)
            end
        else
            if selectedNPC and selectedNPCPart then
                for _, child in ipairs(selectedNPCPart:GetChildren()) do
                    if child.Name == "_BodyPosition" or child.Name == "_BodyGyro" then
                        child:Destroy()
                    end
                end
            end
        end
    end) npcControlSection:Button("让NPC跳", function()
        if selectedNPC and canNetworkOwn(selectedNPCPart) then
            local humanoid = selectedNPC:FindFirstChildOfClass("Humanoid")
            if humanoid then
                humanoid:ChangeState(3)
            end
        end
    end) npcControlSection:Toggle("NPC杀戮光环", "NPCKillAura", false, function(value)
        while flags.NPCKillAura do
            for model, _ in pairs(npcModels) do
                local aimPart = model:FindFirstChild("HumanoidRootPart") or model:FindFirstChildWhichIsA("BasePart")
                if aimPart and canNetworkOwn(aimPart) then
                    if(LocalPlayer.Character.HumanoidRootPart.Position - aimPart.Position).Magnitude <= flags.NPCKillAuraRange then
                        local humanoid = model:FindFirstChildOfClass("Humanoid")
                        if humanoid then
                            humanoid.Health = 0
                        end
                    end
                end
            end
            RunService.RenderStepped:Wait()
        end
    end) npcControlSection:Slider("NPC杀戮光环范围", "NPCKillAuraRange", 15, 0, 50, false) Mouse.Button1Down:Connect(function()
        if not Mouse.Target then
            return
        end
        local model = Mouse.Target:FindFirstAncestorOfClass("Model")
        if flags.ClickNPC then
            if model then
                if not Players:GetPlayerFromCharacter(model) then
                    local primaryPart = model.PrimaryPart or model:FindFirstChildWhichIsA("BasePart")
                    if primaryPart then
                        selectedNPC = model selectedNPCPart = primaryPart selectedNPCLabel.Text = "当前已选择NPC：" .. model.Name npcHighlight.Adornee = model npcHighlight.OutlineColor = Color3.fromRGB(23,
                            232, 155)
                    else
                        npcHighlight.Adornee = Mouse.Target:FindFirstAncestorOfClass("Model") npcHighlight.OutlineColor = Color3.fromRGB(255, 0, 0)
                    end
                end
            end
        end
        local targetPart = Mouse.Target
        if targetPart:IsA("BasePart") and canNetworkOwn(targetPart) then
            if flags.DragUnanchored and not dragging then
                startDrag(targetPart)
            end
            if flags.SelectingItems then
                local index = table.find(selectedItems, targetPart)
                if index then
                    table.remove(selectedItems, index) updateSelectedCount() pcall(function()
                        if targetPart.Highlight then
                            targetPart.Highlight:Destroy()
                        end
                    end)
                else
                    table.insert(selectedItems, targetPart) updateSelectedCount() Instance.new("Highlight", targetPart).FillTransparency = 1
                end
            end
            if flags.ShowItemName then
                itemHighlight.Adornee = targetPart itemNameLabel.Text = "物品名称：" .. targetPart.Name
            end
        end
    end)
    local function createFloatUI()
        local floatUI = Instance.new("Frame", screenGui) floatUI.Visible = false floatUI.Position = UDim2.new(0.5, 0, 0.5, 0)
        local clickPoint = Instance.new("ImageLabel") clickPoint.Name = "ClickPoint_Temp" clickPoint.Size = UDim2.new(0, 40, 0, 40) clickPoint.Position = UDim2.new(0.5,
            0, 0.5, 0) clickPoint.BackgroundTransparency = 1 clickPoint.Draggable = true clickPoint.Active = true clickPoint.Image = "rbxassetid://110626268563466" clickPoint.ZIndex = 100000
        local clickPointText = Instance.new("TextLabel", clickPoint) clickPointText.Position = UDim2.new(0.5, 0, 0.5, 0) clickPointText.AnchorPoint = Vector2.new(0.5,
            0.5) clickPointText.Size = UDim2.new(0.7, 0, 0.7, 0) clickPointText.TextSize = 14 clickPointText.Text = "1" clickPointText.TextColor3 = Color3.new(0, 0,
            0) clickPointText.BackgroundTransparency = 1 clickPointText.ZIndex = 100001
        local controlPanel = Instance.new("Frame", screenGui) controlPanel.BorderSizePixel = 0 controlPanel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            controlPanel.Size = UDim2.new(0, 30, 0, 192) controlPanel.Position = UDim2.new(0, 16, 0, 34) controlPanel.BackgroundTransparency = 0.5 controlPanel.Draggable = true controlPanel.Active = true controlPanel.Visible = false
        local uiList = Instance.new("UIListLayout", controlPanel)
        local icons = {Start = "rbxassetid://128832474920642", Stop = "rbxassetid://113047868752296", AddButton = "rbxassetid://80871366492449", DeleteButton = "rbxassetid://122610572797061",
            EyesOn = "rbxassetid://82900330630483", EyesOff = "rbxassetid://89558029527587", ClickPoint = "rbxassetid://110626268563466", ClickPointClicking = "rbxassetid://104432635380836"}
        local function createIconButton(parent, image)
            local btn = Instance.new("ImageButton") btn.BorderSizePixel = 0 btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255) btn.Size = UDim2.new(0, 30, 0,
                30) btn.BackgroundTransparency = 1 btn.Image = image btn.Parent = parent
            return btn
        end
        local autoClicking = false
        local clickDelay = 0
        local clickPointCount = 1
        local startStopBtn = createIconButton(controlPanel, icons.Start) startStopBtn.MouseButton1Click:Connect(function() autoClicking = not autoClicking controlPanel.BackgroundColor3 = autoClicking and Color3.fromRGB(23,
            232, 155) or Color3.fromRGB(255, 255, 255)
            if autoClicking then
                for _, child in ipairs(floatUI:GetChildren()) do
                    if child:IsA("ImageLabel") then
                        child.Active = false child.Image = icons.ClickPointClicking
                    end
                end
                startStopBtn.Image = icons.Stop
            else
                for _, child in ipairs(floatUI:GetChildren()) do
                    if child:IsA("ImageLabel") then
                        child.Active = true child.Image = icons.ClickPoint
                    end
                end
                startStopBtn.Image = icons.Start
                while autoClicking do
                    for _, child in ipairs(floatUI:GetChildren()) do
                        if child:IsA("ImageLabel") then
                            local size = child.AbsoluteSize
                            local pos = child.AbsolutePosition
                            local x = pos.X + size.X / 2 + screenOffsetX
                            local y = pos.Y + size.Y / 2 + screenOffsetY
                            if isMobile then
                                local touchId = math.random(999) VirtualInputManager:SendTouchEvent(touchId, 0, x, y) task.wait() VirtualInputManager:SendTouchEvent(touchId,
                                    2, x, y)
                            else
                                VirtualInputManager:SendMouseButtonEvent(x, y, 0, true, game, 0) task.wait() VirtualInputManager:SendMouseButtonEvent(x, y, 0,
                                    false, game, 0)
                            end
                        end
                    end
                    task.wait(clickDelay)
                end
            end
        end)
        local addBtn = createIconButton(controlPanel, icons.AddButton) addBtn.MouseButton1Click:Connect(function()
            local newPoint = clickPoint:Clone() newPoint.Parent = floatUI newPoint.TextLabel.Text = clickPointCount clickPointCount = clickPointCount + 1
        end)
        local deleteBtn = createIconButton(controlPanel, icons.DeleteButton) deleteBtn.MouseButton1Click:Connect(function()
            local children = floatUI:GetChildren()
            if # children == 0 then
                return
            end
            children[# children]:Destroy()
            if clickPointCount > 1 then
                clickPointCount = clickPointCount - 1
            end
        end)
        local eyesBtn = createIconButton(controlPanel, icons.EyesOn)
        local eyesVisible = true eyesBtn.MouseButton1Click:Connect(function() eyesVisible = not eyesVisible eyesBtn.Image = eyesVisible and icons.EyesOn or icons.EyesOff
            for _, child in ipairs(floatUI:GetChildren()) do
                if child:IsA("ImageLabel") then
                    child.Visible = eyesVisible
                end
            end
        end)
        local clickerSection = mainTab:Section("连点器", false) clickerSection:Toggle("显示UI", "Toggle", false, function(value) floatUI.Visible = value controlPanel.Visible = value
        end) clickerSection:Textbox("点击延迟(输入数字)", "Textbox", "", function(value)
            if tonumber(value) then
                clickDelay = tonumber(value)
            end
        end)
    end
    local function createMusicPlayer()
        local musicUI = {} musicUI.ScreenGui = screenGui musicUI.MainFrame = Instance.new("Frame", musicUI.ScreenGui) musicUI.MainFrame.Active = true musicUI.MainFrame.BorderSizePixel = 0 musicUI.MainFrame.BackgroundColor3 = Color3.fromRGB(255,
            255, 255) musicUI.MainFrame.Size = UDim2.new(0, 500, 0, 300) musicUI.MainFrame.Position = UDim2.new(0, 172, 0, 7) musicUI.MainFrame.Name = "MainFrame" musicUI.MainFrame.Visible = false
        local dragDetector = Instance.new("UIDragDetector", musicUI.MainFrame) musicUI.BottomFrame = Instance.new("Frame", musicUI.MainFrame) musicUI.BottomFrame.Active = true musicUI.BottomFrame.BorderSizePixel = 0 musicUI.BottomFrame.BackgroundColor3 = Color3.fromRGB(255,
            255, 255) musicUI.BottomFrame.AnchorPoint = Vector2.new(0, 1) musicUI.BottomFrame.Size = UDim2.new(1, 0, 0, 62) musicUI.BottomFrame.Position = UDim2.new(0,
            0, 1, 0) musicUI.BottomFrame.Name = "BottomFrame" musicUI.CurrentSongName = Instance.new("TextLabel", musicUI.BottomFrame) musicUI.CurrentSongName.BorderSizePixel = 0 musicUI.CurrentSongName.TextSize = 13 musicUI.CurrentSongName.TextXAlignment = Enum.TextXAlignment.Left musicUI.CurrentSongName.BackgroundColor3 = Color3.fromRGB(255,
            255, 255) musicUI.CurrentSongName.Size = UDim2.new(0, 86, 0, 18) musicUI.CurrentSongName.Text = "歌曲名称" musicUI.CurrentSongName.Name = "Current_SongName" musicUI.CurrentSongName.Position = UDim2.new(0,
            10, 0, 7) musicUI.CurrentSinger = Instance.new("TextLabel", musicUI.BottomFrame) musicUI.CurrentSinger.BorderSizePixel = 0 musicUI.CurrentSinger.TextSize = 10 musicUI.CurrentSinger.TextXAlignment = Enum.TextXAlignment.Left musicUI.CurrentSinger.BackgroundColor3 = Color3.fromRGB(255,
            255, 255) musicUI.CurrentSinger.Size = UDim2.new(0, 78, 0, 14) musicUI.CurrentSinger.Text = "歌手" musicUI.CurrentSinger.Name = "Current_Singer" musicUI.CurrentSinger.Position = UDim2.new(0,
            10, 0, 27) musicUI.CurrentTime = Instance.new("TextLabel", musicUI.BottomFrame) musicUI.CurrentTime.BorderSizePixel = 0 musicUI.CurrentTime.TextSize = 10 musicUI.CurrentTime.BackgroundColor3 = Color3.fromRGB(255,
            255, 255) musicUI.CurrentTime.Size = UDim2.new(0.2, 0, 0.3, 0) musicUI.CurrentTime.Text = "00:00/00:00" musicUI.CurrentTime.Name = "Current_Time" musicUI.CurrentTime.Position = UDim2.new(0,
            390, 0, 10) musicUI.Progress = Instance.new("Frame", musicUI.BottomFrame) musicUI.Progress.Active = true musicUI.Progress.BorderSizePixel = 0 musicUI.Progress.BackgroundColor3 = Color3.fromRGB(186,
            191, 198) musicUI.Progress.Size = UDim2.new(1, 0, 0, 4) musicUI.Progress.Name = "Progress" musicUI.Fill = Instance.new("Frame", musicUI.Progress)
            musicUI.Fill.BorderSizePixel = 0 musicUI.Fill.BackgroundColor3 = Color3.fromRGB(252, 47, 47) musicUI.Fill.Size = UDim2.new(0, 0, 1, 0) musicUI.Fill.Name = "Fill" musicUI.Circle = Instance.new("Frame",
            musicUI.Fill) musicUI.Circle.ZIndex = 2 musicUI.Circle.BorderSizePixel = 0 musicUI.Circle.BackgroundColor3 = Color3.fromRGB(252, 47, 47) musicUI.Circle.AnchorPoint = Vector2.new(1,
            0.5) musicUI.Circle.Size = UDim2.new(0, 10, 0, 10) musicUI.Circle.Position = UDim2.new(1, 0, 0.5, 0) musicUI.Circle.Name = "Circle"
        local circleCorner = Instance.new("UICorner", musicUI.Circle) circleCorner.CornerRadius = UDim.new(0, 10)
        local fillPadding = Instance.new("UIPadding", musicUI.Fill) fillPadding.PaddingLeft = UDim.new(0, 5) musicUI.Play = Instance.new("ImageButton", musicUI.BottomFrame)
            musicUI.Play.BorderSizePixel = 0 musicUI.Play.BackgroundTransparency = 1 musicUI.Play.BackgroundColor3 = Color3.fromRGB(255, 255, 255) musicUI.Play.ImageColor3 = Color3.fromRGB(4,
            5, 6) musicUI.Play.AnchorPoint = Vector2.new(0.5, 0.5) musicUI.Play.Image = "rbxassetid://129543182573744" musicUI.Play.Size = UDim2.new(0, 40, 0, 40)
            musicUI.Play.Name = "Play" musicUI.Play.Position = UDim2.new(0.5, 0, 0.5, 5) musicUI.Previous = Instance.new("ImageButton", musicUI.BottomFrame) musicUI.Previous.BorderSizePixel = 0 musicUI.Previous.BackgroundTransparency = 1 musicUI.Previous.BackgroundColor3 = Color3.fromRGB(255,
            255, 255) musicUI.Previous.ImageColor3 = Color3.fromRGB(4, 5, 6) musicUI.Previous.AnchorPoint = Vector2.new(0.5, 0.5) musicUI.Previous.Image = "rbxassetid://114138954917019" musicUI.Previous.Size = UDim2.new(0,
            25, 0, 25) musicUI.Previous.Name = "Previous" musicUI.Previous.Position = UDim2.new(0.5, - 50, 0.5, 5) musicUI.Next = Instance.new("ImageButton",
            musicUI.BottomFrame) musicUI.Next.BorderSizePixel = 0 musicUI.Next.BackgroundTransparency = 1 musicUI.Next.BackgroundColor3 = Color3.fromRGB(255, 255,
            255) musicUI.Next.ImageColor3 = Color3.fromRGB(4, 5, 6) musicUI.Next.AnchorPoint = Vector2.new(0.5, 0.5) musicUI.Next.Image = "rbxassetid://128554058391470" musicUI.Next.Size = UDim2.new(0,
            25, 0, 25) musicUI.Next.Name = "Next" musicUI.Next.Position = UDim2.new(0.5, 50, 0.5, 5) musicUI.Like = Instance.new("ImageButton", musicUI.BottomFrame)
            musicUI.Like.BorderSizePixel = 0 musicUI.Like.BackgroundTransparency = 1 musicUI.Like.BackgroundColor3 = Color3.fromRGB(255, 255, 255) musicUI.Like.ImageColor3 = Color3.fromRGB(4,
            5, 6) musicUI.Like.AnchorPoint = Vector2.new(0.5, 0.5) musicUI.Like.Image = "rbxassetid://122940095996865" musicUI.Like.Size = UDim2.new(0, 25, 0, 25)
            musicUI.Like.Name = "Like" musicUI.Like.Position = UDim2.new(0.5, - 100, 0.5, 5) musicUI.Loop = Instance.new("ImageButton", musicUI.BottomFrame) musicUI.Loop.BorderSizePixel = 0 musicUI.Loop.BackgroundTransparency = 1 musicUI.Loop.BackgroundColor3 = Color3.fromRGB(255,
            255, 255) musicUI.Loop.ImageColor3 = Color3.fromRGB(4, 5, 6) musicUI.Loop.AnchorPoint = Vector2.new(0.5, 0.5) musicUI.Loop.Image = "rbxassetid://116146140475722" musicUI.Loop.Size = UDim2.new(0,
            25, 0, 25) musicUI.Loop.Name = "Loop" musicUI.Loop.Position = UDim2.new(0.5, 100, 0.5, 5)
        local bottomCorner = Instance.new("UICorner", musicUI.BottomFrame)
        local bottomPadding = Instance.new("UIPadding", musicUI.BottomFrame) bottomPadding.PaddingBottom = UDim.new(0, 10) musicUI.ToggleLyric = Instance.new("TextButton",
            musicUI.BottomFrame) musicUI.ToggleLyric.TextWrapped = true musicUI.ToggleLyric.BorderSizePixel = 0 musicUI.ToggleLyric.TextScaled = true musicUI.ToggleLyric.BackgroundColor3 = Color3.fromRGB(255,
            255, 255) musicUI.ToggleLyric.BackgroundTransparency = 1 musicUI.ToggleLyric.Size = UDim2.new(0, 30, 0, 30) musicUI.ToggleLyric.Text = "∧" musicUI.ToggleLyric.Name = "ToggleLyric" musicUI.ToggleLyric.Position = UDim2.new(0,
            450, 0, 27)
        local mainCorner = Instance.new("UICorner", musicUI.MainFrame) musicUI.Title = Instance.new("TextLabel", musicUI.MainFrame) musicUI.Title.BorderSizePixel = 0 musicUI.Title.TextSize = 15 musicUI.Title.BackgroundColor3 = Color3.fromRGB(255,
            255, 255) musicUI.Title.BackgroundTransparency = 1 musicUI.Title.Size = UDim2.new(0, 96, 0, 24) musicUI.Title.Text = "网易云音乐" musicUI.Title.Name = "Title" musicUI.Title.Position = UDim2.new(0,
            6, 0, 5) musicUI.CloseButton = Instance.new("ImageButton", musicUI.MainFrame) musicUI.CloseButton.BorderSizePixel = 0 musicUI.CloseButton.BackgroundColor3 = Color3.fromRGB(255,
            255, 255) musicUI.CloseButton.ImageColor3 = Color3.fromRGB(4, 5, 6) musicUI.CloseButton.Image = "rbxassetid://137161637202736" musicUI.CloseButton.Size = UDim2.new(0,
            18, 0, 18) musicUI.CloseButton.Name = "CloseButton" musicUI.CloseButton.Position = UDim2.new(0.95, 0, 0, 10) musicUI.Search = Instance.new("TextBox",
            musicUI.MainFrame) musicUI.Search.CursorPosition = - 1 musicUI.Search.Name = "Search" musicUI.Search.BorderSizePixel = 0 musicUI.Search.TextColor3 = Color3.fromRGB(4,
            5, 6) musicUI.Search.BackgroundColor3 = Color3.fromRGB(241, 242, 243) musicUI.Search.PlaceholderText = "搜索..." musicUI.Search.Size = UDim2.new(0, 100, 0,
            18) musicUI.Search.Position = UDim2.new(0.7, 0, 0, 10) musicUI.Search.Text = ""
        local searchCorner = Instance.new("UICorner", musicUI.Search)
        local searchIcon = Instance.new("ImageLabel", musicUI.Search) searchIcon.BorderSizePixel = 0 searchIcon.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            searchIcon.Image = "rbxassetid://88867690872223" searchIcon.Size = UDim2.new(0, 18, 0, 18) searchIcon.BackgroundTransparency = 1 musicUI.Pages = Instance.new("Frame",
            musicUI.MainFrame) musicUI.Pages.BorderSizePixel = 0 musicUI.Pages.BackgroundColor3 = Color3.fromRGB(255, 255, 255) musicUI.Pages.AnchorPoint = Vector2.new(0,
            1) musicUI.Pages.Size = UDim2.new(1, 0, 0.67, 0) musicUI.Pages.Position = UDim2.new(0, 0, 1, - 62) musicUI.Pages.Name = "Pages" musicUI.LeftFrame = Instance.new("ScrollingFrame",
            musicUI.Pages) musicUI.LeftFrame.BorderSizePixel = 0 musicUI.LeftFrame.Name = "LeftFrame" musicUI.LeftFrame.BackgroundColor3 = Color3.fromRGB(241, 242,
            243) musicUI.LeftFrame.AnchorPoint = Vector2.new(0, 1) musicUI.LeftFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y musicUI.LeftFrame.Size = UDim2.new(0,
            98, 1, 0) musicUI.LeftFrame.ScrollBarImageColor3 = Color3.fromRGB(94, 101, 112) musicUI.LeftFrame.Position = UDim2.new(0, 0, 1, 0) musicUI.LeftFrame.ScrollBarThickness = 1
        local leftListLayout = Instance.new("UIListLayout", musicUI.LeftFrame) leftListLayout.Padding = UDim.new(0.005, 0)
        local exampleTab = Instance.new("TextButton", musicUI.LeftFrame) exampleTab.TextWrapped = true exampleTab.BorderSizePixel = 0 exampleTab.TextSize = 12 exampleTab.BackgroundColor3 = Color3.fromRGB(255,
            255, 255) exampleTab.Size = UDim2.new(1, 0, 0, 30) exampleTab.Text = "ExampleTab" exampleTab.Name = "ExampleTab" exampleTab.Visible = false
        local exampleFrame = Instance.new("ScrollingFrame", musicUI.Pages) exampleFrame.Visible = false exampleFrame.BorderSizePixel = 0 exampleFrame.CanvasPosition = Vector2.new(3,
            0) exampleFrame.Name = "ExampleFrame" exampleFrame.BackgroundColor3 = Color3.fromRGB(241, 242, 243) exampleFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y exampleFrame.Size = UDim2.new(1,
            - 98, 1, 0) exampleFrame.ScrollBarImageColor3 = Color3.fromRGB(95, 102, 113) exampleFrame.Position = UDim2.new(0, 98, 0, 0) exampleFrame.ScrollBarThickness = 3
        local exampleListLayout = Instance.new("UIListLayout", exampleFrame) exampleListLayout.Padding = UDim.new(0.005, 0)
        local tempButton = Instance.new("TextButton", exampleFrame) tempButton.BorderSizePixel = 0 tempButton.TextSize = 10 tempButton.BackgroundColor3 = Color3.fromRGB(255,
            255, 255) tempButton.Size = UDim2.new(1, 0, 0, 30) tempButton.Text = "" tempButton.Name = "TempButton" tempButton.Visible = false
        local tempNumber = Instance.new("TextLabel", tempButton) tempNumber.BorderSizePixel = 0 tempNumber.TextXAlignment = Enum.TextXAlignment.Left tempNumber.BackgroundColor3 = Color3.fromRGB(255,
            255, 255) tempNumber.BackgroundTransparency = 1 tempNumber.Size = UDim2.new(0, 10, 1, 0) tempNumber.Name = "Number" tempNumber.Position = UDim2.new(0,
            10, 0, 0)
        local tempSongName = Instance.new("TextLabel", tempButton) tempSongName.BorderSizePixel = 0 tempSongName.TextSize = 10 tempSongName.TextXAlignment = Enum.TextXAlignment.Left tempSongName.BackgroundColor3 = Color3.fromRGB(255,
            255, 255) tempSongName.BackgroundTransparency = 1 tempSongName.Size = UDim2.new(0, 10, 1, 0) tempSongName.Name = "SongName" tempSongName.Position = UDim2.new(0,
            30, 0, 0)
        local tempSinger = Instance.new("TextLabel", tempButton) tempSinger.BorderSizePixel = 0 tempSinger.TextSize = 10 tempSinger.TextXAlignment = Enum.TextXAlignment.Left tempSinger.BackgroundColor3 = Color3.fromRGB(255,
            255, 255) tempSinger.BackgroundTransparency = 1 tempSinger.Size = UDim2.new(0, 10, 1, 0) tempSinger.Name = "Singer" tempSinger.Position = UDim2.new(0.55,
            0, 0, 0)
        local tempDuration = Instance.new("TextLabel", tempButton) tempDuration.BorderSizePixel = 0 tempDuration.TextSize = 10 tempDuration.TextXAlignment = Enum.TextXAlignment.Left tempDuration.BackgroundColor3 = Color3.fromRGB(255,
            255, 255) tempDuration.BackgroundTransparency = 1 tempDuration.Size = UDim2.new(0, 10, 1, 0) tempDuration.Position = UDim2.new(0.8, 0, 0, 0)
        local topDivider = Instance.new("Frame", musicUI.Pages) topDivider.ZIndex = 2 topDivider.BorderSizePixel = 0 topDivider.BackgroundColor3 = Color3.fromRGB(199,
            203, 209) topDivider.AnchorPoint = Vector2.new(0.5, 0) topDivider.Size = UDim2.new(0.975, 0, 0, 1) topDivider.Position = UDim2.new(0.5, 0, 0, 0)
            topDivider.Name = "Divider_Top"
        local sideDivider = Instance.new("Frame", musicUI.Pages) sideDivider.ZIndex = 2 sideDivider.BorderSizePixel = 0 sideDivider.BackgroundColor3 = Color3.fromRGB(178,
            183, 190) sideDivider.AnchorPoint = Vector2.new(0, 0.5) sideDivider.Size = UDim2.new(0, 2, 0.975, 0) sideDivider.Position = UDim2.new(0, 98, 0.5, 0)
            sideDivider.Name = "Divider" musicUI.Contents = Instance.new("Frame", musicUI.MainFrame) musicUI.Contents.BorderSizePixel = 0 musicUI.Contents.BackgroundColor3 = Color3.fromRGB(255,
            255, 255) musicUI.Contents.AnchorPoint = Vector2.new(0, 1) musicUI.Contents.Size = UDim2.new(1, 0, 0.67, 0) musicUI.Contents.Position = UDim2.new(0, 0,
            1, - 62) musicUI.Contents.Name = "Contents" musicUI.Contents.Visible = false musicUI.SongList = Instance.new("ScrollingFrame", musicUI.Contents) musicUI.SongList.BorderSizePixel = 0 musicUI.SongList.CanvasPosition = Vector2.new(1,
            0) musicUI.SongList.Name = "SongList" musicUI.SongList.BackgroundColor3 = Color3.fromRGB(241, 242, 243) musicUI.SongList.AnchorPoint = Vector2.new(0, 1)
            musicUI.SongList.AutomaticCanvasSize = Enum.AutomaticSize.Y musicUI.SongList.Size = UDim2.new(0.25, 0, 1, 0) musicUI.SongList.ScrollBarImageColor3 = Color3.fromRGB(94,
            101, 112) musicUI.SongList.Position = UDim2.new(0, 0, 1, 0) musicUI.SongList.ScrollBarThickness = 1
        local songListLayout = Instance.new("UIListLayout", musicUI.SongList) songListLayout.Padding = UDim.new(0.005, 0)
        local exampleSong = Instance.new("TextButton", musicUI.SongList) exampleSong.BorderSizePixel = 0 exampleSong.TextSize = 12 exampleSong.BackgroundColor3 = Color3.fromRGB(255,
            255, 255) exampleSong.Size = UDim2.new(1, 0, 0, 30) exampleSong.Text = "" exampleSong.Name = "ExampleSong" exampleSong.Visible = false
        local songNameLabel = Instance.new("TextLabel", exampleSong) songNameLabel.BorderSizePixel = 0 songNameLabel.TextXAlignment = Enum.TextXAlignment.Left songNameLabel.BackgroundColor3 = Color3.fromRGB(255,
            255, 255) songNameLabel.Size = UDim2.new(0, 3, 1, 0) songNameLabel.Text = "SongName" songNameLabel.Name = "SongName" songNameLabel.Position = UDim2.new(0,
            5, 0, 0)
        local songTimeLabel = Instance.new("TextLabel", exampleSong) songTimeLabel.BorderSizePixel = 0 songTimeLabel.TextXAlignment = Enum.TextXAlignment.Right songTimeLabel.BackgroundColor3 = Color3.fromRGB(255,
            255, 255) songTimeLabel.AnchorPoint = Vector2.new(1, 0) songTimeLabel.Size = UDim2.new(0, 3, 1, 0) songTimeLabel.Text = "00:00" songTimeLabel.Name = "SongTime" songTimeLabel.Position = UDim2.new(1,
            - 3, 0, 0) musicUI.Lyrics = Instance.new("ScrollingFrame", musicUI.Contents) musicUI.Lyrics.BorderSizePixel = 0 musicUI.Lyrics.CanvasPosition = Vector2.new(1.63928,
            0) musicUI.Lyrics.Name = "Lyrics" musicUI.Lyrics.BackgroundColor3 = Color3.fromRGB(241, 242, 243) musicUI.Lyrics.AnchorPoint = Vector2.new(1, 0) musicUI.Lyrics.AutomaticCanvasSize = Enum.AutomaticSize.Y musicUI.Lyrics.Size = UDim2.new(0.75,
            0, 1, 0) musicUI.Lyrics.ScrollBarImageColor3 = Color3.fromRGB(95, 102, 113) musicUI.Lyrics.Position = UDim2.new(1, 0, 0, 0) musicUI.Lyrics.ScrollBarThickness = 3
        local lyricsLayout = Instance.new("UIListLayout", musicUI.Lyrics) lyricsLayout.Padding = UDim.new(0.005, 0) lyricsLayout.SortOrder = Enum.SortOrder.LayoutOrder
        local exampleLyric = Instance.new("TextButton", musicUI.Lyrics) exampleLyric.TextWrapped = true exampleLyric.BorderSizePixel = 0 exampleLyric.TextScaled = true exampleLyric.TextColor3 = Color3.fromRGB(141,
            148, 159) exampleLyric.BackgroundTransparency = 1 exampleLyric.Size = UDim2.new(1, 0, 0, 20) exampleLyric.Name = "ExampleLyric" exampleLyric.Visible = false exampleLyric.Active = false
        local lyricsPadding = Instance.new("UIPadding", musicUI.Lyrics) lyricsPadding.PaddingTop = UDim.new(0, 2)
        local contentsTopDivider = Instance.new("Frame", musicUI.Contents) contentsTopDivider.ZIndex = 2 contentsTopDivider.BorderSizePixel = 0 contentsTopDivider.BackgroundColor3 = Color3.fromRGB(199,
            203, 209) contentsTopDivider.AnchorPoint = Vector2.new(0.5, 0) contentsTopDivider.Size = UDim2.new(0.975, 0, 0, 1) contentsTopDivider.Position = UDim2.new(0.5,
            0, 0, 0) contentsTopDivider.Name = "Divider_Top"
        local contentsSideDivider = Instance.new("Frame", musicUI.Contents) contentsSideDivider.ZIndex = 2 contentsSideDivider.BorderSizePixel = 0 contentsSideDivider.BackgroundColor3 = Color3.fromRGB(178,
            183, 190) contentsSideDivider.AnchorPoint = Vector2.new(0, 0.5) contentsSideDivider.Size = UDim2.new(0, 2, 0.975, 0) contentsSideDivider.Position = UDim2.new(0.25,
            0, 0.5, 0) contentsSideDivider.Name = "Divider"
        if isMobile then
            local mobileToggle = Instance.new("TextButton", screenGui) mobileToggle.Name = "ToggleMusicMobile" mobileToggle.TextScaled = true mobileToggle.TextColor3 = Color3.fromRGB(255,
                255, 255) mobileToggle.AnchorPoint = Vector2.new(0, 1) mobileToggle.BackgroundTransparency = 1 mobileToggle.Size = UDim2.new(0.08079, 0, 0.09357, 0)
                mobileToggle.Text = "音乐" mobileToggle.Position = UDim2.new(0, 0, 1, 0) mobileToggle.Visible = false mobileToggle.Draggable = true Instance.new("UIStroke",
                mobileToggle) mobileToggle.MouseButton1Click:Connect(function() musicUI.MainFrame.Visible = not musicUI.MainFrame.Visible mobileToggle.TextColor3 = musicUI.MainFrame.Visible and Color3.fromRGB(23,
                232, 155) or Color3.fromRGB(255, 255, 255)
            end)
        end
        musicUI.CloseButton.MouseButton1Click:Connect(function() musicUI.MainFrame:Destroy()
        end)
    end
    local function createAudioVisualizer()
        local visualizer = Instance.new("Frame", screenGui) visualizer.Name = "_V" visualizer.Visible = false visualizer.Position = UDim2.new(0.5, 0, 0.5, 0)
        local function createCircle()
            local circle = Instance.new("Frame", visualizer) circle.BackgroundColor3 = Color3.fromRGB(0, 217, 255) circle.Size = UDim2.new(0, 15, 0, 15) circle.Position = UDim2.new(0.5,
                0, 0.5, 0) circle.AnchorPoint = Vector2.new(0.5, 0.5) circle.BorderSizePixel = 0 circle.BackgroundTransparency = 0.5
            local corner = Instance.new("UICorner", circle) corner.CornerRadius = UDim.new(0, 10)
            local stroke = Instance.new("UIStroke", circle) stroke.Thickness = 1.5 stroke.Color = Color3.fromRGB(255, 255, 255)
            return circle
        end
        visualizer.Circle = createCircle() visualizer.Visible = false
    end
    local scriptsTab = menu:Tab("脚本库", "6035145364")
    local function loadGameScripts()
        local gameList = {}
        local gameOptions = {}
        local scriptsSection = scriptsTab:Section("游戏脚本", false)
        local gameDropdown = scriptsSection:Dropdown("选择游戏", "SelectGame", gameOptions, function(value) selectedGameScript = value .. ".lua"
        end) scriptsSection:Button("加载脚本", function()
            if not selectedGameScript then
                notification("NF：提示", "请先选择游戏", 5)
                return
            end
            loadstring(nfnGet("https://raw.githubusercontent.com/Xingtaiduan/Script/refs/heads/main/Games/" .. selectedGameScript))()
        end) scriptsSection:Button("复制脚本链接", function()
            if not selectedGameScript then
                notification("NF：提示", "请先选择游戏", 5)
                return
            end
            setclipboard("loadstring(game:HttpGet(\"https://raw.githubusercontent.com/Xingtaiduan/Script/refs/heads/main/Games/" .. selectedGameScript .. "\"))()")
        end) scriptsSection:Button("加载脚本加载器", function() loadstring(nfnGet("https://raw.githubusercontent.com/Xingtaiduan/Script/refs/heads/main/GameLoad.lua"))
            ()
        end) scriptsSection:Button("复制脚本加载器链接", function() setclipboard("loadstring(game:HttpGet(\"https://raw.githubusercontent.com/Xingtaiduan/Script/refs/heads/main/GameLoad.lua\"))()")
        end)
        local adminSection = scriptsTab:Section("管理脚本", false) adminSection:Button("Infinite Yield", function() loadstring(game:HttpGet("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source")
            )()
        end) adminSection:Button("Nameless Admin", function() loadstring(game:HttpGet("https://raw.githubusercontent.com/FilteringEnabled/NamelessAdmin/main/Source")
            )()
        end) adminSection:Button("CMD-X", function() loadstring(game:HttpGet("https://glot.io/snippets/gzrux646yj/raw/main.ts"))()
        end) adminSection:Button("CMD-X (备用)", function() loadstring(game:HttpGet("https://raw.githubusercontent.com/CMD-X/CMD-X/master/Source", true))()
        end) adminSection:Button("Vape V4", function() loadstring(game:GetObjects("rbxassetid://8127297852")[1].Source)()
        end) adminSection:Button("Cool GUI", function() loadstring(game:HttpGet("https://raw.githubusercontent.com/theawesomari0/c00lgui/main/c00lgui", true))()
        end) adminSection:Button("Crescent", function() loadstring(game:HttpGet("https://pastebin.com/raw/JipYNCht", true))()
        end) adminSection:Button("控制器", function() loadstring(nfnGet("https://raw.githubusercontent.com/Xingtaiduan/Script/refs/heads/main/Content/Controller.lua")
            )()
        end) adminSection:Textbox("换肤", "Textbox", "", function(value) LocalPlayer:ClearCharacterAppearance()
            local description = Players:GetHumanoidDescriptionFromUserId(Players:GetUserIdFromNameAsync(value)) LocalPlayer.Character.Humanoid:ApplyDescriptionClientServer(description)
        end)
    end
    local function createBackdoorDetector()
        local detectedRemotes = {}
        local backdoorRemotes = {}
        local detectorSection = scriptsTab:Section("后门检测", false) detectorSection:Button("扫描后门", function()
            for _, obj in ipairs(game:GetDescendants()) do
                if obj:IsA("RemoteEvent") or obj:IsA("RemoteFunction") then
                    local testName = 'Instance.new("Model", workspace).Name = "_Detector' .. # detectedRemotes + 1 .. '"' detectedRemotes[# detectedRemotes + 1] = obj
                    if obj:IsA("RemoteEvent") then
                        obj:FireServer(testName)
                    elseif obj:IsA("RemoteFunction") then
                        spawn(function() obj:InvokeServer(testName)
                        end)
                    end
                end
            end
            task.wait(1)
            for i, remote in pairs(detectedRemotes) do
                if workspace:FindFirstChild("_Detector" .. i) then
                    notification("NF：提示", "已找到后门！", 5) backdoorRemotes[# backdoorRemotes + 1] = remote
                end
            end
        end)
    end
    local function createDeveloperProductsUI()
        local devSection = scriptsTab:Section("开发者产品", false) devSection:Button("绕过通行证验证", function()
            local oldMethod = hookmetamethod(game, "__namecall", function(self, ...)
                local name = tostring(self)
                if name == "MarketplaceService" and name:lower() == "userownsgamepassasync" then
                    return true
                end
                return oldMethod(self, ...)
            end) hookfunction(MarketplaceService.UserOwnsGamePassAsync, function(...)
                return true
            end)
        end) task.spawn(function()
            local products = MarketplaceService:GetDeveloperProductsAsync()
            for _, product in products:GetCurrentPage() do
                devSection:Button("名称: " .. product.displayName .. " 价格: " .. product.PriceInRobux .. " Id: " .. product.ProductId, function()
                    MarketplaceService:SignalPromptProductPurchaseFinished(LocalPlayer.UserId, product.ProductId, true)
                end)
            end
        end)
    end
    local function createReachSettings()
        local reachConfig = {Targets = {Players = true, NPCs = false}, TeamCheck = false, Range = 10, Reach = false}
        local reachSection = scriptsTab:Section("范围攻击", false)
        local overlapParams = OverlapParams.new() overlapParams.FilterType = Enum.RaycastFilterType.Blacklist reachSection:Toggle("范围攻击开关", function(value)
            reachConfig.Reach = value
            while reachConfig.Reach do
                task.wait()
                local tool = LocalPlayer.Character:FindFirstChildWhichIsA("Tool")
                local touchTransmitter = tool and tool:FindFirstChildWhichIsA("TouchTransmitter", true)
                if touchTransmitter then
                    local targets = getTargets(reachConfig.Targets.Players, reachConfig.Targets.NPCs, reachConfig.TeamCheck) overlapParams.FilterDescendantsInstances = targets
                    local parts = workspace:GetPartBoundsInBox(touchTransmitter.Parent.CFrame, touchTransmitter.Parent.Size + Vector3.new(reachConfig.Range,
                        reachConfig.Range, reachConfig.Range), overlapParams)
                    for _, part in pairs(parts) do
                        tool:Activate() firetouchinterest(touchTransmitter.Parent, part, 1) firetouchinterest(touchTransmitter.Parent, part, 0)
                    end
                end
            end
        end, false) reachSection:Slider("范围", 10, 0, 30, true, function(value) reachConfig.Range = value
        end) reachSection:Toggle("攻击玩家", true, function(value) reachConfig.Targets.Players = value
        end) reachSection:Toggle("攻击NPC", false, function(value) reachConfig.Targets.NPCs = value
        end) reachSection:Toggle("队伍检查", false, function(value) reachConfig.TeamCheck = value
        end)
    end
    local playerESP = {} pcall(function()
        local r = loadstring(nfnGet("https://raw.githubusercontent.com/Xingtaiduan/Script/main/ESP.lua", true))()
        if type(r) == "table" then
            playerESP = r
        end
    end) setmetatable(playerESP, {__index = function()
        return false
    end})
    local playerESPTab = menu:Tab("玩家ESP", "6035145364")
    local playerESPSection = playerESPTab:Section("玩家ESP设置", false) playerESPSection:Toggle("ESP开关", function(value) playerESP.Enabled = value
    end, false) playerESPSection:Toggle("显示名称", function(value) playerESP.ShowName = value
    end, true) playerESPSection:Toggle("显示方框", function(value) playerESP.ShowBox = value
    end, false) playerESPSection:Toggle("显示血量", function(value) playerESP.ShowHealth = value
    end, false) playerESPSection:Toggle("显示距离", function(value) playerESP.ShowDistance = value
    end, false) playerESPSection:Toggle("显示射线", function(value) playerESP.ShowTracer = value
    end, false) playerESPSection:Toggle("队伍颜色", function(value) playerESP.TeamCheck = value
    end, false) playerESPSection:Toggle("穿墙显示", function(value) playerESP.WallCheck = value
    end, false) playerESPSection:Toggle("队伍ESP", function(value) playerESP.TeamColor = value
    end, false) playerESPSection:Dropdown("射线位置", {"上", "中", "下"}, 1, function(value)
        if value == "上" then
            playerESP.TracerPosition = "Top"
        elseif value == "中" then
            playerESP.TracerPosition = "Middle"
        elseif value == "下" then
            playerESP.TracerPosition = "Bottom"
        end
    end) playerESPSection:Slider("射线粗细", 1, 0, 10, false, function(value) playerESP.TracerThickness = value
    end)
    local npcESPSection = playerESPTab:Section("NPC ESP", false) npcESPSection:Toggle("NPC ESP", false, function(value)
        if value then
            for model, _ in pairs(npcModels) do
                ESPLibrary.Add(model, model.Name, Color3.new(1, 1, 1), 15, "NPC")
            end
            setmetatable(npcModels, {__newindex = function(t, k, v)
                if v then
                    ESPLibrary.Add(k, k.Name, Color3.new(1, 1, 1), 15, "NPC")
                end
                rawset(t, k, v)
            end})
        else
            ESPLibrary.Clear("NPC") getmetatable(npcModels).__newindex = nil
        end
    end)
    local miscESPSection = playerESPTab:Section("其他ESP", false) miscESPSection:Button("加载通用ESP", function() loadstring(nfnGet("https://raw.githubusercontent.com/Xingtaiduan/Script/main/Content/ESP-Universal")
        )()
    end) miscESPSection:Button("加载血量ESP", function() loadstring(nfnGet("https://raw.githubusercontent.com/Xingtaiduan/Script/refs/heads/main/Content/NameHealthESP.lua")
        )()
    end)
    local aimbotTab = menu:Tab("自瞄", "6035145364")
    local aimbotMainSection = aimbotTab:Section("自瞄设置", false)
    local aimbotToggleBtn = aimbotMainSection:Toggle("自瞄开关", false, function(value) aimbotConfig.Enabled = value
        if not value then
            if fovCircle then
                fovCircle.Visible = false
            end
        else
            if aimbotConfig.ShowFOV then
                fovCircle.Visible = true
            end
        end
    end)
    local smoothnessSlider = aimbotMainSection:Slider("平滑度", 0.6, 0, 1, true, function(value) aimbotConfig.Smoothness = value
    end)
    local fovSlider = aimbotMainSection:Slider("FOV范围", 400, 1, 2000, false, function(value) aimbotConfig.MaxDistance = value
        if fovCircle then
            fovCircle.Radius = value
        end
    end)
    local aimPartDropdown = aimbotMainSection:Dropdown("瞄准部位", {"Head", "HumanoidRootPart"}, function(value) aimbotConfig.AimPart = value
    end, true, "Head") aimbotMainSection:Toggle("忽略队友", function(value) aimbotConfig.TeamCheck = value
    end, true) aimbotMainSection:Toggle("只打敌人", function(value) aimbotConfig.OnlyEnemies = value
    end, false) aimbotMainSection:Toggle("穿墙自瞄", function(value) aimbotConfig.WallCheck = value
    end, false) aimbotMainSection:Toggle("显示FOV圆圈", function(value) aimbotConfig.ShowFOV = value
        if value then
            fovCircle.Visible = true
        else
            if fovCircle then
                fovCircle.Visible = false
            end
        end
    end, false) aimbotMainSection:Toggle("平滑转向", true) aimbotMainSection:Toggle("目标切换", false, function(value) aimbotConfig.SwitchTarget = value
    end)
    local aimbotFacingToggle = aimbotMainSection:Toggle("对敌转向", false, function(value) aimbotConfig.FacingWhenAimbot = value
    end)
    local crosshairToggle = aimbotMainSection:Toggle("准星", false, function(value) crosshairH.Visible = value crosshairV.Visible = value
    end)
    local shootBtnToggle = aimbotMainSection:Toggle("射击按钮", false, function(value) shootButton.Visible = value
    end)
    local aimbotStatusToggle = aimbotMainSection:Toggle("自瞄状态", false, function(value) aimbotToggle.Visible = value
    end)
    local function updateAimbotToggleUI() aimbotToggle.Text = aimbotConfig.Enabled and "ON" or "OFF" aimbotToggle.BackgroundColor3 = aimbotConfig.Enabled and Color3.fromRGB(23,
        232, 155) or Color3.fromRGB(255, 0, 0)
    end
    addConnection(aimbotToggle.MouseButton1Click:Connect(function() aimbotConfig.Enabled = not aimbotConfig.Enabled updateAimbotToggleUI() aimbotToggleBtn:SetState(aimbotConfig.Enabled)
    end)) updateAimbotToggleUI()
    local aimbotDropdown = aimbotMainSection:Dropdown("锁定模式", {"相机", "鼠标", "触摸"}, 1)
    local aimbotFOVPosDropdown = aimbotMainSection:Dropdown("FOV位置", {"准星", "鼠标"}, 1, function(value) aimbotConfig.FovPosition = value
    end) aimbotMainSection:Toggle("玩家自瞄", true, function(value) aimbotConfig.Targets.Players = value
    end) aimbotMainSection:Toggle("NPC自瞄", false, function(value) aimbotConfig.Targets.NPCs = value
    end) aimbotMainSection:Toggle("存活检查", false, function(value) aimbotConfig.AliveCheck = value
    end)
    local maxDistanceSlider = aimbotMainSection:Slider("最大距离", 800, 100, 2000, false, function(value) aimbotConfig.MaxDistance = value
    end)
    local smoothnessSlider2 = aimbotMainSection:Slider("平滑度", 0.6, 0, 1, true, function(value) aimbotConfig.Smoothness = value
    end)
    local predictionSlider = aimbotMainSection:Slider("预判(毫秒)", 150, 0, 500, false, function(value) aimbotConfig.Prediction = value / 1000
    end)
    local bulletTrackTab = menu:Tab("子弹追踪", "6035145364")
    local bulletTrackMainSection = bulletTrackTab:Section("子弹追踪设置", false)
    local btToggle = bulletTrackMainSection:Toggle("子弹追踪开关", false, function(value) bulletTrackConfig.Enabled = value
        if not value then
            if tracerLine then
                tracerLine.Visible = false
            end
        end
    end)
    local btMethodDropdown = bulletTrackMainSection:Dropdown("追踪方法", {"Raycast", "FindPartOnRay", "Ray.new", "Mouse.Hit/Target", "Camera.CFrame"}, 1, function(value)
        bulletTrackConfig.Method = value
    end)
    local btChanceSlider = bulletTrackMainSection:Slider("命中几率", 100, 0, 100, false, function(value) bulletTrackConfig.HitChance = value
    end) bulletTrackMainSection:Toggle("穿墙追踪", function(value) bulletTrackConfig.Wallbang = value
    end, false) bulletTrackMainSection:Toggle("显示目标框", function(value) bulletTrackConfig.ShowTarget = value targetBox.Visible = value targetText.Visible = value
    end, false)
    local btBoxSizeSlider = bulletTrackMainSection:Slider("目标框大小", 15, 12, 30, true, function(value) targetBox.Size = UDim2.new(0, value, 0, value)
    end) bulletTrackMainSection:Toggle("显示追踪线", function(value) flags.TargetLine = value
    end, false)
    local weaponModTab = menu:Tab("枪械修改", "6035145364")
    local weaponModSection = weaponModTab:Section("枪械修改", false)
    local noRecoilEnabled = false
    local function applyNoRecoil()
        local gc = getgc(true)
        for _, obj in pairs(gc) do
            if type(obj) == "table" then
                if rawget(obj, "shove") and rawget(obj, "update") then
                    local origShove = obj.shove
                    local origUpdate = obj.update obj.shove = function(...)
                        if noRecoilEnabled then
                            return
                        end
                        return origShove(...)
                    end
                    obj.update = function(...)
                        if noRecoilEnabled then
                            return Vector3.zero
                        end
                        return origUpdate(...)
                    end
                end
                if rawget(obj, "updateClient") then
                    local origUpdateClient = obj.updateClient obj.updateClient = function(...)
                        if instantAimEnabled and select(- 1, ...) then
                            select(- 1, ...).AimInSpeed = 0 select(- 1, ...).AimOutSpeed = 0
                        end
                        return origUpdateClient(...)
                    end
                end
            end
        end
    end
    weaponModSection:Toggle("无后坐力", function(value) noRecoilEnabled = value applyNoRecoil()
    end, false)
    local instantAimEnabled = false weaponModSection:Toggle("快速开镜", function(value) instantAimEnabled = value applyNoRecoil()
    end, false)
    local bulletBoostEnabled = false
    local bulletBoostTask = nil
    local originalBulletAttrs = {}
    local function applyBulletBoost()
        if not bulletBoostEnabled then
            return
        end
        local bulletTypes = ReplicatedStorage:FindFirstChild("AmmoTypes")
        if bulletTypes then
            for _, bullet in ipairs(bulletTypes:GetChildren()) do
                if not originalBulletAttrs[bullet] then
                    originalBulletAttrs[bullet] = {Drag = bullet:GetAttribute("Drag"), ProjectileDrop = bullet:GetAttribute("ProjectileDrop")}
                end
                bullet:SetAttribute("Drag", 0) bullet:SetAttribute("ProjectileDrop", 0)
            end
        end
    end
    local function resetBulletBoost()
        for bullet, attrs in pairs(originalBulletAttrs) do
            if attrs.Drag then
                bullet:SetAttribute("Drag", attrs.Drag)
            end
            if attrs.ProjectileDrop then
                bullet:SetAttribute("ProjectileDrop", attrs.ProjectileDrop)
            end
        end
    end
    weaponModSection:Toggle("子弹修改(无阻力/无下坠)", function(value) bulletBoostEnabled = value
        if value then
            applyBulletBoost()
            if bulletBoostTask then
                task.cancel(bulletBoostTask)
            end
            bulletBoostTask = task.spawn(function()
                while bulletBoostEnabled do
                    task.wait(0.5) applyBulletBoost()
                end
            end) notification("子弹修改", "无阻力 + 无下坠", "Success", 2)
        else
            if bulletBoostTask then
                task.cancel(bulletBoostTask) bulletBoostTask = nil
            end
            resetBulletBoost() notification("子弹修改", "已关闭", "Warning", 2)
        end
    end, false)
    local fireRateEnabled = false
    local fireRateValue = 0.5
    local originalFireRates = {}
    local fireRateMap = {}
    local fireRateTask = nil
    local function scanFireRate() fireRateMap = {} originalFireRates = {}
        local gc = getgc(true)
        local count = 0
        for _, obj in pairs(gc) do
            if type(obj) == "table" then
                for k, v in pairs(obj) do
                    if k == "FireRate" and type(v) == "number" and v > 0 then
                        fireRateMap[obj] = {key = k} originalFireRates[obj] = v count = count + 1
                    end
                end
            end
        end
        if count > 0 then
            print("[射速] 扫描到 " .. count .. " 个 FireRate")
        end
        return count
    end
    local function applyFireRate()
        if not fireRateEnabled then
            return
        end
        for obj, data in pairs(fireRateMap) do
            if obj then
                obj[data.key] = fireRateValue
            end
        end
    end
    local function resetFireRate()
        for obj, original in pairs(originalFireRates) do
            if obj then
                obj.FireRate = original
            end
        end
    end
    weaponModSection:Toggle("自定义射速", function(value) fireRateEnabled = value
        if value then
            scanFireRate() applyFireRate()
            if fireRateTask then
                task.cancel(fireRateTask)
            end
            fireRateTask = task.spawn(function()
                while fireRateEnabled do
                    task.wait(0.5) applyFireRate()
                end
            end) notification("射速", "当前射速: " .. fireRateValue .. " 秒/发", "Success", 2)
        else
            if fireRateTask then
                task.cancel(fireRateTask) fireRateTask = nil
            end
            resetFireRate() notification("射速", "已恢复原射速", "Warning", 2)
        end
    end, false) weaponModSection:Slider("射速(秒/发)", 0.5, 0.001, 0.5, true, function(value) fireRateValue = value
        if fireRateEnabled then
            applyFireRate() notification("射速", "射速已改为: " .. value .. " 秒/发", "Info", 1)
        end
    end)
    local fullAutoEnabled = false
    local originalFireModes = {}
    local function applyFullAuto()
        local gc = getgc(true)
        for _, obj in pairs(gc) do
            if type(obj) == "table" then
                for k, v in pairs(obj) do
                    if k == "FireModeIndex" then
                        if fullAutoEnabled then
                            obj[k] = 2
                        else
                            obj[k] = 1
                        end
                    end
                end
            end
        end
    end
    weaponModSection:Toggle("半自动改全自动", function(value) fullAutoEnabled = value applyFullAuto()
    end, false)
    local autoShootTab = menu:Tab("自动射击", "6035145364")
    local autoShootSection = autoShootTab:Section("自动射击 需要开启子追", false) autoShootSection:Toggle("自动射击", function(value) autoShootEnabled = value
        if value then
            if not bulletTrackConfig.Enabled then
                print("[警告] 子弹追踪未开启！自动射击需要子弹追踪的支持")
            end
            print("[自动射击] 已开启 | 当追踪线为绿色时自动开枪")
        else
            print("[自动射击] 已关闭")
        end
    end, false) autoShootSection:Slider("射击延迟(ms)", 50, 0, 500, true, function(value) autoShootDelay = value
    end) autoShootSection:Slider("射击概率", 100, 1, 100, true, function(value) autoShootChance = value
    end) autoShootSection:Toggle("显示击中特效", false, function(value) autoShootShowEffect = value
    end)
    local animationTab = menu:Tab("动画区", "6035145364")
    local animationPackSection = animationTab:Section("动画包", false) animationPackSection:Label("动画为FE，别人能看见，对没有动画的服务器无效")
    local animationPackages = {}
    local animationSearchDropdown = nil animationPackSection:Textbox("搜索动画包", "Textbox", "", function(value) animationPackages = {}
        local params = CatalogSearchParams.new() params.SearchKeyword = value params.BundleTypes = {Enum.BundleType.Animations}
        local results = game:GetService("AvatarEditorService"):SearchCatalog(params)
        for _, item in results:GetCurrentPage() do
            animationPackages[item.Id] = item.Name
        end
        animationSearchDropdown:SetOptions(animationPackages) notification("NF：提示", "搜索成功", 5)
    end) animationSearchDropdown = animationPackSection:Dropdown("搜索结果", "Dropdown", {}, function(value) selectedAnimationPackage = value
    end) animationPackSection:Button("加载动画", function()
        for id, name in pairs(animationPackages) do
            if name == selectedAnimationPackage then
                local function loadOutfit(outfitId)
                    local items = game:GetService("AssetService"):GetBundleDetailsAsync(outfitId).Items
                    for _, item in pairs(items) do
                        if item.Type == "UserOutfit" then
                            local description = Players:GetHumanoidDescriptionFromOutfitId(item.Id)
                            local currentDesc = LocalPlayer.Character.Humanoid:GetAppliedDescription()
                            local animations = {"ClimbAnimation", "FallAnimation", "IdleAnimation", "JumpAnimation", "RunAnimation", "SwimAnimation",
                                "WalkAnimation"}
                            for _, anim in pairs(animations) do
                                currentDesc[anim] = nil
                            end
                            LocalPlayer.Character.Humanoid:ApplyDescriptionClientServer(currentDesc)
                            return
                        end
                    end
                end
            end
        end
    end)
    local function applyAnimation(animId) LocalPlayer.Character.Animate.Disabled = true
        for _, track in pairs(LocalPlayer.Character.Humanoid:GetPlayingAnimationTracks()) do
            track:Stop()
        end
        LocalPlayer.Character.Animate.idle.Animation1.AnimationId = animId LocalPlayer.Character.Animate.idle.Animation2.AnimationId = animId LocalPlayer.Character.Animate.walk.WalkAnim.AnimationId = animId LocalPlayer.Character.Animate.run.RunAnim.AnimationId = animId LocalPlayer.Character.Animate.jump.JumpAnim.AnimationId = animId LocalPlayer.Character.Animate.climb.ClimbAnim.AnimationId = animId LocalPlayer.Character.Animate.fall.FallAnim.AnimationId = animId LocalPlayer.Character.Humanoid:ChangeState(3)
            LocalPlayer.Character.Animate.Disabled = false
    end
    local animationPresets = {Vampire = "1083445855", Hero = "616111295", Zombie = "616158929", Mage = "707742142", Ghost = "616006778", Elder = "845397899",
        Astronaut = "891621366", Ninja = "656117400", Werewolf = "1083195517", Cartoon = "742637544", Pirate = "750781874", Sneaky = "1132473842", Toy = "782841498",
        Knight = "657595757", Confident = "1069977950", Popstar = "1212900985", Princess = "941003647", Cowboy = "1014390418", Patrol = "1149612882", FEZombie = "3489171152"}
    for name, id in pairs(animationPresets) do
        animationPackSection:Button(name, function() applyAnimation("http://www.roblox.com/asset/?id=" .. id)
        end)
    end
    local emoteSection = animationTab:Section("动画Emotes", false)
    local animIdInput = "" emoteSection:Textbox("输入动画ID", "Textbox", "", function(value)
        local id = string.match(value, "id=(%d+)")
        if id then
            animIdInput = id
        elseif not value:find("rbxassetid://") then
            animIdInput = "rbxassetid://" .. value
        end
    end) emoteSection:Button("播放动画", function()
        local anim = Instance.new("Animation") anim.AnimationId = animIdInput
        local track = LocalPlayer.Character.Humanoid:LoadAnimation(anim) track.Looped = flags.AnimationLooped track:Play() track:AdjustSpeed(flags.AnimationSpeed)
    end) emoteSection:Button("停止播放所有动画", function()
        for _, track in pairs(LocalPlayer.Character.Humanoid:GetPlayingAnimationTracks()) do
            track:Stop()
        end
    end) emoteSection:Toggle("是否循环", "AnimationLooped", false) emoteSection:Slider("动画播放速度", "AnimationSpeed", 1, 0, 10, false, function(value)
        for _, track in pairs(LocalPlayer.Character.Humanoid:GetPlayingAnimationTracks()) do
            track:AdjustSpeed(value)
        end
    end) emoteSection:Toggle("循环动画播放速度", "EnableAnimSpeed", false, function(value)
        while flags.EnableAnimSpeed do
            task.wait()
            for _, track in pairs(LocalPlayer.Character.Humanoid:GetPlayingAnimationTracks()) do
                track:AdjustSpeed(flags.AnimationSpeed)
            end
        end
    end) emoteSection:Button("EmotesGui", function() loadstring(nfnGet("https://raw.githubusercontent.com/Xingtaiduan/Script/refs/heads/main/Content/EmotesGui.lua")
        )()(screenGui)
    end) emoteSection:Button("JerkOff工具", function()
        local anim = Instance.new("Animation") anim.AnimationId = LocalPlayer.Character.Humanoid.RigType == Enum.HumanoidRigType.R15 and "rbxassetid://698251653" or "rbxassetid://72042024"
        local tool = Instance.new("Tool") tool.Name = "Jerk" tool.RequiresHandle = false tool.Parent = LocalPlayer:WaitForChild("Backpack")
        local equipped = false
        local currentTrack = nil
        local function stopAnim()
            if currentTrack then
                currentTrack:Stop() currentTrack:Destroy()
            end
        end
        tool.Equipped:Connect(function() equipped = true currentTrack = LocalPlayer.Character.Humanoid:LoadAnimation(anim) currentTrack.Priority = Enum.AnimationPriority.Action currentTrack:Play()
            currentTrack:AdjustSpeed(0.7) task.spawn(function()
                while equipped do
                    if currentTrack and currentTrack.TimePosition >= 0.7 then
                        currentTrack.TimePosition = 0.6
                    end
                    task.wait(0.05)
                end
            end)
        end) tool.Unequipped:Connect(function() equipped = false stopAnim()
        end) LocalPlayer.Character.Humanoid.Died:Connect(function() equipped = false stopAnim()
        end)
    end)
    local gameAnimations = {}
    local gameAnimDropdown = nil task.spawn(function()
        for _, obj in ipairs(game:GetDescendants()) do
            if obj:IsA("Animation") then
                gameAnimations[obj.Name] = obj
            end
        end
    end)
    local gameAnimSection = animationTab:Section("游戏中的动画", false) gameAnimDropdown = gameAnimSection:Dropdown("选择动画", "SelectAnimation", gameAnimations)
        gameAnimSection:Button("播放动画", function()
        local anim = LocalPlayer.Character.Humanoid:LoadAnimation(gameAnimations[flags.SelectAnimation]) anim.Looped = flags.AnimationLooped anim:Play() anim:AdjustSpeed(flags.AnimationSpeed)
    end) gameAnimSection:Button("复制动画ID", function() setclipboard(gameAnimations[flags.SelectAnimation].AnimationId)
    end) gameAnimSection:Button("刷新列表", function()
        local newAnims = {}
        for _, obj in ipairs(game:GetDescendants()) do
            if obj:IsA("Animation") then
                newAnims[obj.Name] = obj
            end
        end
        gameAnimDropdown:SetOptions(newAnims)
    end)
    local playingAnimSection = animationTab:Section("正在播放的动画", false)
    local playerDropdownAnim = playingAnimSection:Dropdown("选择玩家", "Dropdown", getPlayerList(), function(value) selectedAnimPlayer = value
    end) addConnection(Players.PlayerAdded:Connect(function(player)
        if playerDropdownAnim then
            playerDropdownAnim:AddOption(player.Name)
        end
    end)) addConnection(Players.PlayerRemoving:Connect(function(player)
        if playerDropdownAnim then
            playerDropdownAnim:RemoveOption(player.Name)
        end
    end))
    local animListDropdown = playingAnimSection:Dropdown("正在播放动画列表", "Dropdown", {}, function(value) selectedPlayingAnim = value
    end) playingAnimSection:Button("播放动画", function()
        local anim = Instance.new("Animation") anim.AnimationId = selectedPlayingAnim
        local track = LocalPlayer.Character.Humanoid:LoadAnimation(anim) track.Looped = flags.AnimationLooped track:Play() track:AdjustSpeed(flags.AnimationSpeed)
    end) playingAnimSection:Button("复制动画ID", function() setclipboard(selectedPlayingAnim)
    end) playingAnimSection:Button("刷新列表", function() animListDropdown:SetOptions({})
        if selectedAnimPlayer then
            local player = Players[selectedAnimPlayer]
            if player and player.Character then
                local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
                if humanoid then
                    for _, track in pairs(humanoid:GetPlayingAnimationTracks()) do
                        animListDropdown:AddOption(track.Animation.AnimationId)
                    end
                end
            end
        end
    end)
    local settingsTab = menu:Tab("设置", "6035145364")
    local settingsSection = settingsTab:Section("界面设置", false) settingsSection:Textbox("透明度", "Textbox", "0.8", function(value)
        local alpha = tonumber(value) or 0.8 UI.Gui.Main.BackgroundTransparency = alpha UI.Gui.Main.SB.BackgroundTransparency = alpha UI.Gui.Main.SB.Side.BackgroundTransparency = alpha
    end) settingsSection:Keybind("菜单键", "Keybind", Enum.KeyCode.RightControl, function(value) UI.ToggleKeybind = Enum.KeyCode[value]
    end) settingsSection:Button("重设菜单位置", function() UI.Gui.Open.Position = UDim2.new(0.00829315186, 0, 0.31107837, 0)
    end)
    local toolsSection = settingsTab:Section("工具", false) toolsSection:Button("Dex Explorer", function() loadstring(nfnGet("https://raw.githubusercontent.com/Xingtaiduan/Script/refs/heads/main/Tools/DexMobile.lua")
        )()
    end) toolsSection:Button("Simple Spy", function() loadstring(nfnGet("https://raw.githubusercontent.com/Xingtaiduan/Script/refs/heads/main/Tools/SimpleSpy.lua")
        )()
    end) toolsSection:Button("Hydroxide", function()
        local repo = "Hosvile"
        local branch = "revision"
        local function loadScript(name)
            local url = string.format("https://raw.githubusercontent.com/%s/MC-Hydroxide/%s/%s.lua", repo, branch, name)
            return loadstring(game:HttpGetAsync(url), name .. ".lua")()
        end
        loadScript("init") loadScript("ui/main")
    end) toolsSection:Button("UNC检测", function() loadstring(nfnGet("https://raw.githubusercontent.com/Xingtaiduan/Script/main/Tools/UNCTest.lua"))()
    end) toolsSection:Button("反踢", function()
        local oldKick = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
            local method = getnamecallmethod()
            if self == LocalPlayer and method:lower() == "kick" then
                StarterGui:SetCore("SendNotification", {Title = "提示", Text = "成功拦截踢出"}) warn(debug.traceback())
                return coroutine.yield()
            end
            return oldKick(self, ...)
        end)) hookfunction(LocalPlayer.Kick, function(...) StarterGui:SetCore("SendNotification", {Title = "提示", Text = "成功拦截踢出"}) warn(debug.traceback())
            return coroutine.yield()
        end) game.GuiService.ErrorMessageChanged:Connect(function(msg) game.GuiService:ClearError() print("Kick Has Occured: " .. msg)
        end)
    end)
    local miscSection = settingsTab:Section("杂项", false) miscSection:Toggle("掉线警告", false, function(value)
        while flags.PingWarning do
            task.wait()
            if tick() - pingStartTime > 5 and not pingWarned then
                notification("NF：警告", "您可能已经掉线", 5) pingWarned = true
            end
        end
    end) miscSection:Toggle("XA用户ESP", false, function(value) _G.XAUserESP = value
        if value then
            for _, player in ipairs(Players:GetPlayers()) do
                if player ~= LocalPlayer and player:IsInGroup(35310933) then
                    ESPLibrary.Add(player.Character, "XA用户" .. player.Name, Color3.fromRGB(255, 255, 255), 10, "XAUserESP") player.CharacterAdded:Connect(function()
                        if _G.XAUserESP then
                            ESPLibrary.Add(player.Character, "XA用户" .. player.Name, Color3.fromRGB(255, 255, 255), 10, "XAUserESP")
                        end
                    end)
                end
            end
            local playerAddedConn playerAddedConn = Players.PlayerAdded:Connect(function(player)
                if player ~= LocalPlayer and player:IsInGroup(35310933) then
                    ESPLibrary.Add(player.Character, "XA用户" .. player.Name, Color3.fromRGB(255, 255, 255), 10, "XAUserESP") player.CharacterAdded:Connect(function()
                        if _G.XAUserESP then
                            ESPLibrary.Add(player.Character, "XA用户" .. player.Name, Color3.fromRGB(255, 255, 255), 10, "XAUserESP")
                        end
                    end)
                end
            end)
        else
            ESPLibrary.Clear("XAUserESP")
            if playerAddedConn then
                playerAddedConn:Disconnect()
            end
        end
    end) miscSection:Toggle("显示FPS", false, function(value)
        if value then
            local fpsGui = Instance.new("ScreenGui", CoreGui) fpsGui.Name = "FPSGui" fpsGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
            local fpsLabel = Instance.new("TextLabel", fpsGui) fpsLabel.Name = "Fps" fpsLabel.BackgroundTransparency = 1 fpsLabel.Position = UDim2.new(0.78, 0,
                0, 0) fpsLabel.Size = UDim2.new(0, 130, 0, 30) fpsLabel.Font = Enum.Font.SourceSans fpsLabel.Text = "FPS: 0" fpsLabel.TextSize = 14 fpsLabel.TextColor3 = Color3.new(1,
                1, 1)
            local frameCount = 0 RunService.RenderStepped:Connect(function(dt) frameCount = frameCount + 1
                if frameCount >= 10 then
                    fpsLabel.Text = "FPS: " .. math.floor(1 / dt) frameCount = 0
                end
            end)
        else
            if CoreGui:FindFirstChild("FPSGui") then
                CoreGui.FPSGui:Destroy()
            end
        end
    end) miscSection:Toggle("显示网络拥有者", false, function(value) settings().Physics.AreOwnersShown = value
    end) miscSection:Textbox("延迟补偿", "Textbox", "", function(value) settings().Network.IncomingReplicationLag = math.huge
    end) miscSection:Textbox("发送消息", "Textbox", "", function(value) messageToSend = value
    end) miscSection:Button("发送", function() sendMessage(messageToSend, true, false)
    end) miscSection:Button("记录CFrame", function() savedCFrame = LocalPlayer.Character.HumanoidRootPart.CFrame
    end) miscSection:Button("传送到记录点", function()
        if savedCFrame then
            LocalPlayer.Character:PivotTo(savedCFrame)
        else
            notification("NF：错误", "没有检测到位置", 5)
        end
    end) miscSection:Button("打开控制台", function() StarterGui:SetCore("DevConsoleVisible", true)
    end) miscSection:Button("解锁FPS", function() setfpscap(120)
    end) miscSection:Button("关闭游戏", function() game:Shutdown()
    end)
    local suggestionTab = menu:Tab("反馈建议", "6035145364")
    local suggestionSection = suggestionTab:Section("反馈建议", true)
    local lastSuggestionTime = 0
    local suggestionCooldown = 15 suggestionSection:Textbox("请输入您的建议", "Textbox", "", function(value)
        if value == "" then
            return notification("提示", "请输入内容后再尝试", 5)
        end
        if tick() - lastSuggestionTime < suggestionCooldown then
            return notification("提示", "你只能每15秒发送一次", 5)
        end
        lastSuggestionTime = tick()
        local key = "" pcall(function() key = tostring(nfenv().NF_KEY or "")
        end) pcall(function() request({Url = "https://xiaodaili.top/pycard/api/v1/feedback", Method = "POST", Headers = {["Content-Type"] = "application/json"},
            Body = HttpService:JSONEncode({text = value, name = LocalPlayer.Name, key = key})})
        end) notification("提示", "已提交，谢谢反馈", 4)
    end)
end
function e596ce2e(c143854b2d, dd90f)
    local d7e0110af =(type(getgenv) == "function" and getgenv()) or _G;
    local function ca4dc05()
        if d7e0110af.__NF_XA_RUNNING then
            f415b500("NF 面板已经启动过了");
            return
        end;
        d7e0110af.__NF_XA_RUNNING = true;
        if type(setfenv) == "function" then
            pcall(setfenv, NFXa, d7e0110af)
        end;
        local a0c6fb8afe, e2241b9d = pcall(NFXa);
        if not a0c6fb8afe then
            d7e0110af.__NF_XA_RUNNING = false;
            f415b500("NF 模块报错: " .. tostring(e2241b9d), 8)
        end
    end;
    d7e0110af.__NF_XA_LAUNCH = ca4dc05;
    local bf52125e = c143854b2d:Tab({Title = "NF 模块", Icon = "sparkles", Locked = false});
    bf52125e:Paragraph({Title = "NF", Desc = "NF 定制版，独立面板，按需启动", Image = "sparkles", ImageSize = 30});
    bf52125e:Toggle({Title = "开机自动启动 NF 面板", Default = false, Callback = function(e4d6acb01b) d7e0110af.__NF_XA_AUTO = e4d6acb01b;
        if e4d6acb01b and not d7e0110af.__NF_XA_RUNNING then
            task.defer(ca4dc05)
        end
    end});
    bf52125e:Button({Title = "启动 NF 面板", Icon = "play", Callback = ca4dc05});
    bf52125e:Divider();
    bf52125e:Paragraph({Title = "说明", Desc = "NF 面板会另开一个窗口，自带开关和快捷键", Image = "sparkles", ImageSize = 26})
end;
function InstallSATab(f4bbd1151b, f3c7cadd6)
    local cba679 =(type(getgenv) == "function" and getgenv()) or _G;
    local b8db79b = game:GetService("Players");
    local ff36bf88 = game:GetService("HttpService");
    local e9c6096 = "https://xiaodaili.top/pycard/api/v1";
    local d2146 = "";
    pcall(function() d2146 = tostring(game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name)
    end);
    local function b5fc6bff1(abe2123, f0e4a84e)
        local c2d5f16598 = ff36bf88:JSONEncode(f0e4a84e);
        local f4804a1, e1b0d = pcall(function()
            if type(syn) == "table" and syn.request then
                return syn.request({Url = abe2123, Method = "POST", Headers = {["Content-Type"] = "application/json"}, Body = c2d5f16598}).Body
            end;
            if type(http) == "table" and http.request then
                return http.request({Url = abe2123, Method = "POST", Headers = {["Content-Type"] = "application/json"}, Body = c2d5f16598}).Body
            end;
            if type(request) == "function" then
                return request({Url = abe2123, Method = "POST", Headers = {["Content-Type"] = "application/json"}, Body = c2d5f16598}).Body
            end;
            return nil
        end);
        if f4804a1 then
            return e1b0d
        end;
        return nil
    end;
    local c427dfdd = f4bbd1151b:Tab({Title = "服务器", Icon = "shield", Locked = false});
    c427dfdd:Paragraph({Title = "当前游戏", Desc = tostring(d2146 ~= "" and d2146 or "未知") .. "  |  PlaceId " .. tostring(game.PlaceId), Image = "gamepad-2",
        ImageSize = 30});
    local a38796 = c427dfdd:Paragraph({Title = "服务器", Desc = "读取中...", Image = "users", ImageSize = 28});
    local f936d3 = c427dfdd:Paragraph({Title = "同脚本在线", Desc = "点下面刷新", Image = "radar", ImageSize = 28});
    local d1531b86 = c427dfdd:Paragraph({Title = "最新公告", Desc = "暂无", Image = "megaphone", ImageSize = 28});
    local function adec53a64(c66e593, c9eeb3) pcall(function()
            if type(c66e593.SetDesc) == "function" then
                c66e593:SetDesc(c9eeb3);
                return
            end;
            if type(c66e593.Set) == "function" then
                c66e593:Set({Desc = c9eeb3})
            end
        end)
    end;
    local function a5fd8()
        local de10fab = 0;
        for fb62e, a64b2 in ipairs(b8db79b:GetPlayers()) do
            de10fab = de10fab + 1
        end;
        local e3d175f57 = b8db79b.LocalPlayer;
        local c4d441d6 = e3d175f57 and tostring(e3d175f57.Name) or "?";
        adec53a64(a38796, "玩家 " .. tostring(de10fab) .. " 人 | 我是 " .. c4d441d6);
        local c4eae1442 = b5fc6bff1(e9c6096 .. "/game/hb", {uid = tostring(e3d175f57 and e3d175f57.UserId or 0), name = c4d441d6, place = tostring(game.PlaceId)
            , place_name = d2146, ver = "nf"});
        if type(c4eae1442) ~= "string" then
            adec53a64(f936d3, "上报失败，检查网络");
            return
        end;
        local c24101eda2, fcf41190a8 = pcall(function()
            return ff36bf88:JSONDecode(c4eae1442)
        end);
        if not c24101eda2 or type(fcf41190a8) ~= "table" then
            adec53a64(f936d3, "数据解析失败");
            return
        end;
        local cbf8a = {};
        for c1e067938, c3e9ba02b4 in ipairs(fcf41190a8.peers or {}) do
            table.insert(cbf8a, tostring(c3e9ba02b4.name))
        end;
        adec53a64(f936d3, # cbf8a > 0 and("共 " .. tostring(# cbf8a) .. " 人：" .. table.concat(cbf8a, "、")) or "当前只有你");
        local b9d06f46b0 = "";
        for baa4a6, d646c9 in ipairs(fcf41190a8.ann or {}) do
            b9d06f46b0 = tostring(d646c9.text or "")
        end;
        adec53a64(d1531b86, b9d06f46b0 ~= "" and b9d06f46b0 or "暂无")
    end;
    c427dfdd:Button({Title = "刷新服务器信息", Icon = "refresh-cw", Callback = function() a5fd8();
        f415b500("已刷新")
    end});
    c427dfdd:Toggle({Title = "每 60 秒自动刷新", Default = false, Callback = function(e9c0da2307) cba679.__NF_SA_AUTO = e9c0da2307;
        if not e9c0da2307 then
            cba679.__NF_SA_LOOP_S = false;
            return
        end;
        if cba679.__NF_SA_LOOP_S then
            return
        end;
        cba679.__NF_SA_LOOP_S = true;
        task.spawn(function()
            while cba679.__NF_SA_AUTO and cba679.__NF_SA_LOOP_S do
                pcall(a5fd8);
                task.wait(60)
            end;
            cba679.__NF_SA_LOOP_S = false
        end)
    end});
    c427dfdd:Button({Title = "复制服务器链接", Icon = "link", Callback = function()
        local cda5511d5 = pcall(function() setclipboard("https://www.roblox.com/games/" .. tostring(game.PlaceId))
        end);
        f415b500(cda5511d5 and "链接已复制" or "复制失败")
    end});
    c427dfdd:Divider();
    c427dfdd:Button({Title = "性能优化", Icon = "zap", Callback = function() pcall(function()
            local baac3fa4c = game:GetService("Lighting");
            baac3fa4c.GlobalShadows = false;
            local d3629033a = settings();
            d3629033a.Rendering.QualityLevel = Enum.QualityLevel.Level01;
            d3629033a.Rendering.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Level01
        end);
        f415b500("已切低画质，帧数会好点")
    end});
    c427dfdd:Button({Title = "恢复默认画质", Icon = "rotate-ccw", Callback = function() pcall(function()
            local a2f92ee6 = game:GetService("Lighting");
            a2f92ee6.GlobalShadows = true;
            local da8dc = settings();
            da8dc.Rendering.QualityLevel = Enum.QualityLevel.Level07
        end);
        f415b500("已恢复")
    end});
    c427dfdd:Paragraph({Title = "说明", Desc = "这里显示当前服务器人数、同脚本在线和后台公告，任意游戏都能用；脚本进服会按 PlaceId 自动切对应版本", Image = "info", ImageSize = 26});
    cba679.__NF_SA_AUTO = true;
    cba679.__NF_SA_LOOP_S = true;
    task.spawn(function()
        while cba679.__NF_SA_AUTO and cba679.__NF_SA_LOOP_S do
            pcall(a5fd8);
            task.wait(30)
        end;
        cba679.__NF_SA_LOOP_S = false
    end);
    local dc16d = f4bbd1151b:Tab({Title = "圣奥里特色", Icon = "star", Locked = false});
    dc16d:Paragraph({Title = "说明", Desc = "从旧版圣奥里脚本里挑出来的特色，界面还是 NF 原来的；传送、换队、躲警察都算高风险，主号别开", Image = "triangle-exclamation", ImageSize = 26});
    local b59cebd81f = b8db79b.LocalPlayer;
    local e37478 = game:GetService("ReplicatedStorage");
    local function f9bcf47a15()
        local b6c9ab = b59cebd81f.Character;
        return b6c9ab and b6c9ab:FindFirstChild("HumanoidRootPart")
    end;
    local function a03c4(b4ba727f)
        local fe64a4 = f9bcf47a15();
        if not fe64a4 or not b4ba727f then
            return
        end;
        pcall(function() b59cebd81f:RequestStreamAroundAsync(b4ba727f, 4)
        end);
        fe64a4.CFrame = CFrame.new(b4ba727f);
        fe64a4.AssemblyLinearVelocity = Vector3.zero;
        fe64a4.AssemblyAngularVelocity = Vector3.zero
    end;
    local d002480c = {["警察局"] = Vector3.new(3376.82, - 337.46, - 485.25),["医院"] = Vector3.new(3915.84, - 337.12, - 140.36),["消防局"] = Vector3.new(3582.2, - 314.66,
        609.29),["转运中心"] = Vector3.new(4163.8, - 337.5, 906.93),["配送中心"] = Vector3.new(4398.52, 3.04, 1608.58),["道路服务"] = Vector3.new(4257.18, - 337.44, 1189.34)};
    local edfad9c0 = "警察局";
    dc16d:Divider({Text = "地图导航"});
    dc16d:Dropdown({Title = "选择地点", Values = {"警察局", "医院", "消防局", "转运中心", "配送中心", "道路服务"}, Value = "警察局", Callback = function(aef33) edfad9c0 = aef33
    end});
    dc16d:Button({Title = "传送到选择地点", Icon = "location-arrow", Callback = function()
        local fd3378b9 = d002480c[edfad9c0];
        if fd3378b9 then
            a03c4(fd3378b9);
            f415b500("已传送到" .. edfad9c0, 4)
        end
    end});
    dc16d:Divider({Text = "自动躲警察"});
    local db8e902 = false;
    local f0d3a60ce = 25;
    local f62287a5b = 40;
    local be8f86e73 = false;
    dc16d:Toggle({Title = "自动躲警察", Default = false, Callback = function(fc06f1f) db8e902 = fc06f1f
    end});
    dc16d:Slider({Title = "触发距离", Value = {Min = 5, Max = 120, Default = 25}, Step = 1, Callback = function(fd396a6) f0d3a60ce = fd396a6
    end});
    dc16d:Slider({Title = "弹开距离", Value = {Min = 10, Max = 200, Default = 40}, Step = 1, Callback = function(f9be3326) f62287a5b = f9be3326
    end});
    dc16d:Toggle({Title = "墙体检测", Default = false, Callback = function(ea4b005fca) be8f86e73 = ea4b005fca
    end});
    local function c02a7(c9e50, fcffaeff)
        local c5d27d321 = RaycastParams.new();
        c5d27d321.FilterType = Enum.RaycastFilterType.Exclude;
        c5d27d321.FilterDescendantsInstances = {b59cebd81f.Character};
        local f113eee = workspace:Raycast(c9e50, fcffaeff - c9e50, c5d27d321);
        return f113eee and f113eee.Instance
    end;
    task.spawn(function()
        while true do
            task.wait(0.2);
            if not db8e902 then
                continue
            end;
            local a72de = f9bcf47a15();
            if not a72de then
                continue
            end;
            local d4cd7a, c7fb94 = nil, nil;
            for fa6564, bcd91 in ipairs(b8db79b:GetPlayers()) do
                if bcd91 ~= b59cebd81f and bcd91.Team and(bcd91.Team.Name == "Police" or bcd91.Team.Name == "Police Department") and bcd91.Character then
                    local d7d5fc = bcd91.Character:FindFirstChildOfClass("Humanoid");
                    local e8c8d4 = bcd91.Character:FindFirstChild("HumanoidRootPart");
                    if d7d5fc and d7d5fc.Health > 0 and e8c8d4 then
                        local d681a7c =(e8c8d4.Position - a72de.Position).Magnitude;
                        if d681a7c <= f0d3a60ce and(not be8f86e73 or not c02a7(a72de.Position, e8c8d4.Position)) then
                            if not c7fb94 or d681a7c < c7fb94 then
                                d4cd7a = e8c8d4;
                                c7fb94 = d681a7c
                            end
                        end
                    end
                end
            end;
            if d4cd7a then
                local e98399 = a72de.Position - d4cd7a.Position;
                e98399 = Vector3.new(e98399.X, 0, e98399.Z);
                if e98399.Magnitude < 0.01 then
                    e98399 = Vector3.new(1, 0, 0)
                end;
                e98399 = e98399.Unit;
                local ac49d = a72de.Position + e98399 * f62287a5b;
                local efbd98d64e = RaycastParams.new();
                efbd98d64e.FilterType = Enum.RaycastFilterType.Exclude;
                efbd98d64e.FilterDescendantsInstances = {b59cebd81f.Character};
                local bfce8 = workspace:Raycast(ac49d + Vector3.new(0, 8, 0), Vector3.new(0, - 80, 0), efbd98d64e);
                if bfce8 then
                    ac49d = Vector3.new(ac49d.X, bfce8.Position.Y + 3, ac49d.Z)
                end;
                a72de.CFrame = CFrame.new(ac49d) *(a72de.CFrame - a72de.CFrame.Position);
                a72de.AssemblyLinearVelocity = Vector3.zero;
                a72de.AssemblyAngularVelocity = Vector3.zero
            end
        end
    end);
    dc16d:Divider({Text = "远程换队"});
    local b493d06688 = {["警察"] = {pos = Vector3.new(3376.82, - 337.46, - 485.25), root = "Gameplay", name = "Police Department"},["医生"] = {pos = Vector3.new(3915.84,
        - 337.12, - 140.36), root = "Gameplay", name = "Hospital"},["消防"] = {pos = Vector3.new(3582.2, - 314.66, 609.29), root = "Gameplay", name = "Fire Department"}
        ,["转运"] = {pos = Vector3.new(4163.8, - 337.5, 906.93), root = "Gameplay", name = "Transit Center"},["配送"] = {pos = Vector3.new(4398.52, 3.04, 1608.58), root = "World",
        name = "Delivery Center", nested = "ScriptedPersistent"},["道路服务"] = {pos = Vector3.new(4257.18, - 337.44, 1189.34), root = "Gameplay", name = "Road Service"}
        };
    local d087caf946 = "警察";
    dc16d:Dropdown({Title = "选择队伍", Values = {"警察", "医生", "消防", "转运", "配送", "道路服务"}, Value = "警察", Callback = function(aae9d9) d087caf946 = aae9d9
    end});
    local function db86a95(bd3db)
        local c609ae;
        if bd3db.root == "World" then
            c609ae = workspace:FindFirstChild("World");
            c609ae = c609ae and c609ae:FindFirstChild("Important")
        else
            c609ae = workspace:FindFirstChild("Gameplay")
        end;
        local db4401 = c609ae and c609ae:FindFirstChild(bd3db.name);
        if db4401 and bd3db.nested then
            db4401 = db4401:FindFirstChild(bd3db.nested)
        end;
        return db4401
    end;
    dc16d:Button({Title = "更换指定队伍", Icon = "users", Callback = function()
        local cf971f = b493d06688[d087caf946];
        if not cf971f then
            return
        end;
        local c3872 = f9bcf47a15();
        if not c3872 then
            return
        end;
        local f16aa0 = c3872.CFrame;
        c3872.CFrame = CFrame.new(cf971f.pos);
        task.wait(0.2);
        pcall(function()
            local ce5cb3c9c;
            for b63d342b70 = 1, 20 do
                ce5cb3c9c = db86a95(cf971f);
                if ce5cb3c9c and ce5cb3c9c:FindFirstChild("_TeamChangeWithEntrance") then
                    break
                end;
                task.wait(0.03)
            end;
            if ce5cb3c9c and ce5cb3c9c:FindFirstChild("_TeamChangeWithEntrance") then
                e37478.Remote.PlayerFunc:InvokeServer("selectTeam", ce5cb3c9c._TeamChangeWithEntrance._Interaction.TeamChange)
            end
        end);
        task.wait(0.9);
        local e3f69460a9 = f9bcf47a15();
        if e3f69460a9 then
            e3f69460a9.CFrame = f16aa0
        end;
        f415b500("已尝试换到" .. d087caf946 .. "，没成功就再点一次", 5)
    end});
    dc16d:Button({Title = "退出当前队伍", Icon = "sign-out-alt", Callback = function()
        local c710585 = pcall(function() e37478.Remote.PlayerFunc:InvokeServer("selectTeam", "LeaveTeam")
        end);
        f415b500(c710585 and "已请求退出队伍" or "退出失败，检查 Remote", 4)
    end});
    dc16d:Divider({Text = "车辆"});
    dc16d:Button({Title = "生成林肯 LS 2002", Icon = "car", Callback = function()
        local d17a3321 = e37478:FindFirstChild("Stuff");
        d17a3321 = d17a3321 and d17a3321:FindFirstChild("Vehicles");
        d17a3321 = d17a3321 and d17a3321:FindFirstChild("Civilian");
        d17a3321 = d17a3321 and d17a3321:FindFirstChild("1");
        d17a3321 = d17a3321 and d17a3321:FindFirstChild("Lincoln LS 2002");
        local c7676be = workspace:FindFirstChild("World");
        c7676be = c7676be and c7676be:FindFirstChild("Interactive");
        c7676be = c7676be and c7676be:FindFirstChild("Main Civilian Spawn");
        c7676be = c7676be and c7676be:FindFirstChild("VehicleSpawns");
        local b9b2ae151 = c7676be and c7676be:GetChildren()[1];
        if not d17a3321 or not b9b2ae151 then
            f415b500("没找到车辆模型或出生点，这个服可能改结构了", 5);
            return
        end;
        local a7dd8db70a = workspace:FindFirstChild("Gameplay");
        a7dd8db70a = a7dd8db70a and a7dd8db70a:FindFirstChild("Vehicles");
        local e07c83625c = {};
        if a7dd8db70a then
            for bec7aa, ce64305f in ipairs(a7dd8db70a:GetChildren()) do
                e07c83625c[ce64305f] = true
            end
        end;
        local b8a5db = pcall(function() e37478.Remote.PlayerFunc:InvokeServer("spawnVehicle", d17a3321, b9b2ae151)
        end);
        if not b8a5db then
            f415b500("生成车辆请求失败", 4);
            return
        end;
        task.spawn(function()
            local bbd2fbc911 = os.clock() + 3;
            local b89dc2ed = nil;
            while os.clock() < bbd2fbc911 do
                a7dd8db70a = workspace:FindFirstChild("Gameplay");
                a7dd8db70a = a7dd8db70a and a7dd8db70a:FindFirstChild("Vehicles");
                if a7dd8db70a then
                    for fbd85f, a4f5858f0f in ipairs(a7dd8db70a:GetChildren()) do
                        if a4f5858f0f:IsA("Model") and a4f5858f0f.Name == "Lincoln LS 2002" and not e07c83625c[a4f5858f0f] then
                            b89dc2ed = a4f5858f0f;
                            break
                        end
                    end
                end;
                if b89dc2ed then
                    break
                end;
                task.wait(0.03)
            end;
            if not b89dc2ed then
                f415b500("车生成了但没找到，去出生点看看", 4);
                return
            end;
            local ba7589 = f9bcf47a15();
            if not ba7589 then
                return
            end;
            local dcfe252e23 = workspace.CurrentCamera;
            local d6205b6d = dcfe252e23 and Vector3.new(dcfe252e23.CFrame.LookVector.X, 0, dcfe252e23.CFrame.LookVector.Z) or Vector3.new(0, 0, - 1);
            if d6205b6d.Magnitude < 0.001 then
                d6205b6d = Vector3.new(0, 0, - 1)
            end;
            local ca3c1 = RaycastParams.new();
            ca3c1.FilterType = Enum.RaycastFilterType.Exclude;
            ca3c1.FilterDescendantsInstances = {b59cebd81f.Character, b89dc2ed};
            local fb4ebdc = workspace:Raycast(ba7589.Position + Vector3.new(0, 6, 0), Vector3.new(0, - 80, 0), ca3c1);
            local c7476b1 = fb4ebdc and fb4ebdc.Position.Y + 3 or ba7589.Position.Y;
            local a964b1d = Vector3.new(ba7589.Position.X, c7476b1, ba7589.Position.Z);
            pcall(function()
                if b89dc2ed:IsA("Model") then
                    b89dc2ed:PivotTo(CFrame.lookAt(a964b1d, a964b1d + d6205b6d.Unit))
                else
                    b89dc2ed.CFrame = CFrame.lookAt(a964b1d, a964b1d + d6205b6d.Unit)
                end;
                for a448788, aed7561f8 in ipairs(b89dc2ed:GetDescendants()) do
                    if aed7561f8:IsA("BasePart") then
                        aed7561f8.AssemblyLinearVelocity = Vector3.zero;
                        aed7561f8.AssemblyAngularVelocity = Vector3.zero
                    end
                end
            end);
            f415b500("车已经拉到你面前", 4)
        end)
    end});
    dc16d:Divider({Text = "医生"});
    dc16d:Button({Title = "修复 MT 急救包", Icon = "medkit", Callback = function()
        local cd47d = pcall(function() e37478.Remote.PlayerFunc:InvokeServer("repairReplenishItem", "MT First Aid Kit")
        end);
        f415b500(cd47d and "修复成功" or "修复失败，确认自己是医生", 4)
    end});
    a5fd8()
end;
function InstallGameKit(cc5b41f7, c354d24fd9) pcall(function()
        if not cc5b41f7 or type(cc5b41f7.Tab) ~= "function" then
            return
        end;
        local d1903c = tostring((b21fba and b21fba.SCRIPT_NAME) or "nf_merged");
        local f65769 = tostring(game.PlaceId);
        local f5e73d7166 = f98570d19.LocalPlayer;
        local f1c2ec = workspace.CurrentCamera;
        local d9157f6f = nil;
        pcall(function() d9157f6f = game:GetService("VirtualInputManager")
        end);
        local c8edd = {nf = {"全量包", "box", {{"spd", "移动速度"}, {"jmp", "跳跃高度"}, {"vis", "玩家描边"}, {"nm", "玩家名字"}, {"mon", "怪物描边"}, {"itm", "物品描边", {"coin", "cash",
            "egg", "item", "crate", "gem"}}, {"itm2", "宝箱描边", {"chest", "box", "loot"}}, {"itm3", "传送门描边", {"portal", "gate", "door"}}, {"prm", "自动交互"}, {"aura",
            "杀戮光环"}, {"clk", "自动点按物件"}, {"btn", "自动点按钮", {"sell", "buy", "collect", "claim"}}, {"btn2", "自动领每日奖励", {"daily", "reward", "claim"}}, {"btn4", "自动交任务",
            {"submit", "complete", "deliver"}}, {"tpo", "传到最近目标", {"coin", "cash", "crate", "chest"}}, {"tpo2", "传到最近宝箱", {"chest", "loot"}}, {"tpo3", "传到最近任务点", {
            "task", "quest", "mission"}}, {"aim", "视角对准最近敌人"}, {"rad", "雷达"}, {"god", "无敌锁血"}, {"heal", "残血回满"}, {"fly", "飞行"}, {"noc", "穿墙"}, {"night", "夜视"}, {
            "tpp", "传送到随机玩家"}, {"tps", "往天上抬"}, {"slow", "锁住速度"}, {"anti", "防摔保护"}, {"invis", "隐身"}, {"itm5", "门出口描边", {"door", "exit", "portal"}}, {"anm", "物品名字标签",
            {"coin", "cash"}}, {"btn6", "自动买补给", {"buy", "shop", "supply"}}, {"hop", "跳到人少的服务器"}, {"save", "记点/回点"}, {"re", "重进本服"}, {"dodge", "危险靠近自动撤离"}, {"itm4",
            "任务点描边", {"quest", "task", "mission"}}, {"tpo4", "传到最近任务点", {"quest", "task", "mission"}}, {"btn5", "自动领成就奖励", {"achievement", "reward", "claim"}}, {
            "upd", "查看更新内容"}, {"fps", "帧率显示"}, {"alert", "危险靠近提醒"}, {"nomad", "自动漫游防挂机"}, {"afk", "反挂机微动（3~6分钟）"}, {"hitter", "自动反击（被打自动还手）"}, {"hitinfo", "受击提示"},
            {"env", "环境信息（注入器/账号/服务器）"}, {"cosHat", "装饰·发光帽子"}, {"cosTrail", "装饰·拖尾"}, {"cosGlow", "装饰·角色光"}, {"cosRing", "装饰·脚下光圈"}}}, nf_cs = {"CS 战斗包",
            "crosshair", {{"vis", "敌人描边"}, {"nm", "玩家名字"}, {"rad", "雷达"}, {"aim", "视角对准最近敌人"}, {"spd", "移动速度"}, {"jmp", "跳跃高度"}, {"tpp", "传送到随机玩家"}, {"tps", "往天上抬"}
            , {"noc", "穿墙"}, {"save", "记点/回点"}, {"re", "重进本服"}, {"god", "无敌锁血"}, {"heal", "残血回满"}, {"dmg", "武器伤害拉满"}, {"rate", "射速拉满"}, {"atk", "自动开火"}, {"itm",
            "武器描边", {"gun", "rifle", "weapon"}}, {"itm2", "道具描边", {"grenade", "flash", "smoke", "item"}}, {"itm3", "拆包点描边", {"bomb", "site", "plant", "defuse"}}, {
            "mon", "敌人描边"}, {"prm", "自动捡武器", {"pick", "weapon", "gun"}}, {"clk", "自动点按物件"}, {"btn", "自动买武器", {"buy", "weapon"}}, {"btn2", "自动买防具", {"armor", "vest",
            "buy"}}, {"btn3", "自动买道具", {"grenade", "flash", "smoke", "buy"}}, {"tpo", "传到最近武器", {"gun", "weapon"}}, {"tpo2", "传到拆包点", {"bomb", "site"}}, {"tpo3",
            "传到补给", {"ammo", "supply"}}, {"fly", "飞行"}, {"night", "夜视"}, {"slow", "锁住速度"}, {"anti", "防摔保护"}, {"invis", "隐身"}, {"dodge", "危险靠近自动撤离"}, {"anm",
            "敌人名字标签"}, {"infjump", "自动跳（防卡）"}, {"hop", "跳到人少的服务器"}, {"aura", "杀戮光环"}, {"btn4", "自动换弹", {"reload", "refill", "ammo"}}, {"tpo4", "传到敌方据点", {"spawn",
            "base", "site"}}, {"upd", "查看更新内容"}, {"fps", "帧率显示"}, {"alert", "危险靠近提醒"}, {"nomad", "自动漫游防挂机"}, {"afk", "反挂机微动（3~6分钟）"}, {"hitter", "自动反击（被打自动还手）"}, {
            "hitinfo", "受击提示"}, {"env", "环境信息（注入器/账号/服务器）"}, {"cosHat", "装饰·发光帽子"}, {"cosTrail", "装饰·拖尾"}, {"cosGlow", "装饰·角色光"}, {"cosRing", "装饰·脚下光圈"}}}, nf_ink = {
            "墨水工具包", "brush", {{"spd", "移动速度"}, {"jmp", "跳跃高度"}, {"slow", "锁住速度（防减速）"}, {"anti", "防摔保护"}, {"vis", "角色描边"}, {"mon", "守卫描边"}, {"itm", "钥匙描边", {"key"}}
            , {"itm2", "出口门描边", {"door", "exit", "gate"}}, {"itm3", "道具/墨点描边", {"ink", "paint", "item"}}, {"btn", "自动点小游戏按钮", {"tap", "click", "slide", "hold",
            "qte", "confirm"}}, {"btn2", "自动开始下一关", {"next", "start", "continue"}}, {"btn3", "自动领奖励", {"reward", "claim"}}, {"qte", "自动拔河 QTE"}, {"stand",
            "站起来（修复断腿）"}, {"nocrawl", "防爬行"}, {"redstop", "红灯自动停"}, {"glass", "玻璃桥透视（红绿）"}, {"prm", "自动交互"}, {"prm2", "自动捡道具", {"item", "key", "ink", "paint"}}, {
            "clk", "自动点按物件"}, {"tpo", "传到最近出口", {"door", "exit", "gate"}}, {"tpo2", "传到最近机关", {"switch", "lever", "button"}}, {"tpo3", "传到出生点", {"spawn", "start"}},
            {"aim", "视角对准最近守卫"}, {"god", "无敌锁血"}, {"heal", "残血回满"}, {"night", "夜视"}, {"rad", "雷达"}, {"noc", "穿墙"}, {"fly", "飞行"}, {"tpp", "传送到随机玩家"}, {"tps", "往天上抬"}
            , {"invis", "隐身"}, {"dodge", "危险靠近自动撤离"}, {"anm", "守卫名字标签"}, {"btn5", "自动领过关奖励", {"reward", "claim", "complete"}}, {"hop", "跳到人少的服务器"}, {"save", "记点/回点"}
            , {"re", "重进本服"}, {"btn4", "自动跳过小游戏", {"skip", "pass"}}, {"tpo4", "传到最近墨水池", {"ink", "paint", "pool"}}, {"itm4", "陷阱障碍描边", {"trap", "spike", "obstacle"}
            }, {"prm3", "自动捡墨点", {"ink", "paint", "dot"}}, {"upd", "查看更新内容"}, {"nm", "玩家名字"}, {"fps", "帧率显示"}, {"alert", "危险靠近提醒"}, {"nomad", "自动漫游防挂机"}, {"afk",
            "反挂机微动（3~6分钟）"}, {"hitter", "自动反击（被打自动还手）"}, {"hitinfo", "受击提示"}, {"env", "环境信息（注入器/账号/服务器）"}, {"cosHat", "装饰·发光帽子"}, {"cosTrail", "装饰·拖尾"}, {"cosGlow",
            "装饰·角色光"}, {"cosRing", "装饰·脚下光圈"}}}, nf_demo = {"恶魔学包", "skull", {{"spd", "移动速度"}, {"jmp", "跳跃高度"}, {"itm", "祭品/工具描边", {"candle", "chalk", "book", "orb",
            "altar", "totem", "rune", "emf", "salt", "box"}}, {"itm2", "证据描边", {"emf", "orb", "print", "writing", "salt", "box", "laser", "flower"}}, {"itm3",
            "藏身处描边", {"closet", "locker", "hide", "corner"}}, {"mon", "鬼/恶魔描边"}, {"prm", "自动交互"}, {"prm2", "自动放灵盒灵书", {"spirit", "box", "book", "writing"}}, {"prm3",
            "自动撒盐", {"salt"}}, {"prm4", "自动点蜡烛法阵", {"candle", "circle", "lighter", "ritual"}}, {"clk", "自动点按物件"}, {"btn", "自动读温度计", {"thermometer", "temp", "read"}}
            , {"btn2", "自动开 EMF", {"emf", "reader", "scan"}}, {"btn3", "自动拍证据照片", {"photo", "camera", "picture", "capture"}}, {"btn4", "自动查日记锁鬼", {"journal", "book",
            "ghost", "identify", "evidence"}}, {"btn5", "自动接任务", {"contract", "mission", "accept"}}, {"btn6", "自动领奖励", {"reward", "claim", "pay"}}, {"tpo", "传到最近祭品",
            {"altar", "candle", "totem"}}, {"tpo2", "传到卡车/出口", {"truck", "exit", "van"}}, {"tpo3", "传到藏身处", {"closet", "locker", "hide"}}, {"aim", "视角对准鬼"}, {"rad",
            "雷达"}, {"vis", "队友描边"}, {"nm", "玩家名字"}, {"god", "无敌锁血"}, {"heal", "残血回满"}, {"fly", "飞行"}, {"tpp", "传送到随机玩家"}, {"noc", "穿墙"}, {"night", "夜视"}, {"slow",
            "锁住速度"}, {"anti", "防摔保护"}, {"invis", "隐身"}, {"dodge", "危险靠近自动撤离"}, {"anm", "鬼名字标签", {"ghost", "demon", "spirit"}}, {"btn7", "自动锁鬼提交", {"guess",
            "identify", "submit", "name"}}, {"hop", "跳到人少的服务器"}, {"save", "记点/回点"}, {"re", "重进本服"}, {"upd", "查看更新内容"}, {"fps", "帧率显示"}, {"alert", "危险靠近提醒"}, {
            "nomad", "自动漫游防挂机"}, {"afk", "反挂机微动（3~6分钟）"}, {"hitter", "自动反击（被打自动还手）"}, {"hitinfo", "受击提示"}, {"env", "环境信息（注入器/账号/服务器）"}, {"cosHat", "装饰·发光帽子"}, {
            "cosTrail", "装饰·拖尾"}, {"cosGlow", "装饰·角色光"}, {"cosRing", "装饰·脚下光圈"}}}, nf_nico = {"Nico 包", "bot", {{"spd", "移动速度"}, {"jmp", "跳跃高度"}, {"mon",
            "nextbot 描边"}, {"nm", "玩家名字"}, {"rad", "雷达"}, {"god", "无敌锁血"}, {"heal", "残血回满"}, {"fly", "飞行"}, {"noc", "穿墙"}, {"tpp", "传送到随机玩家"}, {"tps", "往天上抬"}, {
            "prm", "自动开电箱", {"power", "box", "switch"}}, {"prm2", "自动关卷帘门", {"switch", "shutter", "door", "gate"}}, {"prm3", "自动开门", {"door", "open"}}, {"clk",
            "自动点按物件"}, {"btn", "自动领存活奖励", {"reward", "claim", "time", "survive"}}, {"btn2", "自动买道具", {"buy", "item", "utility"}}, {"btn4", "自动复活重开", {"respawn",
            "restart", "retry"}}, {"btn4", "自动接任务", {"quest", "mission", "accept"}}, {"itm", "门/开关描边", {"door", "switch", "lever", "gate"}}, {"itm2", "安全区描边", {
            "safe", "spawn", "zone"}}, {"itm3", "道具描边", {"item", "utility", "medkit", "battery", "cola"}}, {"vis", "玩家描边"}, {"tpo", "传到最近门", {"door", "gate"}}, {
            "tpo2", "传到安全区", {"safe", "spawn"}}, {"tpo3", "传到电箱", {"power", "box"}}, {"aim", "视角对准最近 nextbot"}, {"night", "夜视"}, {"slow", "锁住速度"}, {"anti", "防摔保护"},
            {"invis", "隐身"}, {"dodge", "危险靠近自动撤离"}, {"anm", "nextbot 名字标签"}, {"tpo4", "传到最近出口", {"exit", "escape", "gate"}}, {"hop", "跳到人少的服务器"}, {"save", "记点/回点"},
            {"re", "重进本服"}, {"upd", "查看更新内容"}, {"prm3", "自动捡电池补给", {"battery", "item", "supply"}}, {"btn5", "自动买加速道具", {"speed", "cola", "buy"}}, {"fps", "帧率显示"}, {
            "alert", "危险靠近提醒"}, {"nomad", "自动漫游防挂机"}, {"afk", "反挂机微动（3~6分钟）"}, {"hitter", "自动反击（被打自动还手）"}, {"hitinfo", "受击提示"}, {"env", "环境信息（注入器/账号/服务器）"}, {
            "cosHat", "装饰·发光帽子"}, {"cosTrail", "装饰·拖尾"}, {"cosGlow", "装饰·角色光"}, {"cosRing", "装饰·脚下光圈"}}}, nf_dd = {"黑暗欺骗包", "eye", {{"spd", "移动速度"}, {"jmp", "跳跃高度"}
            , {"itm", "碎片/戒指描边", {"shard", "ring", "soul", "memory", "gem", "orb"}}, {"itm2", "门/开关描边", {"door", "switch", "gate", "lever"}}, {"itm3", "传送门/出口描边", {
            "portal", "exit", "gate"}}, {"mon", "怪物描边"}, {"prm", "自动捡碎片", {"shard", "soul", "ring", "gem", "memory"}}, {"prm2", "自动开关门", {"door", "switch", "lever"}
            }, {"clk", "自动点按物件"}, {"btn", "自动关门躲怪", {"close", "shut", "switch"}}, {"btn2", "自动领奖励", {"reward", "claim"}}, {"btn5", "自动买能力升级", {"upgrade", "power",
            "ability"}}, {"btn4", "自动开始关卡", {"level", "chapter", "start"}}, {"tpo", "传到最近碎片", {"shard", "soul", "ring"}}, {"tpo2", "传到出口", {"portal", "exit"}}, {
            "tpo3", "传到最近门", {"door", "gate"}}, {"aim", "视角对准最近怪物"}, {"vis", "玩家描边"}, {"nm", "玩家名字"}, {"rad", "雷达"}, {"god", "无敌锁血"}, {"heal", "残血回满"}, {"noc", "穿墙"}
            , {"night", "夜视"}, {"fly", "飞行"}, {"tpp", "传送到随机玩家"}, {"tps", "往天上抬"}, {"slow", "锁住速度"}, {"anti", "防摔保护"}, {"invis", "隐身"}, {"dodge", "危险靠近自动撤离"}, {
            "anm", "怪物名字标签"}, {"itm4", "陷阱描边", {"spike", "trap", "bomb", "trapdoor"}}, {"hop", "跳到人少的服务器"}, {"save", "记点/回点"}, {"re", "重进本服"}, {"prm3", "自动捡全部碎片", {
            "shard", "soul", "ring"}}, {"itm5", "出口钥匙描边", {"key", "exit", "portal"}}, {"btn6", "自动领通关奖励", {"reward", "claim", "complete"}}, {"upd", "查看更新内容"}, {
            "fps", "帧率显示"}, {"alert", "危险靠近提醒"}, {"nomad", "自动漫游防挂机"}, {"afk", "反挂机微动（3~6分钟）"}, {"hitter", "自动反击（被打自动还手）"}, {"hitinfo", "受击提示"}, {"env",
            "环境信息（注入器/账号/服务器）"}, {"cosHat", "装饰·发光帽子"}, {"cosTrail", "装饰·拖尾"}, {"cosGlow", "装饰·角色光"}, {"cosRing", "装饰·脚下光圈"}}}, nf_chain = {"链包", "link", {{"spd",
            "移动速度"}, {"jmp", "跳跃高度"}, {"mon", "追捕者描边"}, {"god", "无敌锁血"}, {"heal", "残血回满"}, {"fly", "飞行"}, {"noc", "穿墙"}, {"night", "夜视"}, {"tpp", "传送到随机玩家"}, {"tps",
            "往天上抬"}, {"prm", "自动开发电机", {"generator", "power", "start"}}, {"prm2", "自动交互"}, {"clk", "自动点按物件"}, {"btn", "自动点开关", {"switch", "button", "lever"}}, {
            "btn2", "自动领奖励", {"reward", "claim"}}, {"btn4", "自动交任务", {"submit", "complete", "finish"}}, {"itm", "钥匙/门描边", {"key", "door", "lock"}}, {"itm2", "发电机描边",
            {"generator", "power"}}, {"itm3", "藏身处描边", {"hide", "closet", "corner"}}, {"tpo", "传到最近目标", {"door", "exit", "key", "lever"}}, {"tpo2", "传到发电机", {
            "generator", "power"}}, {"tpo3", "传到藏身处", {"hide", "closet"}}, {"qte", "自动 QTE 躲避"}, {"aim", "视角对准追捕者"}, {"vis", "玩家描边"}, {"nm", "玩家名字"}, {"rad", "雷达"},
            {"slow", "锁住速度"}, {"anti", "防摔保护"}, {"invis", "隐身"}, {"dodge", "危险靠近自动撤离"}, {"anm", "追捕者名字标签"}, {"itm4", "逃生路线描边", {"escape", "exit", "route", "path"}},
            {"hop", "跳到人少的服务器"}, {"save", "记点/回点"}, {"re", "重进本服"}, {"tpo4", "传到最近藏身处", {"hide", "closet", "locker"}}, {"prm3", "自动开密码锁", {"code", "lock", "keypad",
            "password"}}, {"itm5", "密码本描边", {"code", "note", "clue", "paper"}}, {"upd", "查看更新内容"}, {"fps", "帧率显示"}, {"alert", "危险靠近提醒"}, {"nomad", "自动漫游防挂机"}, {
            "afk", "反挂机微动（3~6分钟）"}, {"hitter", "自动反击（被打自动还手）"}, {"hitinfo", "受击提示"}, {"env", "环境信息（注入器/账号/服务器）"}, {"cosHat", "装饰·发光帽子"}, {"cosTrail", "装饰·拖尾"}, {
            "cosGlow", "装饰·角色光"}, {"cosRing", "装饰·脚下光圈"}}}, nf_egg = {"偷蛋包", "egg", {{"prm", "自动偷蛋（按 E 抓）", {"nest", "egg", "steal", "grab", "pick"}}, {"tpo",
            "自动送蛋回基地", {"base", "garden", "pad"}}, {"prm2", "自动放蛋孵化", {"incubator", "hatch", "place"}}, {"prm3", "自动收宠物进围栏", {"pen", "collect", "park"}}, {"prm4",
            "自动练跑步机速度", {"treadmill", "run", "train", "speed"}}, {"btn2", "自动升级跑步机", {"upgrade", "treadmill"}}, {"btn3", "自动升级基地", {"upgrade", "base", "garden"}}, {
            "btn4", "自动领图鉴奖励", {"index", "discover", "claim", "reward"}}, {"btn5", "自动卖蛋台", {"sell", "stand"}}, {"btn9", "自动上锁基地", {"lock", "base"}}, {"btn6",
            "自动合成宠物", {"fuse", "merge", "combine"}}, {"btn7", "自动领每日奖励", {"daily", "reward", "claim"}}, {"itm", "蛋描边", {"egg"}}, {"itm2", "稀有蛋高亮", {"divine",
            "eternal", "secret", "mythic", "legend"}}, {"itm3", "变异蛋高亮", {"rainbow", "diamond", "lava", "shadow", "mutat"}}, {"itm4", "巨型蛋高亮", {"huge", "mega",
            "colossal", "giant"}}, {"mon", "野宠/守护者描边", {"guardian", "pet", "animal", "chicken", "dragon"}}, {"vis", "玩家描边"}, {"anm", "宠物名字标签", {"pet", "animal"}}, {
            "rada", "稀有蛋雷达"}, {"tpo2", "传到最近蛋", {"nest", "egg"}}, {"tpo3", "传到基地", {"base", "garden"}}, {"tpo4", "传到孵化器", {"incubator", "hatch"}}, {"tpo5", "传到跑步机",
            {"treadmill"}}, {"tpo6", "传到商店", {"shop", "store"}}, {"tpo7", "传到卖蛋台", {"sell", "stand"}}, {"tpp", "传送到随机玩家"}, {"info", "现金/速度/宠物数"}, {"dex", "图鉴进度"}, {
            "nomad", "夜晚稀有蛋提醒"}, {"anti", "防摔保护"}, {"slow", "锁住速度"}, {"hop", "跳到人少的服务器"}, {"infjump", "自动跳（防卡）"}, {"scan", "相机自动扫视"}, {"afk", "自动挂机防踢"}, {"alert",
            "附近玩家报警"}, {"chat", "自动喊话卖宠物（默认关）"}, {"btn8", "自动完成每日任务", {"task", "quest", "complete"}}, {"itm5", "孵化器描边", {"incubator", "hatch"}}, {"spd", "移动速度"}, {
            "jmp", "跳跃高度"}, {"fly", "飞行"}, {"noc", "穿墙"}, {"god", "无敌锁血"}, {"heal", "残血回满"}, {"night", "夜视"}, {"rad", "雷达"}, {"tps", "往天上抬"}, {"save", "记点/回点"}, {
            "re", "重进本服"}, {"aim", "视角对准最近宠物"}, {"pos", "显示我的坐标"}, {"fov", "视野大小"}, {"sz", "角色大小"}, {"ping", "显示网络延迟"}, {"invis", "隐身"}, {"prm", "自动交互"}, {"btn",
            "自动点界面按钮"}, {"rareSel", "按稀有度筛选蛋"}, {"upd", "查看更新内容"}, {"nm", "玩家名字"}, {"fps", "帧率显示"}, {"hitter", "自动反击（被打自动还手）"}, {"hitinfo", "受击提示"}, {"env",
            "环境信息（注入器/账号/服务器）"}, {"cosHat", "装饰·发光帽子"}, {"cosTrail", "装饰·拖尾"}, {"cosGlow", "装饰·角色光"}, {"cosRing", "装饰·脚下光圈"}}}, nf_wt = {"通缉包", "star", {{"spd",
            "移动速度"}, {"jmp", "跳跃高度"}, {"god", "无敌锁血"}, {"heal", "残血回满"}, {"sit", "导航到奥菲的价值兑换", {p = {- 2907.688, 37.1, 1444.748}}}, {"sit", "导航到绿洲银行", {p = {- 431.537,
            39.611, - 1400.083}}}, {"sit", "导航到绿洲城警察", {p = {2578.024, 119.169, - 718.58}}}, {"sit", "导航到金库", {p = {- 400.492, 163.152, - 1242.726}}}, {"sit",
            "导航到犯罪基地", {p = {- 5981.506, 37.268, 1245.22}}}, {"sit", "导航到烈焰要塞", {p = {- 1494.585, 41.165, 3364.561}}}, {"prm", "自动拾取金条宝石", {"gold", "bar", "ingot",
            "sapphire", "gift", "present"}}, {"prm2", "自动捡现金袋", {"cash", "bag", "money"}}, {"clk", "自动点按物件"}, {"btn", "自动收银/ATM", {"atm", "register", "cash", "bank",
            "collect"}}, {"bank", "自动抢银行（走到钱堆按E）"}, {"reg", "自动收银机（找收银台按E）"}, {"btn2", "自动存钱", {"atm", "deposit", "bank"}}, {"btn3", "自动买武器", {"gun", "weapon",
            "ammo", "buy"}}, {"btn4", "自动买载具", {"car", "vehicle", "buy"}}, {"btn5", "自动领警察工资", {"salary", "paycheck", "claim"}}, {"btn6", "自动领任务奖励", {"reward",
            "mission", "claim"}}, {"itm", "钱袋描边", {"cash", "bag", "money"}}, {"itm2", "载具描边", {"car", "vehicle", "bike"}}, {"itm3", "商店描边", {"shop", "store",
            "jewelry", "mall"}}, {"mon", "警察/罪犯描边"}, {"vis", "玩家描边"}, {"aim", "视角对准最近敌人"}, {"rad", "雷达"}, {"tpo", "传到最近商店", {"shop", "store", "mall"}}, {"tpo2",
            "传到最近载具", {"car", "vehicle"}}, {"tpo3", "传到珠宝店", {"jewelry", "diamond"}}, {"dmg", "武器伤害拉满"}, {"atk", "自动开火"}, {"noc", "穿墙"}, {"night", "夜视"}, {"pull",
            "把最近载具拉过来"}, {"slow", "锁住速度"}, {"anti", "防摔保护"}, {"invis", "隐身"}, {"infjump", "自动跳（防卡）"}, {"hop", "跳到人少的服务器"}, {"save", "记点/回点"}, {"re", "重进本服"}, {"upd",
            "查看更新内容"}, {"nm", "玩家名字"}, {"fly", "飞行"}, {"tpp", "传送到随机玩家"}, {"fps", "帧率显示"}, {"alert", "危险靠近提醒"}, {"nomad", "自动漫游防挂机"}, {"afk", "反挂机微动（3~6分钟）"}, {
            "hitter", "自动反击（被打自动还手）"}, {"hitinfo", "受击提示"}, {"env", "环境信息（注入器/账号/服务器）"}, {"cosHat", "装饰·发光帽子"}, {"cosTrail", "装饰·拖尾"}, {"cosGlow", "装饰·角色光"}, {
            "cosRing", "装饰·脚下光圈"}}}, nf_gb = {"花园包", "leaf", {{"prm", "自动收菜", {"harvest", "collect", "crop", "plant"}}, {"prm2", "自动浇水", {"water", "plant", "crop"}}
            , {"prm3", "自动播种", {"plant", "seed", "sow"}}, {"prm4", "自动施肥", {"fertilize", "soil"}}, {"clk", "自动点按物件"}, {"btn", "自动卖果实", {"sell"}}, {"btn2", "自动买种子",
            {"buy", "seed"}}, {"btn3", "自动买工具", {"buy", "tool", "shovel", "watering"}}, {"btn4", "自动升级土地", {"upgrade", "plot", "land"}}, {"btn5", "自动领每日奖励", {
            "daily", "reward", "claim"}}, {"btn6", "自动完成订单", {"order", "deliver", "quest"}}, {"itm", "果实/种子描边", {"fruit", "seed", "crop", "plant"}}, {"itm2", "作物描边",
            {"crop", "plant", "tree", "bush"}}, {"itm3", "金币/宝箱描边", {"coin", "cash", "chest"}}, {"mon", "动物描边"}, {"tpo", "传到最近作物", {"plant", "crop", "fruit"}}, {
            "tpo2", "传到商店", {"shop", "store", "market"}}, {"tpo3", "传到水源", {"water", "well", "pond"}}, {"spd", "移动速度"}, {"jmp", "跳跃高度"}, {"vis", "玩家描边"}, {"nm",
            "玩家名字"}, {"aim", "视角对准最近动物"}, {"rad", "雷达"}, {"god", "无敌锁血"}, {"heal", "残血回满"}, {"fly", "飞行"}, {"noc", "穿墙"}, {"night", "夜视"}, {"tpp", "传送到随机玩家"}, {
            "tps", "往天上抬"}, {"slow", "锁住速度"}, {"anti", "防摔保护"}, {"invis", "隐身"}, {"dodge", "危险靠近自动撤离"}, {"anm", "动物名字标签", {"animal", "pet"}}, {"btn8", "自动完成订单结算", {
            "order", "deliver", "submit"}}, {"hop", "跳到人少的服务器"}, {"save", "记点/回点"}, {"re", "重进本服"}, {"tpo4", "传到最近宝箱", {"chest", "box"}}, {"itm4", "宝箱描边", {"chest",
            "box", "loot"}}, {"btn7", "自动领在线奖励", {"playtime", "gift", "claim"}}, {"prm5", "自动除虫", {"bug", "pest", "spray"}}, {"upd", "查看更新内容"}, {"fps", "帧率显示"}, {
            "alert", "危险靠近提醒"}, {"nomad", "自动漫游防挂机"}, {"afk", "反挂机微动（3~6分钟）"}, {"hitter", "自动反击（被打自动还手）"}, {"hitinfo", "受击提示"}, {"env", "环境信息（注入器/账号/服务器）"}, {
            "cosHat", "装饰·发光帽子"}, {"cosTrail", "装饰·拖尾"}, {"cosGlow", "装饰·角色光"}, {"cosRing", "装饰·脚下光圈"}}}, nf_sd = {"圣地亚哥包", "car", {{"spd", "移动速度"}, {"jmp", "跳跃高度"}
            , {"vis", "玩家描边"}, {"itm", "车辆描边", {"car", "vehicle", "truck", "bike", "boat"}}, {"itm2", "钱/道具描边", {"money", "cash", "item", "bag"}}, {"itm3", "工作点描边",
            {"job", "work", "office"}}, {"aura", "杀戮光环"}, {"tpp", "传送到随机玩家"}, {"tpo", "传到最近车", {"car", "vehicle"}}, {"tpo2", "传到银行", {"bank", "atm"}}, {"tpo3",
            "传到工作点", {"job", "work", "office"}}, {"pull", "把最近载具拉过来"}, {"prm", "自动交互"}, {"prm2", "自动上班打卡", {"work", "punch", "shift", "clock"}}, {"clk", "自动点按物件"},
            {"btn", "自动领工资", {"salary", "paycheck", "claim", "collect"}}, {"btn2", "自动存钱", {"atm", "bank", "deposit"}}, {"btn3", "自动买印钞机", {"printer", "buy"}}, {
            "btn4", "自动领任务奖励", {"reward", "claim"}}, {"btn5", "自动交任务结算", {"turn in", "submit", "complete", "finish", "deliver"}}, {"fly", "飞行"}, {"night", "夜视"}, {
            "aim", "视角对准最近敌人"}, {"rad", "雷达"}, {"god", "无敌锁血"}, {"heal", "残血回满"}, {"noc", "穿墙"}, {"slow", "锁住速度"}, {"anti", "防摔保护"}, {"invis", "隐身"}, {"dodge",
            "危险靠近自动撤离"}, {"anm", "现金名字标签", {"cash", "money"}}, {"infjump", "自动跳（防卡）"}, {"tps", "往天上抬"}, {"save", "记点/回点"}, {"re", "重进本服"}, {"hop", "跳到人少的服务器"}, {
            "upd", "查看更新内容"}, {"btn6", "自动接任务", {"task", "mission", "accept"}}, {"tpo4", "传到加油站", {"gas", "fuel", "station"}}, {"nm", "玩家名字"}, {"fps", "帧率显示"}, {
            "alert", "危险靠近提醒"}, {"nomad", "自动漫游防挂机"}, {"afk", "反挂机微动（3~6分钟）"}, {"hitter", "自动反击（被打自动还手）"}, {"hitinfo", "受击提示"}, {"env", "环境信息（注入器/账号/服务器）"}, {
            "cosHat", "装饰·发光帽子"}, {"cosTrail", "装饰·拖尾"}, {"cosGlow", "装饰·角色光"}, {"cosRing", "装饰·脚下光圈"}}}, nf_sa = {"圣奥里包", "money", {{"spd", "移动速度"}, {"jmp", "跳跃高度"}
            , {"prm", "自动交互"}, {"prm2", "自动送外卖", {"pizza", "deliver", "food", "order"}}, {"prm3", "自动送报纸信件", {"newspaper", "mail", "letter", "deliver"}}, {"clk",
            "自动点按物件"}, {"btn", "自动领工资", {"paycheck", "salary", "wage", "claim", "collect"}}, {"btn2", "自动存钱", {"atm", "bank", "deposit"}}, {"btn3", "自动取钱", {
            "withdraw", "atm"}}, {"btn4", "自动买印钞机", {"printer", "money", "buy"}}, {"itm", "钱/道具描边", {"money", "cash", "coin", "item"}}, {"itm2", "外卖/食物描边", {"pizza",
            "burger", "food", "order"}}, {"itm3", "车辆描边", {"car", "vehicle", "bike", "bus"}}, {"aura", "杀戮光环"}, {"vis", "玩家描边"}, {"nm", "玩家名字"}, {"pinfo",
            "玩家信息（队伍/血量/距离）"}, {"tpp", "传送到随机玩家"}, {"tpo", "传到最近目标", {"money", "cash", "job", "task"}}, {"tpo2", "传到银行", {"bank", "atm"}}, {"tpo3", "传到餐厅", {"pizza",
            "restaurant", "burger"}}, {"pull", "把最近载具拉过来"}, {"loc", "地点传送（游戏内地点表）"}, {"aim", "视角对准最近敌人"}, {"rad", "雷达"}, {"god", "无敌锁血"}, {"heal", "残血回满"}, {"fly",
            "飞行"}, {"noc", "穿墙"}, {"night", "夜视"}, {"slow", "锁住速度"}, {"anti", "防摔保护"}, {"invis", "隐身"}, {"dodge", "危险靠近自动撤离"}, {"anm", "现金名字标签", {"money", "cash"}},
            {"infjump", "自动跳（防卡）"}, {"hop", "跳到人少的服务器"}, {"save", "记点/回点"}, {"re", "重进本服"}, {"btn5", "自动交任务结算", {"turn in", "submit", "complete", "finish",
            "deliver"}}, {"upd", "查看更新内容"}, {"fps", "帧率显示"}, {"alert", "危险靠近提醒"}, {"nomad", "自动漫游防挂机"}, {"afk", "反挂机微动（3~6分钟）"}, {"hitter", "自动反击（被打自动还手）"}, {
            "hitinfo", "受击提示"}, {"env", "环境信息（注入器/账号/服务器）"}, {"cosHat", "装饰·发光帽子"}, {"cosTrail", "装饰·拖尾"}, {"cosGlow", "装饰·角色光"}, {"cosRing", "装饰·脚下光圈"}}}, nf_vio = {
            "暴力区包", "sword", {{"itm", "发电机描边", {"generator", "gen", "fuse", "repair", "machine"}}, {"prm", "自动修发电机", {"generator", "gen", "fuse", "repair"}}, {
            "itm2", "出口大门描边", {"gate", "exit", "door", "lever", "switch", "power"}}, {"prm2", "自动开大门", {"gate", "exit", "lever", "switch", "power"}}, {"itm3",
            "板子描边", {"pallet", "board", "stun", "barricade"}}, {"clk", "自动放板", {"pallet", "board", "stun"}}, {"itm4", "螺丝描边", {"screw", "bolt", "scrap", "currency"}
            }, {"clk", "自动捡螺丝", {"screw", "bolt", "scrap"}}, {"itm5", "商店描边", {"shop", "store", "vendor", "perk"}}, {"tpo", "传到商店", {"shop", "store", "vendor"}}, {
            "btn", "自动买技能/物品", {"perk", "item", "buy", "purchase", "shop"}}, {"itm6", "医疗包描边", {"medkit", "bandage", "heal", "firstaid", "health"}}, {"prm3", "自动治疗",
            {"heal", "medkit", "bandage", "firstaid"}}, {"prm4", "自动救人", {"revive", "rescue", "pickup", "help"}}, {"itm7", "藏身处描边", {"locker", "hide", "closet",
            "cabinet"}}, {"tpo2", "传到藏身处", {"locker", "hide", "closet"}}, {"tpo3", "传到发电机", {"generator", "gen", "fuse"}}, {"tpo4", "传到出口", {"gate", "exit"}}, {
            "qte", "自动挣脱/技能检定"}, {"prm5", "自动交互", {"interact", "use", "pickup", "grab", "open"}}, {"btn2", "自动领奖励", {"reward", "claim", "daily"}}, {"alert",
            "危险靠近提醒"}, {"anm", "物品名字标签", {"screw", "pallet", "medkit"}}, {"aim", "视角对准最近杀手"}, {"rad", "雷达"}, {"vis", "玩家描边"}, {"nm", "玩家名字"}, {"mon", "僵尸/怪物描边"}, {
            "god", "无敌锁血"}, {"heal", "残血回满"}, {"fly", "飞行"}, {"noc", "穿墙"}, {"night", "夜视"}, {"slow", "锁住速度"}, {"anti", "防摔保护"}, {"invis", "隐身"}, {"dodge",
            "危险靠近自动撤离"}, {"tpp", "传送到随机玩家"}, {"save", "记点/回点"}, {"re", "重进本服"}, {"hop", "跳到人少的服务器"}, {"spd", "移动速度"}, {"jmp", "跳跃高度"}, {"fps", "帧率显示"}, {"nomad",
            "自动漫游防挂机"}, {"afk", "反挂机微动（3~6分钟）"}, {"hitter", "自动反击（被打自动还手）"}, {"hitinfo", "受击提示"}, {"env", "环境信息（注入器/账号/服务器）"}, {"cosHat", "装饰·发光帽子"}, {"cosTrail",
            "装饰·拖尾"}, {"cosGlow", "装饰·角色光"}, {"cosRing", "装饰·脚下光圈"}, {"upd", "查看更新内容"}}}, nf_war = {"战争大亨包", "factory", {{"spd", "移动速度"}, {"jmp", "跳跃高度"}, {"vis",
            "玩家描边"}, {"prm", "自动采油收资源", {"oil", "extractor", "pump", "collect"}}, {"prm2", "自动捡油桶空投", {"barrel", "oil", "crate", "drop"}}, {"clk", "自动点按物件"}, {"btn",
            "自动领 ATM 钱", {"atm", "cash", "collect", "claim"}}, {"btn2", "自动买采油机", {"extractor", "pump", "oil", "buy"}}, {"btn3", "自动买武器", {"gun", "weapon", "rifle",
            "buy", "armory"}}, {"btn4", "自动买载具", {"vehicle", "tank", "helicopter", "jet", "buy"}}, {"btn5", "自动买护甲", {"armor", "vest", "buy"}}, {"btn6", "自动升级基地", {
            "upgrade", "base", "level"}}, {"btn7", "自动买墙防御", {"wall", "fence", "gate", "buy"}}, {"itm", "资源描边", {"cash", "money", "crate", "ore", "box", "gem"}}, {
            "itm2", "武器描边", {"gun", "rifle", "weapon"}}, {"itm3", "载具描边", {"tank", "helicopter", "jet", "jeep", "vehicle", "plane"}}, {"mon", "敌人描边"}, {"tpo",
            "传到最近资源", {"crate", "ore", "cash"}}, {"tpo2", "传到油井", {"oil", "extractor", "pump"}}, {"tpo3", "传到 ATM", {"atm", "cash"}}, {"tpp", "传送到随机玩家"}, {"aim",
            "视角对准最近敌人"}, {"rad", "雷达"}, {"god", "无敌锁血"}, {"heal", "残血回满"}, {"fly", "飞行"}, {"night", "夜视"}, {"noc", "穿墙"}, {"dmg", "武器伤害拉满"}, {"rate", "射速拉满"}, {
            "atk", "自动开火"}, {"pull", "把最近载具拉过来"}, {"slow", "锁住速度"}, {"anti", "防摔保护"}, {"invis", "隐身"}, {"aura", "杀戮光环"}, {"dodge", "危险靠近自动撤离"}, {"hop", "跳到人少的服务器"},
            {"save", "记点/回点"}, {"re", "重进本服"}, {"nm", "玩家名字"}, {"upd", "查看更新内容"}, {"fps", "帧率显示"}, {"alert", "危险靠近提醒"}, {"nomad", "自动漫游防挂机"}, {"afk", "反挂机微动（3~6分钟）"}
            , {"hitter", "自动反击（被打自动还手）"}, {"hitinfo", "受击提示"}, {"env", "环境信息（注入器/账号/服务器）"}, {"cosHat", "装饰·发光帽子"}, {"cosTrail", "装饰·拖尾"}, {"cosGlow", "装饰·角色光"}, {
            "cosRing", "装饰·脚下光圈"}}}, nf_gen = {"通用包", "box", {{"spd", "移动速度"}, {"jmp", "跳跃高度"}, {"vis", "玩家描边"}, {"nm", "玩家名字"}, {"mon", "怪物描边"}, {"itm", "物品描边", {
            "coin", "cash", "item", "crate", "gem"}}, {"itm2", "钱/金币描边", {"money", "gold", "coin"}}, {"itm3", "宝箱描边", {"chest", "box", "loot"}}, {"prm", "自动交互"}, {
            "aura", "杀戮光环"}, {"clk", "自动点按物件"}, {"btn", "自动点按钮", {"sell", "buy", "collect", "claim"}}, {"btn2", "自动领每日奖励", {"daily", "reward", "claim"}}, {"btn4",
            "自动交任务", {"submit", "complete", "deliver"}}, {"tpp", "传送到随机玩家"}, {"tpo", "传到最近钱", {"money", "coin", "cash"}}, {"tpo2", "传到最近宝箱", {"chest", "loot"}}, {
            "tpo3", "传到最近任务点", {"task", "quest", "mission"}}, {"aim", "视角对准最近敌人"}, {"rad", "雷达"}, {"god", "无敌锁血"}, {"heal", "残血回满"}, {"fly", "飞行"}, {"noc", "穿墙"}, {
            "night", "夜视"}, {"dmg", "武器伤害拉满"}, {"rate", "射速拉满"}, {"atk", "自动攻击"}, {"slow", "锁住速度"}, {"anti", "防摔保护"}, {"invis", "隐身"}, {"itm5", "门出口描边", {"door",
            "exit", "portal"}}, {"anm", "物品名字标签", {"coin", "cash"}}, {"btn6", "自动买补给", {"buy", "shop", "supply"}}, {"tps", "往天上抬"}, {"hop", "跳到人少的服务器"}, {"save",
            "记点/回点"}, {"re", "重进本服"}, {"dodge", "危险靠近自动撤离"}, {"itm4", "任务点描边", {"quest", "task", "mission"}}, {"tpo4", "传到最近任务点", {"quest", "task", "mission"}}, {
            "btn5", "自动领成就奖励", {"achievement", "reward", "claim"}}, {"upd", "查看更新内容"}, {"fps", "帧率显示"}, {"alert", "危险靠近提醒"}, {"nomad", "自动漫游防挂机"}, {"afk",
            "反挂机微动（3~6分钟）"}, {"hitter", "自动反击（被打自动还手）"}, {"hitinfo", "受击提示"}, {"env", "环境信息（注入器/账号/服务器）"}, {"cosHat", "装饰·发光帽子"}, {"cosTrail", "装饰·拖尾"}, {"cosGlow",
            "装饰·角色光"}, {"cosRing", "装饰·脚下光圈"}}}, nf_feed = {"投喂动物包", "paw", {{"prm", "自动拉引体（练踢力）", {"pull", "bar", "train", "workout", "gym"}}, {"clk", "自动捡食物", {
            "food", "watermelon", "carrot", "snack", "fruit", "banana", "burger"}}, {"btn", "自动踢食物", {"kick", "throw", "launch", "feed", "shoot"}}, {"power",
            "蓄力满自动投掷（+20）"}, {"equip", "自动装备最好的食物"}, {"btn5", "自动买食物", {"buy", "shop", "purchase"}}, {"feed", "自动喂最近动物"}, {"follow", "自动跟随动物", {"animal", "pet"}}, {
            "tpo", "传到最近动物", {"animal", "pet"}}, {"tpo3", "传到围栏", {"pen", "fence", "cage"}}, {"tpo2", "传到最远区域", {"zone", "area", "portal", "gate"}}, {"rare",
            "传到最近稀有动物"}, {"itm", "动物描边", {"animal", "pet", "dog", "cat", "bird", "phoenix", "dragon", "bear"}}, {"itm2", "稀有动物高亮", {"gold", "diamond", "emerald",
            "ruby", "rainbow", "legend", "mythic"}}, {"itm4", "巨型动物高亮", {"colossal", "giant", "mega", "huge"}}, {"itm3", "围栏描边", {"pen", "fence", "cage",
            "enclosure"}}, {"itm5", "食物描边", {"food", "watermelon", "carrot", "snack", "fruit"}}, {"anm", "动物名字标签", {"animal", "pet"}}, {"rada", "稀有动物雷达"}, {
            "zonecnt", "附近动物数量"}, {"btn7", "自动收围栏金币", {"collect", "harvest", "cash", "coin", "claim"}}, {"btn12", "自动卖动物", {"sell"}}, {"btn4", "自动升级围栏", {"upgrade",
            "pen", "level"}}, {"btn8", "自动重生声望", {"rebirth", "prestige", "reset"}}, {"btn9", "自动解锁新区域", {"unlock", "zone", "area"}}, {"btn2", "自动领每日奖励", {"daily",
            "reward", "claim", "checkin"}}, {"btn3", "自动领礼物", {"gift", "free", "present"}}, {"btn11", "自动接受送礼", {"accept", "gift"}}, {"btn10", "自动拒绝交易", {"decline",
            "cancel", "trade", "reject"}}, {"luck", "幸运小时提醒"}, {"info", "力量/现金/动物数"}, {"zoneinfo", "区域进度"}, {"anti", "防掉峡谷"}, {"slow", "锁住速度"}, {"afk", "自动挂机防踢"}, {
            "scan", "相机自动扫视"}, {"tpp", "传送到随机玩家"}, {"vis", "玩家描边"}, {"btn13", "自动完成每日任务", {"task", "quest", "complete"}}, {"infjump", "自动跳（防卡）"}, {"rfilter",
            "传到指定稀有度最近"}, {"dex", "图鉴统计"}, {"padapt", "力量条自适应"}, {"hoprare", "跳服找稀有"}, {"shout", "自动喊话卖动物"}, {"spd", "移动速度"}, {"jmp", "跳跃高度"}, {"fly", "飞行"}, {"noc",
            "穿墙"}, {"god", "无敌锁血"}, {"heal", "残血回满"}, {"night", "夜视"}, {"rad", "雷达"}, {"tps", "往天上抬"}, {"save", "记点/回点"}, {"re", "重进本服"}, {"hop", "跳到人少的服务器"}, {
            "prm2", "自动交互"}, {"btn6", "自动点界面按钮"}, {"aim", "视角对准最近动物"}, {"pos", "显示我的坐标"}, {"fov", "视野大小"}, {"sz", "角色大小"}, {"ping", "显示网络延迟"}, {"invis", "隐身"}, {
            "fps", "FPS 与延迟小窗"}, {"ball", "手机悬浮球快捷开关"}, {"cfgsave", "保存当前配置"}, {"cfgload", "载入上次配置"}, {"rareSel", "按稀有度筛选抓捕"}, {"chat", "自动喊话卖动物（默认关）"}, {"upd",
            "查看更新内容"}, {"nm", "玩家名字"}, {"alert", "危险靠近提醒"}, {"nomad", "自动漫游防挂机"}, {"hitter", "自动反击（被打自动还手）"}, {"hitinfo", "受击提示"}, {"env", "环境信息（注入器/账号/服务器）"}, {
            "cosHat", "装饰·发光帽子"}, {"cosTrail", "装饰·拖尾"}, {"cosGlow", "装饰·角色光"}, {"cosRing", "装饰·脚下光圈"}}}, nf_oh = {"俄亥俄州包", "car", {{"itm2", "保险库描边", {"vault",
            "safe"}}, {"tpo2", "传到保险库", {"vault", "safe"}}, {"prm3", "自动撬保险库", {"vault", "crack", "dial", "knob", "safe"}}, {"itm", "收银机描边", {"register", "cashier",
            "drawer", "till"}}, {"tpo", "传到收银机", {"register", "cashier", "till"}}, {"prm2", "自动搜刮收银机", {"register", "cashier", "drawer", "till", "desk"}}, {"itm5",
            "现金堆描边", {"cash", "money", "stack", "pallet", "loot"}}, {"prm4", "自动捡现金", {"cash", "money", "stack", "pallet", "loot"}}, {"itm", "ATM 描边", {"atm",
            "cashmachine"}}, {"tpo4", "传到 ATM", {"atm"}}, {"btn3", "自动砸 ATM", {"atm", "break", "smash", "hit", "destroy"}}, {"itm", "印钞机描边", {"printer", "printing",
            "print"}}, {"tpo5", "传到印钞机", {"printer", "printing"}}, {"btn4", "自动收印钞机", {"printer", "collect", "claim", "take", "print"}}, {"itm", "宝石描边", {"gem",
            "jewel", "diamond", "crystal", "ore", "ruby", "emerald"}}, {"tpo6", "传到宝石", {"gem", "jewel", "diamond", "crystal", "ruby"}}, {"btn5", "自动捡宝石", {"gem",
            "jewel", "collect", "take", "pick", "mine"}}, {"itm3", "炸药描边", {"explosive", "c4", "bomb", "dynamite", "grenade", "charge"}}, {"tpo7", "传到炸药点", {
            "explosive", "c4", "dynamite", "bomb"}}, {"btn6", "自动买炸药", {"explosive", "dynamite", "c4", "bomb", "buy"}}, {"itm3", "门禁卡描边", {"keycard", "badge",
            "card"}}, {"tpo", "传到门禁卡", {"keycard", "badge"}}, {"btn7", "自动拿门禁卡", {"keycard", "card", "take", "pick", "grab"}}, {"itm3", "红卡描边", {"redcard",
            "redkeycard", "red card"}}, {"itm5", "军事基地描边", {"military", "base", "checkpoint", "barrack"}}, {"tpo", "传到军事基地", {"military", "base", "armory",
            "barracks"}}, {"btn8", "自动开基地大门", {"gate", "open", "military", "base"}}, {"itm2", "军械库描边", {"armory", "weapon", "locker", "crate"}}, {"tpo2", "传到军械库", {
            "armory", "weapon", "locker"}}, {"btn9", "自动买枪", {"gun", "weapon", "rifle", "pistol", "buy", "armory"}}, {"btn10", "自动买护甲", {"armor", "vest", "helmet",
            "buy", "protection"}}, {"btn11", "自动买医疗包", {"medkit", "health", "med", "heal", "buy"}}, {"itm3", "汉堡店后厨描边", {"kitchen", "burger", "grill", "machine",
            "hamburger"}}, {"prm5", "自动丢人进绞肉机", {"grinder", "burger", "machine", "kitchen", "meat"}}, {"itm2", "家具店地下室描边", {"basement", "furniture", "dealer",
            "shop", "store"}}, {"btn12", "自动卖东西", {"sell", "trade", "offer", "pawn", "deal"}}, {"itm", "载具描边", {"car", "vehicle", "heli", "helicopter", "bike",
            "bicycle", "truck"}}, {"tpo3", "传到载具", {"car", "vehicle", "heli", "bike"}}, {"equip", "自动换最强武器"}, {"itm", "气球描边", {"balloon", "bob", "float"}}, {"itm",
            "掉落包描边", {"duffel", "lootbag", "bag", "drop"}}, {"clk", "自动捡掉落包", {"duffel", "lootbag", "bag", "drop"}}, {"itm3", "复活点描边", {"spawn", "respawn",
            "checkpoint"}}, {"spd", "移动速度"}, {"jmp", "跳跃高度"}, {"vis", "玩家描边"}, {"nm", "玩家名字"}, {"prm", "自动交互"}, {"aim", "视角对准最近敌人"}, {"rad", "雷达"}, {"god", "无敌锁血"},
            {"heal", "残血回满"}, {"fly", "飞行"}, {"noc", "穿墙"}, {"night", "夜视"}, {"tpp", "传送到随机玩家"}, {"save", "记点/回点"}, {"re", "重进本服"}, {"slow", "锁住速度"}, {"anti",
            "防摔保护"}, {"invis", "隐身"}, {"hop", "跳到人少的服务器"}, {"upd", "查看更新内容"}, {"fps", "帧率显示"}, {"alert", "危险靠近提醒"}, {"nomad", "自动漫游防挂机"}, {"afk", "反挂机微动（3~6分钟）"}, {
            "hitter", "自动反击（被打自动还手）"}, {"hitinfo", "受击提示"}, {"env", "环境信息（注入器/账号/服务器）"}, {"cosHat", "装饰·发光帽子"}, {"cosTrail", "装饰·拖尾"}, {"cosGlow", "装饰·角色光"}, {
            "cosRing", "装饰·脚下光圈"}}}, nf_rivals = {"RIVALS 对手包", "crosshair", {{"itm", "武器箱描边", {"crate", "case", "lootbox", "supply"}}, {"itm", "弹药箱描边", {"ammo",
            "ammobox", "resupply", "magazine"}}, {"itm", "医疗包描边", {"medkit", "health", "med", "heal"}}, {"itm3", "掉落武器描边", {"gun", "rifle", "pistol", "shotgun",
            "sniper", "pickup", "drop"}}, {"itm3", "重生点描边", {"spawn", "respawn", "duel"}}, {"itm2", "商店描边", {"shop", "store", "vendor"}}, {"itm5", "决斗台描边", {"duel",
            "pad", "challenge"}}, {"tpo", "传弹药箱", {"ammo", "resupply"}}, {"tpo2", "传医疗包", {"medkit", "health"}}, {"tpo3", "传掉落武器", {"gun", "rifle", "pickup", "drop"}
            }, {"tpo4", "传商店", {"shop", "store"}}, {"tpo5", "传决斗台", {"duel", "pad"}}, {"tpo6", "传重生点", {"spawn", "respawn"}}, {"prm", "自动拾取武器", {"pickup", "take",
            "weapon", "gun"}}, {"prm2", "自动开武器箱", {"crate", "case", "open", "loot"}}, {"prm3", "自动捡弹药", {"ammo", "magazine", "take"}}, {"prm4", "自动捡医疗", {"medkit",
            "health", "med"}}, {"prm5", "自动捡护甲", {"armor", "vest", "shield", "pickup"}}, {"btn", "自动买武器", {"buy", "weapon", "gun", "shop"}}, {"btn2", "自动解锁武器", {
            "unlock", "weapon", "buy", "keys"}}, {"btn3", "自动装备武器", {"equip", "loadout", "weapon"}}, {"btn4", "自动领合同奖励", {"contract", "claim", "reward", "complete"}
            }, {"btn5", "自动领每日奖励", {"daily", "login", "reward", "claim"}}, {"btn6", "自动升级武器", {"upgrade", "level", "weapon"}}, {"btn7", "自动开箱", {"crate", "case",
            "open", "unbox"}}, {"btn8", "自动重生", {"respawn", "spawn", "play again"}}, {"btn9", "自动开下一局", {"next", "again", "ready", "start"}}, {"btn10", "自动买皮肤箱", {
            "skin", "crate", "shop", "case"}}, {"btn11", "自动交任务", {"submit", "contract", "complete"}}, {"btn12", "自动领排位奖励", {"leaderboard", "rank", "claim",
            "reward"}}, {"btn13", "自动买钥匙包", {"keys", "key", "buy", "shop"}}, {"clk", "自动点决斗台", {"duel", "pad", "challenge"}}, {"luck", "开箱手气加成"}, {"dmg", "伤害拉满"}, {
            "rate", "射速拉满"}, {"atk", "自动开火"}, {"aura", "杀戮光环"}, {"equip", "自动换最强武器"}, {"dodge", "危险靠近自动撤离"}, {"infjump", "无限跳（拳套二段跳）"}, {"spd", "移动速度"}, {"jmp",
            "跳跃高度"}, {"vis", "敌人描边"}, {"nm", "玩家名字"}, {"aim", "视角对准最近敌人"}, {"rad", "雷达"}, {"god", "无敌锁血"}, {"heal", "残血回满"}, {"fly", "飞行"}, {"noc", "穿墙"}, {"night",
            "夜视"}, {"tpp", "传送到随机玩家"}, {"save", "记点/回点"}, {"re", "重进本服"}, {"slow", "锁住速度"}, {"anti", "防摔保护"}, {"invis", "隐身"}, {"hop", "跳到人少的服务器"}, {"upd", "查看更新内容"}
            , {"fps", "帧率显示"}, {"alert", "危险靠近提醒"}, {"nomad", "自动漫游防挂机"}, {"afk", "反挂机微动（3~6分钟）"}, {"hitter", "自动反击（被打自动还手）"}, {"hitinfo", "受击提示"}, {"env",
            "环境信息（注入器/账号/服务器）"}, {"cosHat", "装饰·发光帽子"}, {"cosTrail", "装饰·拖尾"}, {"cosGlow", "装饰·角色光"}, {"cosRing", "装饰·脚下光圈"}}}};
        local c90ba64a2 = c8edd[d1903c];
        if c90ba64a2 and(d1903c == "nf" or d1903c == "nf_gen") then
            local cd6d9 = nil;
            for e129c, fef5ba in pairs(b729676) do
                for c7552e8fc8, ebe7ee in ipairs(fef5ba.ids or {}) do
                    if f65769 == tostring(ebe7ee) then
                        cd6d9 = e129c;
                        break
                    end
                end;
                if cd6d9 then
                    break
                end
            end;
            if cd6d9 and c8edd[cd6d9] then
                c90ba64a2 = c8edd[cd6d9]
            end
        end;
        if not c90ba64a2 then
            if f65769 == "301549746" or f65769 == "114234929420007" then
                c90ba64a2 = c8edd.nf_cs
            elseif f65769 == "104841616983113" then
                c90ba64a2 = c8edd.nf_sa
            elseif f65769 == "136020512003847" then
                c90ba64a2 = c8edd.nf_sd
            else
                c90ba64a2 = c8edd.nf_gen
            end
        end;
        local eb2069 = c90ba64a2[3];
        local b2b271 = cc5b41f7:Tab({Title = c90ba64a2[1], Icon = c90ba64a2[2], Locked = false});
        local adf98bb841 = {b2b271};
        if d1903c == "nf_ink" then
            pcall(function() b2b271:Paragraph({Title = "先看这条", Desc = "这个服公告写明作弊永久封，传送、飞行、无敌都属于高风险，建议只开描边和自动 QTE，别在主号试", Image = "triangle-exclamation",
                ImageSize = 26})
            end)
        end;
        if d1903c == "nf_wt" then
            pcall(function() b2b271:Paragraph({Title = "通缉提示", Desc = "这个服直接瞬移会秒封，固定点已经改成自动寻路走过去，路上卡住就点一下跳跃", Image = "triangle-exclamation", ImageSize = 26})
            end)
        end;
        local f8ea356 = math.ceil(# c90ba64a2[3] / 20);
        for a46b142c = 2, f8ea356 do
            pcall(function() adf98bb841[a46b142c] = cc5b41f7:Tab({Title = c90ba64a2[1] .. " · " .. tostring(a46b142c), Icon =(a46b142c == f8ea356) and "cog" or "star",
                Locked = false})
            end)
        end;
        local function a2063aa(fd482a)
            local c05afbf01 = math.floor((fd482a - 1) / 20) + 1;
            return adf98bb841[c05afbf01] or adf98bb841[# adf98bb841] or b2b271
        end;
        local fabbd5 = {};
        local a7db9bb = true;
        local d88f089 = 3;
        local bf02145 = 0;
        local ee304 = true;
        local e490826 = true;
        local c4c805a = {};
        local d1b0754eae = 0;
        local d2c86da = true;
        local c0009535 = 140;
        local cf8e34898 = {t = 0, list = {}};
        local cb62a6 = {t = 0, list = {}};
        local f0504b4be0 = "";
        local ac4c33213 = 0;
        local aac36ca9 = 0;
        local be4e0e = 0;
        local cdf0707c68 = 0;
        local a9e553da5 = 60;
        local f026cabec5 = false;
        local f92231 = {};
        local d9f6e = false;
        local ed998562 = nil;
        local aab78 = nil;
        local ac862e7dd3 = true;
        local c8e63f9 = 420;
        local d2af75bd = true;
        local function d0f11(e6f332ed2c, ae5ee298b8)
            for f2d65a1 = 1, e6f332ed2c do
                local d691d274c7 = pcall(ae5ee298b8);
                if d691d274c7 then
                    return true
                end;
                task.wait(0.25)
            end;
            return false
        end;
        local bd97d3 = true;
        local c8c5d42135 = 0;
        local function a38ba(d879c38a0) task.wait(d879c38a0 +(a7db9bb and math.random() * 0.22 or 0))
        end;
        local function ee06907c4()
            if d88f089 > 0 and(os.clock() - bf02145) < d88f089 then
                return false
            end;
            bf02145 = os.clock();
            return true
        end;
        local function befb934a()
            return "NF/resume_" .. tostring(game.PlaceId) .. ".txt"
        end;
        local function c8d56d74() pcall(function()
                if not e490826 then
                    return
                end;
                if not isfolder("NF") then
                    makefolder("NF")
                end;
                local fc4e72 = {};
                for bb0a407ae4, e947d6bc8 in pairs(fabbd5) do
                    if type(bb0a407ae4) == "number" then
                        if e947d6bc8 == true or e947d6bc8 == false then
                            fc4e72[# fc4e72 + 1] = "#" .. tostring(bb0a407ae4) .. "|" ..(e947d6bc8 and "1" or "0")
                        end
                    elseif bb0a407ae4 ~= "spdVal" and bb0a407ae4 ~= "followKws" then
                        if e947d6bc8 == true or e947d6bc8 == false then
                            fc4e72[# fc4e72 + 1] = tostring(bb0a407ae4) .. "|" ..(e947d6bc8 and "1" or "0")
                        end
                    end
                end;
                writefile(befb934a(), table.concat(fc4e72, "\n"))
            end)
        end;
        local function aad91ce() pcall(function()
                if not isfile(befb934a()) then
                    return
                end;
                local bd97e = readfile(befb934a());
                for d0e24f15 in string.gmatch(bd97e, "[^\n]+") do
                    local ae84265, b5f0b1 = string.match(d0e24f15, "^([^|]+)|(.+)$");
                    if ae84265 and b5f0b1 then
                        c4c805a[ae84265] =(b5f0b1 == "1")
                    end
                end
            end)
        end;
        pcall(aad91ce);
        local function e70be6() pcall(function()
                local f328f9e6d = workspace.CurrentCamera;
                if f328f9e6d then
                    f328f9e6d.CFrame = f328f9e6d.CFrame * CFrame.Angles(0, math.rad(math.random(- 14, 14)), 0)
                end
            end);
            pcall(function()
                local f084485 = charParts();
                if f084485 then
                    f084485:Move(Vector3.new(math.random(- 1, 1), 0, math.random(- 1, 1)), false);
                    task.wait(0.26);
                    f084485:Move(Vector3.zero, false)
                end
            end)
        end;
        local function d545b50() pcall(function()
                local b0b00b4bcc = game:GetService("Players").LocalPlayer;
                local a0edfc2 = b0b00b4bcc.Character;
                if not a0edfc2 then
                    return
                end;
                for fb9aed, e16075044 in ipairs(a0edfc2:GetDescendants()) do
                    if e16075044:IsA("BillboardGui") or e16075044:IsA("TextLabel") and e16075044.Parent and e16075044.Parent:IsA("BillboardGui") then
                        pcall(function() e16075044.Enabled = false
                        end)
                    end
                end
            end)
        end;
        local b1a8976d4 = nil;
        local e6c64fbe33 = nil;
        local dde05aeb = nil;
        local cf060c1c = nil;
        local bf2c927ad = nil;
        local c4aab785a = nil;
        local d5baa = 0;
        local baa436b986 = 0;
        local e26aad3 = 0;
        local e878e6452 = nil;
        local ecfc36497 = 0;
        local c9d85b = nil;
        local d75e7b17 = nil;
        local a02843cb4 = false;
        local c1ed9b472f = false;
        local e197bfbb68 = nil;
        local bb0b4559c = nil;
        local function d1ed85()
            local aa912d595 = f5e73d7166.Character;
            if not aa912d595 then
                return nil
            end;
            local f499d0 = aa912d595:FindFirstChildOfClass("Humanoid");
            local a72ad2d4e = aa912d595:FindFirstChild("HumanoidRootPart");
            if f499d0 and a72ad2d4e then
                return f499d0, a72ad2d4e
            end;
            return nil
        end;
        local c8ffc = setmetatable({}, {__mode = "k"});
        local c85a3c = {};
        local fbe43e5c21 = 0;
        local function fb807d7f8(c420a8, c4bb5536)
            if not c4bb5536 or # c4bb5536 == 0 then
                return true
            end;
            local d900bf3cf = c85a3c[c420a8];
            if not d900bf3cf then
                d900bf3cf = string.lower(tostring(c420a8));
                if fbe43e5c21 > 900 then
                    c85a3c = {};
                    fbe43e5c21 = 0
                end;
                c85a3c[c420a8] = d900bf3cf;
                fbe43e5c21 = fbe43e5c21 + 1
            end;
            local ae1c84f = c8ffc[c4bb5536];
            if not ae1c84f then
                ae1c84f = {};
                for e0ee6b7c = 1, # c4bb5536 do
                    ae1c84f[e0ee6b7c] = string.lower(c4bb5536[e0ee6b7c])
                end;
                c8ffc[c4bb5536] = ae1c84f
            end;
            for bbb41e98d4 = 1, # ae1c84f do
                if string.find(d900bf3cf, ae1c84f[bbb41e98d4], 1, true) then
                    return true
                end
            end;
            return false
        end;
        local function a8a98(b948fd3516)
            return "NFK_" .. tostring(b948fd3516)
        end;
        local eb76636ec = {};
        local function c57fc286f1(d118e)
            if eb76636ec[d118e] then
                pcall(function() eb76636ec[d118e]:Destroy()
                end);
                eb76636ec[d118e] = nil
            end
        end;
        local function d922487ad() pcall(function()
                local dbae6630 = f5e73d7166.Character;
                local c0467969 = dbae6630 and dbae6630:FindFirstChild("HumanoidRootPart");
                local f45cdb1ef = dbae6630 and dbae6630:FindFirstChild("Head");
                if not dbae6630 or not c0467969 then
                    return
                end;
                if fabbd5.cosHat and f45cdb1ef then
                    if eb76636ec.hat and eb76636ec.hat.Parent ~= dbae6630 then
                        c57fc286f1("hat")
                    end;
                    if not eb76636ec.hat then
                        local e3914 = Instance.new("Part");
                        e3914.Name = "NFHat";
                        e3914.Size = Vector3.new(2.2, 0.4, 2.2);
                        e3914.Color = Color3.fromHSV(math.random(), 0.7, 1);
                        e3914.Material = Enum.Material.Neon;
                        e3914.CanCollide = false;
                        e3914.Massless = true;
                        e3914.TopSurface = Enum.SurfaceType.Smooth;
                        e3914.BottomSurface = Enum.SurfaceType.Smooth;
                        e3914.Parent = dbae6630;
                        e3914.CFrame = f45cdb1ef.CFrame * CFrame.new(0, 1.1, 0);
                        local f625b = Instance.new("WeldConstraint");
                        f625b.Part0 = e3914;
                        f625b.Part1 = f45cdb1ef;
                        f625b.Parent = e3914;
                        eb76636ec.hat = e3914
                    end
                else
                    c57fc286f1("hat")
                end;
                if fabbd5.cosRing then
                    if eb76636ec.ring and eb76636ec.ring.Parent ~= dbae6630 then
                        c57fc286f1("ring")
                    end;
                    if not eb76636ec.ring then
                        local f894f2c6a5 = Instance.new("Part");
                        f894f2c6a5.Name = "NFRing";
                        f894f2c6a5.Shape = Enum.PartType.Cylinder;
                        f894f2c6a5.Size = Vector3.new(0.12, 7, 7);
                        f894f2c6a5.Color = Color3.fromRGB(120, 210, 255);
                        f894f2c6a5.Material = Enum.Material.Neon;
                        f894f2c6a5.Transparency = 0.35;
                        f894f2c6a5.CanCollide = false;
                        f894f2c6a5.Massless = true;
                        f894f2c6a5.Parent = dbae6630;
                        f894f2c6a5.CFrame = c0467969.CFrame * CFrame.new(0, - 3, 0) * CFrame.Angles(0, 0, math.rad(90));
                        local d8fc11e = Instance.new("WeldConstraint");
                        d8fc11e.Part0 = f894f2c6a5;
                        d8fc11e.Part1 = c0467969;
                        d8fc11e.Parent = f894f2c6a5;
                        eb76636ec.ring = f894f2c6a5
                    end
                else
                    c57fc286f1("ring")
                end;
                if fabbd5.cosGlow then
                    if eb76636ec.glow and eb76636ec.glow.Parent ~= c0467969 then
                        c57fc286f1("glow")
                    end;
                    if not eb76636ec.glow then
                        local d3a4a961 = Instance.new("PointLight");
                        d3a4a961.Name = "NFGlow";
                        d3a4a961.Color = Color3.fromRGB(120, 210, 255);
                        d3a4a961.Range = 14;
                        d3a4a961.Brightness = 1.6;
                        d3a4a961.Parent = c0467969;
                        eb76636ec.glow = d3a4a961
                    end
                else
                    c57fc286f1("glow")
                end;
                if fabbd5.cosTrail then
                    if eb76636ec.trail and eb76636ec.trail.Parent ~= c0467969 then
                        c57fc286f1("trail");
                        c57fc286f1("tr1");
                        c57fc286f1("tr2")
                    end;
                    if not eb76636ec.trail then
                        local ec59ee27f4 = Instance.new("Attachment");
                        ec59ee27f4.Name = "NFTr0";
                        ec59ee27f4.Position = Vector3.new(0, 0.9, 0);
                        ec59ee27f4.Parent = c0467969;
                        local cd2f22 = Instance.new("Attachment");
                        cd2f22.Name = "NFTr1";
                        cd2f22.Position = Vector3.new(0, - 0.9, 0);
                        cd2f22.Parent = c0467969;
                        local b57b4b = Instance.new("Trail");
                        b57b4b.Name = "NFTrail";
                        b57b4b.Attachment0 = ec59ee27f4;
                        b57b4b.Attachment1 = cd2f22;
                        b57b4b.Lifetime = 0.55;
                        b57b4b.MinLength = 0.1;
                        b57b4b.LightEmission = 0.6;
                        b57b4b.Color = ColorSequence.new(Color3.fromRGB(120, 210, 255), Color3.fromRGB(210, 120, 255));
                        b57b4b.Parent = c0467969;
                        eb76636ec.trail = b57b4b;
                        eb76636ec.tr1 = ec59ee27f4;
                        eb76636ec.tr2 = cd2f22
                    end
                else
                    c57fc286f1("trail");
                    c57fc286f1("tr1");
                    c57fc286f1("tr2")
                end
            end)
        end;
        local ce75650139 = setmetatable({}, {__mode = "k"});
        local function cdd8b05898(a1b1961)
            local dec20c = f5e73d7166.Character;
            local e980d2 = dec20c and dec20c:FindFirstChild("HumanoidRootPart");
            if not e980d2 or not a1b1961.Parent then
                return false
            end;
            local bc993, f93c1f5 = pcall(function()
                return a1b1961.Position
            end);
            if not bc993 or not f93c1f5 then
                return false
            end;
            return(f93c1f5 - e980d2.Position).Magnitude > c8e63f9
        end;
        local function e5a7e870fb(ec228e20d6, b16fa08, bfa0f9)
            if cdd8b05898(ec228e20d6) then
                local bbba63 = ec228e20d6:FindFirstChild(bfa0f9);
                if bbba63 then
                    bbba63:Destroy()
                end;
                return
            end;
            if ec228e20d6:FindFirstChild(bfa0f9) then
                return
            end;
            local d19adab40 = Instance.new("Highlight");
            d19adab40.Name = bfa0f9;
            d19adab40.FillColor = b16fa08;
            d19adab40.FillTransparency = 0.5;
            d19adab40.OutlineColor = b16fa08;
            d19adab40.Parent = ec228e20d6;
            ce75650139[ec228e20d6] = bfa0f9
        end;
        local function f251135a7()
            for d0152ae1e0, ef75715f in pairs(ce75650139) do
                if not d0152ae1e0.Parent then
                    ce75650139[d0152ae1e0] = nil
                elseif cdd8b05898(d0152ae1e0) then
                    local e5f5edde = d0152ae1e0:FindFirstChild(ef75715f);
                    if e5f5edde then
                        e5f5edde:Destroy()
                    end;
                    ce75650139[d0152ae1e0] = nil
                end
            end
        end;
        local function c89a8b4(ab7602541, b6a8575414)
            local b26538 = ab7602541:FindFirstChild(b6a8575414);
            if b26538 then
                b26538:Destroy()
            end
        end;
        local function ea4ce5ba80(d00a687aa)
            return d00a687aa.Character
        end;
        local d49f984a70 = {};
        local function dd9f9a7(e7a75b07, b1983e1)
            local d3a642 = d49f984a70[e7a75b07];
            if d3a642 then
                pcall(function() d3a642:Disconnect()
                end);
                d49f984a70[e7a75b07] = nil
            end;
            local function f6bd1()
                for ab0eb667, fa4415de in ipairs(f98570d19:GetPlayers()) do
                    pcall(function()
                        local bb408ad2f = fa4415de.Character;
                        local ef02cdf1d = bb408ad2f and(bb408ad2f:FindFirstChild("Head") or bb408ad2f:FindFirstChild("HumanoidRootPart"));
                        if ef02cdf1d then
                            local aea071 = ef02cdf1d:FindFirstChild(e7a75b07);
                            if aea071 then
                                aea071:Destroy()
                            end
                        end
                    end)
                end
            end;
            if not b1983e1 then
                f6bd1();
                return
            end;
            local dc900a582 = 0;
            local function e106efb()
                for b10288d836, fdfaf7a3 in ipairs(f98570d19:GetPlayers()) do
                    if fdfaf7a3 ~= f5e73d7166 then
                        pcall(function()
                            local b03489 = fdfaf7a3.Character;
                            if not b03489 then
                                return
                            end;
                            local fcb230697 = b03489:FindFirstChild("Head") or b03489:FindFirstChild("HumanoidRootPart");
                            if not fcb230697 then
                                return
                            end;
                            local b270d0d5 = fcb230697:FindFirstChild(e7a75b07);
                            if not b270d0d5 then
                                b270d0d5 = Instance.new("BillboardGui");
                                b270d0d5.Name = e7a75b07;
                                b270d0d5.Size = UDim2.new(0, 170, 0, 34);
                                b270d0d5.StudsOffset = Vector3.new(0, 2.2, 0);
                                b270d0d5.AlwaysOnTop = true;
                                b270d0d5.Parent = fcb230697;
                                local f53c265 = Instance.new("TextLabel");
                                f53c265.Size = UDim2.new(1, 0, 1, 0);
                                f53c265.BackgroundTransparency = 1;
                                f53c265.TextColor3 = Color3.fromRGB(140, 230, 255);
                                f53c265.TextStrokeTransparency = 0.55;
                                f53c265.TextScaled = true;
                                f53c265.Font = Enum.Font.GothamBold;
                                f53c265.Parent = b270d0d5
                            end;
                            local ffb8cc = b270d0d5:FindFirstChildOfClass("TextLabel");
                            if not ffb8cc then
                                return
                            end;
                            local e4dbf = b03489:FindFirstChildOfClass("Humanoid");
                            local e85b690e = fdfaf7a3.Team and fdfaf7a3.Team.Name or "无队伍";
                            local adf10fed = e4dbf and math.floor(e4dbf.Health) or 0;
                            local d876bf = f5e73d7166.Character and f5e73d7166.Character:FindFirstChild("HumanoidRootPart");
                            local e5053cb1 = d876bf and math.floor((d876bf.Position - fcb230697.Position).Magnitude) or 0;
                            ffb8cc.Text = e85b690e .. " | " .. adf10fed .. "% | " .. e5053cb1 .. "m"
                        end)
                    end
                end
            end;
            e106efb();
            d49f984a70[e7a75b07] = d994902.Heartbeat:Connect(function()
                if os.clock() - dc900a582 < 0.5 then
                    return
                end;
                dc900a582 = os.clock();
                e106efb()
            end)
        end;
        local function f6ce868df()
            if os.clock() - cf8e34898.t > 3 or # cf8e34898.list == 0 then
                cf8e34898.t = os.clock();
                local e47c3 = {};
                local d8fec41 = 0;
                for f36f245, e14d05f6c in ipairs(workspace:GetDescendants()) do
                    d8fec41 = d8fec41 + 1;
                    if d8fec41 > 2200 then
                        break
                    end;
                    e47c3[# e47c3 + 1] = e14d05f6c
                end;
                cf8e34898.list = e47c3
            end;
            return cf8e34898.list
        end;
        local function c89e70b()
            if d2c86da then
                local d57dc11 = # eb2069;
                if d57dc11 == 0 then
                    return
                end;
                local ddfec2f = 0;
                while ddfec2f < 2 do
                    aac36ca9 =(aac36ca9 % d57dc11) + 1;
                    ddfec2f = ddfec2f + 1;
                    local c50dacefc = eb2069[aac36ca9];
                    local ae722531 = aac36ca9;
                    local cd343fc = c50dacefc[1];
                    if cd343fc ~= "vis" and cd343fc ~= "nm" and cd343fc ~= "mon" and cd343fc ~= "itm" and cd343fc ~= "itm2" and cd343fc ~= "itm3" and cd343fc ~= "itm4" and cd343fc ~= "itm5" then
                        local f11ae3 = false;
                        for fa592 = 1, d57dc11 do
                            if fa592 ~= ae722531 then
                                local aa1a2 = eb2069[fa592][1];
                                if aa1a2 == "vis" or aa1a2 == "nm" or aa1a2 == "mon" or aa1a2 == "itm" or aa1a2 == "itm2" or aa1a2 == "itm3" or aa1a2 == "itm4" or aa1a2 == "itm5" then
                                    f11ae3 = true;
                                    break
                                end
                            end
                        end;
                        if not f11ae3 then
                            return
                        end
                    else
                        local b15c94e748 = c50dacefc[3];
                        local c2197 = a8a98(ae722531);
                        local bb7dd0 = fabbd5[ae722531];
                        local a2cfc8e181 = 0;
                        if cd343fc == "vis" or cd343fc == "nm" then
                            for c23ea1f, c9c1d65f in ipairs(f98570d19:GetPlayers()) do
                                if c9c1d65f ~= f5e73d7166 and a2cfc8e181 < c0009535 then
                                    a2cfc8e181 = a2cfc8e181 + 1;
                                    pcall(function()
                                        local e70d8574d = ea4ce5ba80(c9c1d65f);
                                        if not e70d8574d then
                                            return
                                        end;
                                        if cd343fc == "vis" then
                                            if bb7dd0 then
                                                e5a7e870fb(e70d8574d, Color3.fromRGB(255, 70, 90), c2197)
                                            else
                                                c89a8b4(e70d8574d, c2197)
                                            end
                                        else
                                            local e7589 = e70d8574d:FindFirstChild("Head") or e70d8574d:FindFirstChild("HumanoidRootPart");
                                            if e7589 then
                                                local b96472e = e7589:FindFirstChild(c2197);
                                                if bb7dd0 and not b96472e then
                                                    local b28fe = Instance.new("BillboardGui");
                                                    b28fe.Name = c2197;
                                                    b28fe.Size = UDim2.new(0, 120, 0, 28);
                                                    b28fe.StudsOffset = Vector3.new(0, 2, 0);
                                                    b28fe.AlwaysOnTop = true;
                                                    b28fe.Parent = e7589;
                                                    local b9aa6 = Instance.new("TextLabel");
                                                    b9aa6.Size = UDim2.new(1, 0, 1, 0);
                                                    b9aa6.BackgroundTransparency = 1;
                                                    b9aa6.Text = c9c1d65f.Name;
                                                    b9aa6.TextColor3 = Color3.fromRGB(120, 230, 255);
                                                    b9aa6.TextStrokeTransparency = 0.6;
                                                    b9aa6.TextScaled = true;
                                                    b9aa6.Font = Enum.Font.GothamBold;
                                                    b9aa6.Parent = b28fe
                                                elseif not bb7dd0 and b96472e then
                                                    b96472e:Destroy()
                                                end
                                            end
                                        end
                                    end)
                                end
                            end
                        else
                            pcall(function()
                                for e57579e, ecf4d in ipairs(f6ce868df()) do
                                    if a2cfc8e181 >= c0009535 then
                                        break
                                    end;
                                    if cd343fc == "mon" then
                                        if ecf4d:IsA("Model") and ecf4d:FindFirstChildOfClass("Humanoid") then
                                            if f98570d19:GetPlayerFromCharacter(ecf4d) == nil then
                                                a2cfc8e181 = a2cfc8e181 + 1;
                                                if bb7dd0 then
                                                    e5a7e870fb(ecf4d, Color3.fromRGB(120, 220, 255), c2197)
                                                else
                                                    c89a8b4(ecf4d, c2197)
                                                end
                                            end
                                        end
                                    elseif ecf4d:IsA("BasePart") and fb807d7f8(ecf4d.Name, b15c94e748) then
                                        a2cfc8e181 = a2cfc8e181 + 1;
                                        if bb7dd0 then
                                            e5a7e870fb(ecf4d, Color3.fromRGB(255, 215, 90), c2197)
                                        else
                                            c89a8b4(ecf4d, c2197)
                                        end
                                    end
                                end
                            end)
                        end
                    end
                end;
                return
            end;
            for e8829f91, a23a0 in ipairs(eb2069) do
                local ebb0330 = a23a0[1];
                local d503739 = a23a0[3];
                local dd51b = a8a98(e8829f91);
                local fdf924c = fabbd5[e8829f91];
                if ebb0330 == "vis" or ebb0330 == "nm" then
                    for df1c4, cef4b9 in ipairs(f98570d19:GetPlayers()) do
                        if cef4b9 ~= f5e73d7166 then
                            pcall(function()
                                local f2325df6 = ea4ce5ba80(cef4b9);
                                if not f2325df6 then
                                    return
                                end;
                                if ebb0330 == "vis" then
                                    if fdf924c then
                                        e5a7e870fb(f2325df6, Color3.fromRGB(255, 70, 90), dd51b)
                                    else
                                        c89a8b4(f2325df6, dd51b)
                                    end
                                else
                                    local ddabe = f2325df6:FindFirstChild("Head") or f2325df6:FindFirstChild("HumanoidRootPart");
                                    if ddabe then
                                        local ec83a5031 = ddabe:FindFirstChild(dd51b);
                                        if fdf924c and not ec83a5031 then
                                            local aef55a8eec = Instance.new("BillboardGui");
                                            aef55a8eec.Name = dd51b;
                                            aef55a8eec.Size = UDim2.new(0, 120, 0, 28);
                                            aef55a8eec.StudsOffset = Vector3.new(0, 2, 0);
                                            aef55a8eec.AlwaysOnTop = true;
                                            aef55a8eec.Parent = ddabe;
                                            local a6dbd = Instance.new("TextLabel");
                                            a6dbd.Size = UDim2.new(1, 0, 1, 0);
                                            a6dbd.BackgroundTransparency = 1;
                                            a6dbd.Text = cef4b9.Name;
                                            a6dbd.TextColor3 = Color3.fromRGB(120, 230, 255);
                                            a6dbd.TextStrokeTransparency = 0.6;
                                            a6dbd.TextScaled = true;
                                            a6dbd.Font = Enum.Font.GothamBold;
                                            a6dbd.Parent = aef55a8eec
                                        elseif not fdf924c and ec83a5031 then
                                            ec83a5031:Destroy()
                                        end
                                    end
                                end
                            end)
                        end
                    end
                elseif ebb0330 == "mon" or ebb0330 == "itm" or ebb0330 == "itm2" or ebb0330 == "itm3" or ebb0330 == "itm4" or ebb0330 == "itm5" then
                    pcall(function()
                        local b3e52 = 0;
                        for b16a955569, b4a71 in ipairs(f6ce868df()) do
                            b3e52 = b3e52 + 1;
                            if b3e52 > 2600 then
                                break
                            end;
                            if ebb0330 == "mon" then
                                if b4a71:IsA("Model") and b4a71:FindFirstChildOfClass("Humanoid") then
                                    if f98570d19:GetPlayerFromCharacter(b4a71) == nil then
                                        if fdf924c then
                                            e5a7e870fb(b4a71, Color3.fromRGB(120, 220, 255), dd51b)
                                        else
                                            c89a8b4(b4a71, dd51b)
                                        end
                                    end
                                end
                            elseif ebb0330 == "itm" or ebb0330 == "itm2" or ebb0330 == "itm3" or ebb0330 == "itm4" or ebb0330 == "itm5" then
                                if b4a71:IsA("BasePart") and fb807d7f8(b4a71.Name, d503739) then
                                    if fdf924c then
                                        e5a7e870fb(b4a71, Color3.fromRGB(255, 215, 90), dd51b)
                                    else
                                        c89a8b4(b4a71, dd51b)
                                    end
                                end
                            end
                        end
                    end)
                end
            end
        end;
        local function a12039d()
            for b669770, dfdf84c in pairs(ce75650139) do
                pcall(function()
                    local d1f2b = b669770:FindFirstChild(dfdf84c);
                    if d1f2b then
                        d1f2b:Destroy()
                    end
                end);
                ce75650139[b669770] = nil
            end
        end;
        local function d7075() pcall(function()
                for c20621e, c0975 in ipairs(workspace:GetDescendants()) do
                    for c1413cdc = 1, # eb2069 do
                        c89a8b4(c0975, a8a98(c1413cdc))
                    end
                end
            end);
            for e23e52310, daa29a4 in ipairs(f98570d19:GetPlayers()) do
                pcall(function()
                    local f399d93640 = daa29a4.Character;
                    if f399d93640 then
                        for cbb918411 = 1, # eb2069 do
                            c89a8b4(f399d93640, a8a98(cbb918411))
                        end;
                        local d1f56220d = f399d93640:FindFirstChild("Head") or f399d93640:FindFirstChild("HumanoidRootPart");
                        if d1f56220d then
                            for fb96c1 = 1, # eb2069 do
                                local a76589975 = d1f56220d:FindFirstChild(a8a98(fb96c1));
                                if a76589975 and a76589975:IsA("BillboardGui") then
                                    a76589975:Destroy()
                                end
                            end
                        end
                    end
                end)
            end
        end;
        local function e80200d(cca74e)
            local e17828, dc09b0fab = d1ed85();
            if not dc09b0fab then
                return nil
            end;
            local b4543a38, db3db7810b = nil, 9999;
            local bf95f8677 = 0;
            for b89b8, e7d1f in ipairs(workspace:GetDescendants()) do
                bf95f8677 = bf95f8677 + 1;
                if bf95f8677 > 2600 then
                    break
                end;
                if e7d1f:IsA("BasePart") and fb807d7f8(e7d1f.Name, cca74e) then
                    local acf1a =(e7d1f.Position - dc09b0fab.Position).Magnitude;
                    if acf1a < db3db7810b then
                        b4543a38, db3db7810b = e7d1f, acf1a
                    end
                end
            end;
            return b4543a38
        end;
        local function c53fc(befeaec)
            if not befeaec then
                return
            end;
            local a02844cc8f = false;
            pcall(function()
                if type(firesignal) == "function" and befeaec.MouseButton1Click then
                    firesignal(befeaec.MouseButton1Click);
                    a02844cc8f = true
                end
            end);
            if a02844cc8f then
                return
            end;
            if not d9157f6f then
                return
            end;
            local a96abbb49 = befeaec.AbsolutePosition + befeaec.AbsoluteSize * 0.5;
            pcall(function() d9157f6f:SendMouseButtonEvent(math.floor(a96abbb49.X), math.floor(a96abbb49.Y), 0, true, game, 1);
                task.wait(0.03);
                d9157f6f:SendMouseButtonEvent(math.floor(a96abbb49.X), math.floor(a96abbb49.Y), 0, false, game, 1)
            end)
        end;
        local function af7368(d152b)
            local d8da4 = d152b.Parent;
            while d8da4 do
                if d8da4:IsA("GuiObject") and not d8da4.Visible then
                    return false
                end;
                d8da4 = d8da4.Parent
            end;
            return true
        end;
        local function a288c72640()
            if not f92231.btn then
                return
            end;
            local e85a7a3e87 = {};
            for bfd86848, e1c23dc4f in ipairs(eb2069) do
                if string.sub(e1c23dc4f[1], 1, 3) == "btn" and fabbd5[bfd86848] then
                    e85a7a3e87[# e85a7a3e87 + 1] = e1c23dc4f[3]
                end
            end;
            if # e85a7a3e87 == 0 then
                return
            end;
            local d61a1 = f5e73d7166:FindFirstChildOfClass("PlayerGui");
            if not d61a1 then
                return
            end;
            if os.clock() - cb62a6.t > 1.2 or # cb62a6.list == 0 then
                cb62a6.t = os.clock();
                local b3986 = {};
                local bb4385ef = 0;
                for b82bc6d6, bd8870ede in ipairs(d61a1:GetDescendants()) do
                    bb4385ef = bb4385ef + 1;
                    if bb4385ef > 1600 then
                        break
                    end;
                    b3986[# b3986 + 1] = bd8870ede
                end;
                cb62a6.list = b3986
            end;
            for a242afd2, ef439e44b in ipairs(cb62a6.list) do
                if(ef439e44b:IsA("TextButton") or ef439e44b:IsA("ImageButton")) and af7368(ef439e44b) then
                    local bc4d135 = ef439e44b.Text or ef439e44b.Name or "";
                    for f5766f = 1, # e85a7a3e87 do
                        if fb807d7f8(bc4d135, e85a7a3e87[f5766f]) then
                            c53fc(ef439e44b);
                            break
                        end
                    end
                end
            end
        end;
        local e562b5d = {};
        local function de3201(ddd9272)
            local eddce8b = ddd9272.Parent;
            if eddce8b and eddce8b:IsA("BasePart") then
                return eddce8b
            end;
            if eddce8b and eddce8b:IsA("Attachment") and eddce8b.Parent and eddce8b.Parent:IsA("BasePart") then
                return eddce8b.Parent
            end;
            if eddce8b and eddce8b:IsA("Model") then
                return eddce8b.PrimaryPart or eddce8b:FindFirstChildWhichIsA("BasePart")
            end;
            return nil
        end;
        local function c7ffc(aa8b32e)
            local fbcc54 = de3201(aa8b32e);
            if fbcc54 then
                return fbcc54.Position
            end;
            local e4626a5 = aa8b32e.Parent;
            if e4626a5 and e4626a5:IsA("Attachment") then
                return e4626a5.WorldPosition
            end;
            return nil
        end;
        local function a2d24a(e2574ba2e6)
            local b359bae = de3201(e2574ba2e6);
            local b04fff24b = b359bae and b359bae.Name or "";
            local ed4197a670 = e2574ba2e6.Parent;
            if ed4197a670 and ed4197a670:IsA("Model") then
                b04fff24b = b04fff24b .. " " .. ed4197a670.Name
            end;
            if ed4197a670 and ed4197a670:IsA("Attachment") and ed4197a670.Parent then
                b04fff24b = b04fff24b .. " " .. ed4197a670.Parent.Name
            end;
            if b04fff24b == "" then
                b04fff24b = e2574ba2e6.Name
            end;
            return b04fff24b
        end;
        local function c1f54893()
            if not f92231.prm then
                return
            end;
            local ce04ba9535 = false;
            for deb37, fbaad in ipairs(eb2069) do
                if string.sub(fbaad[1], 1, 3) == "prm" and fabbd5[deb37] then
                    ce04ba9535 = true;
                    break
                end
            end;
            if not ce04ba9535 then
                return
            end;
            pcall(function()
                local da34aa4867, d6844 = d1ed85();
                if not d6844 then
                    return
                end;
                local c9b33, aae95c1 = nil, 80;
                for e6e7c6306, d24f76 in ipairs(f6ce868df()) do
                    if d24f76:IsA("ProximityPrompt") and d24f76.Enabled then
                        local d5376 = c7ffc(d24f76);
                        if d5376 and not(e562b5d[d24f76] and os.clock() - e562b5d[d24f76] < 0.6) then
                            local c158f3d31 =(d5376 - d6844.Position).Magnitude;
                            if c158f3d31 < aae95c1 then
                                local de07584 = a2d24a(d24f76);
                                for d6d0e, bfc28078 in ipairs(eb2069) do
                                    if string.sub(bfc28078[1], 1, 3) == "prm" and fabbd5[d6d0e] and fb807d7f8(de07584, bfc28078[3]) then
                                        c9b33, aae95c1 = d24f76, c158f3d31;
                                        break
                                    end
                                end
                            end
                        end
                    end
                end;
                if c9b33 then
                    e562b5d[c9b33] = os.clock();
                    local d2991a7 = tonumber(c9b33.HoldDuration) or 0;
                    c9b33:InputHoldBegin();
                    task.delay(math.max(0.12, d2991a7 + 0.08), function() pcall(function() c9b33:InputHoldEnd()
                        end)
                    end)
                end
            end)
        end;
        local function c0d00f()
            if not f92231.clk then
                return
            end;
            local c90a7 = false;
            for ec56738cd, e3e1a in ipairs(eb2069) do
                if e3e1a[1] == "clk" and fabbd5[ec56738cd] then
                    c90a7 = true;
                    break
                end
            end;
            if not c90a7 then
                return
            end;
            pcall(function()
                local c5a906082, f0da98454 = d1ed85();
                if not f0da98454 then
                    return
                end;
                for ec553c7e8, f27c18f in ipairs(f6ce868df()) do
                    if f27c18f:IsA("ClickDetector") then
                        local a4ab6 = f27c18f.Parent;
                        if a4ab6 and a4ab6:IsA("BasePart") then
                            for a66d8981, f0c27d4a0c in ipairs(eb2069) do
                                if f0c27d4a0c[1] == "clk" and fabbd5[a66d8981] then
                                    if fb807d7f8(a4ab6.Name, f0c27d4a0c[3]) then
                                        pcall(function()
                                            if type(fireclickdetector) == "function" then
                                                fireclickdetector(f27c18f)
                                            end
                                        end)
                                    end
                                end
                            end
                        end
                    end
                end
            end)
        end;
        local function ff07cae() pcall(function()
                local da338b1c = f5e73d7166:FindFirstChildOfClass("PlayerGui");
                if not da338b1c then
                    return
                end;
                for d8e256, ac3c9 in ipairs(da338b1c:GetDescendants()) do
                    if ac3c9.Name == "Arrow" then
                        local d4f301 = ac3c9.Parent;
                        local e467777 = d4f301 and d4f301:FindFirstChild("Medium");
                        if e467777 then
                            local d428dbbab0 = d4f301:FindFirstChild("TextButton") or d4f301:FindFirstChildWhichIsA("TextButton");
                            local d3144 = math.abs((e467777.Rotation - ac3c9.Rotation + 180) % 360 - 180);
                            if d428dbbab0 and d3144 <= 26 then
                                c53fc(d428dbbab0)
                            end
                        end
                    end
                end
            end)
        end;
        local function eeeb5(f31bca) d0f11(3, function() f5e73d7166:RequestStreamAroundAsync(f31bca, 5)
            end)
        end;
        local function de3ac65ffe(c6c1a29fe) task.spawn(function()
                local b7cb4, c80c2, c76bd86e = d1ed85();
                if not c80c2 or not c76bd86e then
                    return
                end;
                local a495d62, a5379 = pcall(function()
                    local fdf8a1c = game:GetService("PathfindingService");
                    local c3f2992e2a = fdf8a1c:CreatePath({AgentRadius = 2, AgentHeight = 5, AgentCanJump = true, AgentJumpHeight = 7, AgentMaxSlope = 45});
                    c3f2992e2a:ComputeAsync(c76bd86e.Position, c6c1a29fe);
                    return c3f2992e2a
                end);
                if a495d62 and a5379 and a5379.Status == Enum.PathStatus.Success then
                    for e57e3461a, be3ddc097 in ipairs(a5379:GetWaypoints()) do
                        if not c76bd86e.Parent or not c80c2.Parent then
                            break
                        end;
                        c80c2:MoveTo(be3ddc097.Position);
                        if be3ddc097.Action == Enum.PathWaypointAction.Jump then
                            c80c2.Jump = true
                        end;
                        local e5bc25143 = os.clock();
                        while os.clock() - e5bc25143 < 1.2 do
                            if not c76bd86e.Parent or(c76bd86e.Position - be3ddc097.Position).Magnitude < 4 then
                                break
                            end;
                            task.wait(0.1)
                        end
                    end;
                    if c76bd86e.Parent then
                        c80c2:MoveTo(c6c1a29fe)
                    end
                else
                    c80c2:MoveTo(c6c1a29fe)
                end
            end)
        end;
        local function f56846897(e92edd) ac862e7dd3 = e92edd;
            if ed998562 then
                ed998562.Enabled = e92edd
            end
        end;
        local function e928f3a() pcall(function() ed998562 = Instance.new("ScreenGui");
                ed998562.Name = "NFKitHud";
                ed998562.ResetOnSpawn = false;
                ed998562.IgnoreGuiInset = true;
                ed998562.Parent =(type(gethui) == "function" and gethui()) or game:GetService("CoreGui");
                aab78 = Instance.new("TextLabel");
                aab78.Size = UDim2.new(0, 240, 0, 22);
                aab78.Position = UDim2.new(0, 10, 1, - 32);
                aab78.BackgroundColor3 = Color3.fromRGB(10, 16, 26);
                aab78.BackgroundTransparency = 0.35;
                aab78.BorderSizePixel = 0;
                aab78.Font = Enum.Font.Code;
                aab78.TextSize = 13;
                aab78.TextColor3 = Color3.fromRGB(120, 210, 255);
                aab78.TextXAlignment = Enum.TextXAlignment.Left;
                aab78.Text = "NF | FPS -- | 内存 -- | 报错 0";
                aab78.Parent = ed998562;
                ed998562.Enabled = ac862e7dd3
            end)
        end;
        local function f73e64() f92231.prm =(type(fireproximityprompt) == "function") or(type(getconnections) == "function");
            f92231.clk =(type(getconnections) == "function");
            f92231.btn =(type(firesignal) == "function") or(type(getconnections) == "function");
            if not d9f6e then
                d9f6e = true;
                local df9f7e = {};
                if not f92231.clk then
                    table.insert(df9f7e, "自动点按钮")
                end;
                if not f92231.prm then
                    table.insert(df9f7e, "自动对话抓取")
                end;
                if not f92231.btn then
                    table.insert(df9f7e, "自动按界面键")
                end;
                if # df9f7e > 0 then
                    f415b500("当前执行器缺能力，已自动跳过：" .. table.concat(df9f7e, "、"), 8)
                end
            end
        end;
        local function f81fbabff() d2c86da = true;
            c0009535 = 70;
            c8e63f9 = 220;
            pcall(a12039d)
        end;
        local function dea43() c0009535 = 140;
            c8e63f9 = 420
        end;
        local function b4a16b3()
            local cf12f66298, a5a3d5f9 = pcall(function()
                return game:HttpGet("https://games.roblox.com/v1/games/" .. tostring(game.PlaceId) .. "/servers/Public?sortOrder=Asc&limit=100")
            end);
            local ef1202 = {};
            if cf12f66298 and type(a5a3d5f9) == "string" then
                local c245bf4, c475e = pcall(function()
                    return game:GetService("HttpService"):JSONDecode(a5a3d5f9)
                end);
                if c245bf4 and type(c475e) == "table" and type(c475e.data) == "table" then
                    for fd11a10, ec23e in ipairs(c475e.data) do
                        if type(ec23e) == "table" and ec23e.id and ec23e.playing and ec23e.maxPlayers and ec23e.playing < ec23e.maxPlayers - 2 then
                            table.insert(ef1202, ec23e)
                        end
                    end
                end
            end;
            if # ef1202 > 0 then
                table.sort(ef1202, function(f9d01, f697d698)
                    return(f9d01.playing or 0) <(f697d698.playing or 0)
                end);
                pcall(function() game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, ef1202[1].id, f5e73d7166)
                end);
                return
            end;
            pcall(function() game:GetService("TeleportService"):Teleport(game.PlaceId, f5e73d7166)
            end)
        end;
        local function e18f6(d3b34)
            local e89f64946e = game:GetService("ReplicatedStorage");
            local b47f95f = string.split(tostring(d3b34), ".");
            for f4541b8aa, c2798e697 in ipairs(b47f95f) do
                if not e89f64946e then
                    return nil
                end;
                e89f64946e = e89f64946e:FindFirstChild(c2798e697)
            end;
            return e89f64946e
        end;
        local function ac09b8851()
            local fe47249, ad9e81b = d1ed85();
            if not ad9e81b then
                return
            end;
            local ec3d6, bb68faaeb = nil, 400;
            local e289b4070 = 0;
            for bc1f2, d057e7 in ipairs(workspace:GetDescendants()) do
                e289b4070 = e289b4070 + 1;
                if e289b4070 > 2600 then
                    break
                end;
                if d057e7:IsA("Model") and(d057e7:FindFirstChildOfClass("VehicleSeat") or fb807d7f8(d057e7.Name, {"car", "vehicle", "truck", "bike", "boat"}))
                    then
                    local fa17e0 = d057e7.PrimaryPart or d057e7:FindFirstChildWhichIsA("BasePart");
                    if fa17e0 then
                        local cf628bb =(fa17e0.Position - ad9e81b.Position).Magnitude;
                        if cf628bb < bb68faaeb then
                            ec3d6, bb68faaeb = d057e7, cf628bb
                        end
                    end
                end
            end;
            if ec3d6 then
                local a8e11bdc = ad9e81b.CFrame * CFrame.new(0, 1, - 14);
                pcall(function() ec3d6:PivotTo(a8e11bdc)
                end)
            end
        end;
        local function ec0d7(fb9ab3)
            local ad75c762 = {f5e73d7166.Character, f5e73d7166:FindFirstChildOfClass("Backpack")};
            for f80c8a8, ef1f0a86 in ipairs(ad75c762) do
                if ef1f0a86 then
                    for b4151, de46bce in ipairs(ef1f0a86:GetChildren()) do
                        if de46bce:IsA("Tool") then
                            for a33c5f9e6, b81fcda in ipairs(de46bce:GetDescendants()) do
                                pcall(function()
                                    if b81fcda:IsA("NumberValue") then
                                        local c9c24f = string.lower(b81fcda.Name);
                                        if fb9ab3 == "dmg" then
                                            if string.find(c9c24f, "damage", 1, true) or string.find(c9c24f, "dmg", 1, true) then
                                                b81fcda.Value = 9999
                                            end
                                        elseif string.find(c9c24f, "firerate", 1, true) or string.find(c9c24f, "cooldown", 1, true) or string.find(c9c24f,
                                            "rate", 1, true) or string.find(c9c24f, "reload", 1, true) then
                                            b81fcda.Value = 0.01
                                        end
                                    end
                                end)
                            end
                        end
                    end
                end
            end
        end;
        local function bb2b52b()
            local cf7198be4 = f5e73d7166.Character;
            local b642ae2d = cf7198be4 and cf7198be4:FindFirstChildOfClass("Tool");
            if b642ae2d then
                pcall(function() b642ae2d:Activate()
                end)
            end
        end;
        local function eedde9a(e509d)
            local f70ae8f, cab13 = d1ed85();
            if not cab13 then
                return nil
            end;
            local d79a0ca641, cfc88fff9c = nil, e509d;
            for be3febd3, e6f66d in ipairs(f98570d19:GetPlayers()) do
                if e6f66d ~= f5e73d7166 then
                    local ec1d65c = e6f66d.Character;
                    local d394eb739 = ec1d65c and ec1d65c:FindFirstChildOfClass("Humanoid");
                    local d9ab00a59c = ec1d65c and ec1d65c:FindFirstChild("HumanoidRootPart");
                    if d394eb739 and d9ab00a59c and d394eb739.Health > 0 then
                        local ad8e2786d =(d9ab00a59c.Position - cab13.Position).Magnitude;
                        if ad8e2786d < cfc88fff9c then
                            d79a0ca641, cfc88fff9c = d9ab00a59c, ad8e2786d
                        end
                    end
                end
            end;
            return d79a0ca641
        end;
        local function fb96aa3cce()
            local c050774a, dab9a6 = d1ed85();
            if not dab9a6 then
                return
            end;
            local c03700a = eedde9a(32);
            if not c03700a then
                return
            end;
            pcall(function() dab9a6.CFrame = CFrame.new(dab9a6.Position, Vector3.new(c03700a.Position.X, dab9a6.Position.Y, c03700a.Position.Z))
            end);
            pcall(bb2b52b);
            if d9157f6f then
                pcall(function() d9157f6f:SendMouseButtonEvent(0, 0, 0, true, game, 1);
                    d9157f6f:SendMouseButtonEvent(0, 0, 0, false, game, 1)
                end)
            end
        end;
        local function b1fa0()
            local b77f45, da726db = d1ed85();
            if not da726db then
                return
            end;
            local b160bd24d = eedde9a(26);
            if not b160bd24d then
                return
            end;
            pcall(function()
                if b1a8976d4 then
                    da726db.CFrame = b1a8976d4
                else
                    da726db.CFrame = da726db.CFrame + Vector3.new(math.random(- 80, 80), 6, math.random(- 80, 80))
                end;
                da726db.AssemblyLinearVelocity = Vector3.zero
            end)
        end;
        local function c4bce8a() pcall(function()
                local dbc24c97dd = f5e73d7166:FindFirstChildOfClass("PlayerGui");
                if not dbc24c97dd then
                    return
                end;
                if os.clock() - cb62a6.t > 1.2 or # cb62a6.list == 0 then
                    cb62a6.t = os.clock();
                    local f53defb5e = {};
                    local be37b11 = 0;
                    for fc03ff16, c2fae7f3b7 in ipairs(dbc24c97dd:GetDescendants()) do
                        be37b11 = be37b11 + 1;
                        if be37b11 > 1600 then
                            break
                        end;
                        f53defb5e[# f53defb5e + 1] = c2fae7f3b7
                    end;
                    cb62a6.list = f53defb5e
                end;
                for afb1cc, fc9ea6ab in ipairs(cb62a6.list) do
                    if(fc9ea6ab:IsA("TextLabel") or fc9ea6ab:IsA("TextButton")) and af7368(fc9ea6ab) then
                        local b8ac678d0, c3a9b0 = pcall(function()
                            return fc9ea6ab.Text
                        end);
                        if b8ac678d0 and type(c3a9b0) == "string" and string.find(c3a9b0, "+20", 1, true) then
                            c53fc(fc9ea6ab);
                            return
                        end
                    end
                end
            end)
        end;
        local function ff87935() pcall(function()
                local f789e6 = f5e73d7166:FindFirstChildOfClass("Backpack");
                local b4a21ff, fde30c5b = nil, - 1;
                if f789e6 then
                    for a43cf, a80b202 in ipairs(f789e6:GetChildren()) do
                        if a80b202:IsA("Tool") then
                            local fed593a3 = tonumber(string.match(a80b202.Name, "%d+")) or 0;
                            if fed593a3 > fde30c5b then
                                b4a21ff, fde30c5b = a80b202, fed593a3
                            end
                        end
                    end
                end;
                local ddc938c8c = d1ed85();
                if b4a21ff and ddc938c8c then
                    ddc938c8c:EquipTool(b4a21ff)
                end
            end)
        end;
        local function da92d7()
            if not ee06907c4() then
                return
            end;
            pcall(function()
                local ea6e34, b4cafaa4 = d1ed85();
                if not b4cafaa4 then
                    return
                end;
                local c6ee8f3, c9540f20b = nil, 90;
                local dce6cb = 0;
                for ee9020c, f7dce65890 in ipairs(workspace:GetDescendants()) do
                    dce6cb = dce6cb + 1;
                    if dce6cb > 2600 then
                        break
                    end;
                    if f7dce65890:IsA("Model") and fb807d7f8(f7dce65890.Name, {"animal", "pet"}) then
                        local bc59daf7cc = f7dce65890.PrimaryPart or f7dce65890:FindFirstChildWhichIsA("BasePart");
                        if bc59daf7cc then
                            local a904f585 =(bc59daf7cc.Position - b4cafaa4.Position).Magnitude;
                            if a904f585 < c9540f20b then
                                c6ee8f3, c9540f20b = bc59daf7cc, a904f585
                            end
                        end
                    end
                end;
                if c6ee8f3 then
                    b4cafaa4.CFrame = CFrame.new(c6ee8f3.Position + Vector3.new(0, 3, 5))
                end
            end);
            pcall(bb2b52b)
        end;
        local function a19ce()
            if not ee06907c4() then
                return
            end;
            pcall(function()
                local ce51f886 = {"rainbow", "ruby", "emerald", "diamond", "gold"};
                local bda9f5cd, a5a9e = d1ed85();
                if not a5a9e then
                    return
                end;
                local daf7c3ec, fc4c0 = nil, 99;
                local fad4bbdc6c = 0;
                for cb335a97d2, c5d121 in ipairs(workspace:GetDescendants()) do
                    fad4bbdc6c = fad4bbdc6c + 1;
                    if fad4bbdc6c > 2600 then
                        break
                    end;
                    if c5d121:IsA("Model") then
                        local a089b723 = string.lower(c5d121.Name);
                        for a19127, ca03ae in ipairs(ce51f886) do
                            if string.find(a089b723, ca03ae, 1, true) then
                                local f351ddb = c5d121.PrimaryPart or c5d121:FindFirstChildWhichIsA("BasePart");
                                if f351ddb and a19127 < fc4c0 then
                                    daf7c3ec, fc4c0 = f351ddb, a19127
                                end;
                                break
                            end
                        end
                    end
                end;
                if daf7c3ec then
                    eeeb5(daf7c3ec.Position);
                    a5a9e.CFrame = CFrame.new(daf7c3ec.Position + Vector3.new(0, 3, 3))
                end
            end)
        end;
        local function c7e3b98() pcall(function()
                local abbea1a = {"rainbow", "ruby", "emerald", "diamond", "gold"};
                local c4ce4fdd81, c63ee759 = d1ed85();
                if not c63ee759 then
                    return
                end;
                local e22e5d = {};
                local a22b7 = 0;
                for b2fe1c, d248e4d9 in ipairs(workspace:GetDescendants()) do
                    a22b7 = a22b7 + 1;
                    if a22b7 > 2600 then
                        break
                    end;
                    if d248e4d9:IsA("Model") then
                        local f80e6 = string.lower(d248e4d9.Name);
                        for c088c, fc583cdbb in ipairs(abbea1a) do
                            if string.find(f80e6, fc583cdbb, 1, true) then
                                local fd418eda6e = d248e4d9.PrimaryPart or d248e4d9:FindFirstChildWhichIsA("BasePart");
                                if fd418eda6e then
                                    local f58d6e3f =(fd418eda6e.Position - c63ee759.Position).Magnitude;
                                    table.insert(e22e5d, string.format("%s %dm", string.sub(d248e4d9.Name, 1, 14), math.floor(f58d6e3f)))
                                end;
                                break
                            end
                        end
                    end
                end;
                if # e22e5d == 0 then
                    f415b500("附近没扫到稀有动物", 4)
                else
                    f415b500(table.concat(e22e5d, " | ", 1, math.min(# e22e5d, 4)), 6)
                end
            end)
        end;
        local function b4438dc() pcall(function()
                local d429369cc = 0;
                local a9f3269fc7 = 0;
                for d35b3e, c2e35bdb50 in ipairs(workspace:GetDescendants()) do
                    a9f3269fc7 = a9f3269fc7 + 1;
                    if a9f3269fc7 > 2600 then
                        break
                    end;
                    if c2e35bdb50:IsA("Model") and fb807d7f8(c2e35bdb50.Name, {"animal", "pet"}) then
                        d429369cc = d429369cc + 1
                    end
                end;
                f415b500("当前地图动物模型：" .. d429369cc .. " 个", 4)
            end)
        end;
        local function af271c() pcall(function()
                local b53c153 = {};
                local a5205ca8 = f5e73d7166:FindFirstChild("leaderstats");
                if a5205ca8 then
                    for d61e5, ec71b8bb77 in ipairs(a5205ca8:GetChildren()) do
                        if ec71b8bb77:IsA("ValueBase") then
                            table.insert(b53c153, ec71b8bb77.Name .. "=" .. tostring(ec71b8bb77.Value))
                        end
                    end
                end;
                for bd6ead78b, a78ab in ipairs(f5e73d7166:GetChildren()) do
                    if a78ab:IsA("ValueBase") and # b53c153 < 8 then
                        table.insert(b53c153, a78ab.Name .. "=" .. tostring(a78ab.Value))
                    end
                end;
                f415b500(# b53c153 > 0 and table.concat(b53c153, "  ") or "没读到数据（这游戏可能没有 leaderstats）", 6)
            end)
        end;
        local function afc7997() pcall(function()
                local e3d5c, c4bb5 = 0, 0;
                local a24c25a60 = 0;
                for ae7ac898db, b917b89 in ipairs(workspace:GetDescendants()) do
                    a24c25a60 = a24c25a60 + 1;
                    if a24c25a60 > 2600 then
                        break
                    end;
                    if b917b89:IsA("Model") and fb807d7f8(b917b89.Name, {"zone", "area", "portal", "gate"}) then
                        e3d5c = e3d5c + 1;
                        local b774676 = b917b89.PrimaryPart or b917b89:FindFirstChildWhichIsA("BasePart");
                        if b774676 then
                            c4bb5 = math.max(c4bb5, math.floor(b774676.Position.Z))
                        end
                    end
                end;
                f415b500("区域物件 " .. e3d5c .. " 个，最远 Z=" .. c4bb5, 5)
            end)
        end;
        local function c19d5c3(d577d) pcall(function()
                for e9f7387801, cad6960a53 in ipairs(workspace:GetDescendants()) do
                    if cad6960a53:IsA("Model") and fb807d7f8(cad6960a53.Name, {"animal", "pet"}) then
                        local b7d4334d = cad6960a53:FindFirstChild("NFKA");
                        if d577d and not b7d4334d then
                            local fa8fe4da84 = Instance.new("BillboardGui");
                            fa8fe4da84.Name = "NFKA";
                            fa8fe4da84.Size = UDim2.new(0, 130, 0, 26);
                            fa8fe4da84.StudsOffset = Vector3.new(0, 4, 0);
                            fa8fe4da84.AlwaysOnTop = true;
                            fa8fe4da84.Parent = cad6960a53;
                            local d5e5c1d = Instance.new("TextLabel");
                            d5e5c1d.Size = UDim2.new(1, 0, 1, 0);
                            d5e5c1d.BackgroundTransparency = 1;
                            d5e5c1d.Text = cad6960a53.Name;
                            d5e5c1d.TextColor3 = Color3.fromRGB(255, 215, 90);
                            d5e5c1d.TextStrokeTransparency = 0.6;
                            d5e5c1d.TextScaled = true;
                            d5e5c1d.Font = Enum.Font.GothamBold;
                            d5e5c1d.Parent = fa8fe4da84
                        elseif not d577d and b7d4334d then
                            b7d4334d:Destroy()
                        end
                    end
                end
            end)
        end;
        local c1df5 = "NF/cfg_" .. d1903c .. ".txt";
        local function a99d28d() pcall(function()
                if type(writefile) ~= "function" then
                    return
                end;
                local a63909dd = {};
                for ab99e2fb4b = 1, # eb2069 do
                    if fabbd5[ab99e2fb4b] then
                        a63909dd[# a63909dd + 1] = tostring(ab99e2fb4b)
                    end
                end;
                writefile(c1df5, table.concat(a63909dd, ","));
                f415b500("已保存 " .. # a63909dd .. " 个已开启的功能", 4)
            end)
        end;
        local function d8fc1578() pcall(function()
                if type(isfile) ~= "function" or type(readfile) ~= "function" then
                    return
                end;
                if not isfile(c1df5) then
                    f415b500("还没保存过配置", 4);
                    return
                end;
                local cae2298 = tostring(readfile(c1df5));
                local c9ae1980ca = 0;
                for e01edd in string.gmatch(cae2298, "%d+") do
                    local c69d1274fd = tonumber(e01edd);
                    if c69d1274fd and eb2069[c69d1274fd] then
                        fabbd5[c69d1274fd] = true;
                        c9ae1980ca = c9ae1980ca + 1
                    end
                end;
                f415b500("已载入 " .. c9ae1980ca .. " 项（功能已生效，界面勾选可能不同步）", 5)
            end)
        end;
        local function bb52d0() pcall(function()
                if type(isfile) ~= "function" then
                    return
                end;
                local d7c4667 = "NF/dex_" .. d1903c .. ".txt";
                local d4dcaf529b, db5e06 = {}, {};
                if isfile(d7c4667) then
                    for bff5f9e3f in string.gmatch(tostring(readfile(d7c4667)), "[^\r\n]+") do
                        if bff5f9e3f ~= "" and not db5e06[bff5f9e3f] then
                            db5e06[bff5f9e3f] = true;
                            d4dcaf529b[# d4dcaf529b + 1] = bff5f9e3f
                        end
                    end
                end;
                local ad1a4c, db2ef = 0, 0;
                for b76125ab0e, d62fc900 in ipairs(workspace:GetDescendants()) do
                    db2ef = db2ef + 1;
                    if db2ef > 2600 then
                        break
                    end;
                    if d62fc900:IsA("Model") and fb807d7f8(d62fc900.Name, {"animal", "pet", "egg"}) and not db5e06[d62fc900.Name] then
                        db5e06[d62fc900.Name] = true;
                        d4dcaf529b[# d4dcaf529b + 1] = d62fc900.Name;
                        ad1a4c = ad1a4c + 1
                    end
                end;
                if ad1a4c > 0 and type(writefile) == "function" then
                    pcall(function() writefile(d7c4667, table.concat(d4dcaf529b, string.char(10)))
                    end)
                end;
                f415b500("图鉴已记录 " .. # d4dcaf529b .. " 种（本次新增 " .. ad1a4c .. "）", 5)
            end)
        end;
        local function fb583e755b() pcall(function()
                local e560d = nfnGet("https://xiaodaili.top/nfapi/api/v1/update");
                local aed6e5 = game:GetService("HttpService"):JSONDecode(e560d);
                if not(aed6e5 and aed6e5.items) then
                    return
                end;
                local a4193ecd = {};
                for bf2e6871c = 1, math.min(# aed6e5.items, 10) do
                    a4193ecd[bf2e6871c] = bf2e6871c .. ". " .. tostring(aed6e5.items[bf2e6871c])
                end;
                f415b500("更新内容（" .. tostring(aed6e5.ver) .. "）：" .. table.concat(a4193ecd, "   "), 14)
            end)
        end;
        local function b743995() pcall(function()
                local bd6b0bb, cf421 = d1ed85();
                if not cf421 then
                    return
                end;
                for f580735b, c7dacb1577 in ipairs(f98570d19:GetPlayers()) do
                    if c7dacb1577 ~= f5e73d7166 then
                        local bf8f04cc5 = c7dacb1577.Character and c7dacb1577.Character:FindFirstChild("HumanoidRootPart");
                        if bf8f04cc5 and(bf8f04cc5.Position - cf421.Position).Magnitude < 22 then
                            f415b500("有人靠近：" .. tostring(c7dacb1577.Name), 3);
                            return
                        end
                    end
                end
            end)
        end;
        local function d62f0669() pcall(function()
                local cf152789b7 = game:GetService("TextChatService");
                local d2583c9a6 = cf152789b7:FindFirstChild("TextChannels");
                local b414963703 = d2583c9a6 and d2583c9a6:FindFirstChild("RBXGeneral");
                if b414963703 then
                    b414963703:SendAsync("Selling rare pets, dm me")
                end
            end)
        end;
        local function ea718b76(ecb50f683)
            if ecb50f683 and not bf2c927ad then
                pcall(function() bf2c927ad = Instance.new("ScreenGui");
                    bf2c927ad.Name = "NFKitFps";
                    bf2c927ad.ResetOnSpawn = false;
                    bf2c927ad.Parent =(type(gethui) == "function" and gethui()) or game:GetService("CoreGui");
                    c4aab785a = Instance.new("TextLabel");
                    c4aab785a.Size = UDim2.new(0, 150, 0, 24);
                    c4aab785a.Position = UDim2.new(0, 8, 0, 8);
                    c4aab785a.BackgroundColor3 = Color3.fromRGB(11, 20, 33);
                    c4aab785a.BackgroundTransparency = 0.3;
                    c4aab785a.TextColor3 = Color3.fromRGB(140, 230, 255);
                    c4aab785a.TextSize = 12;
                    c4aab785a.Font = Enum.Font.Code;
                    c4aab785a.Text = "FPS --";
                    c4aab785a.Parent = bf2c927ad;
                    local deb96bc = Instance.new("UICorner");
                    deb96bc.CornerRadius = UDim.new(0, 6);
                    deb96bc.Parent = c4aab785a;
                    e878e6452 = game:GetService("RunService").Heartbeat:Connect(function(fd0561af) d5baa = d5baa + 1;
                        baa436b986 = baa436b986 + fd0561af;
                        if baa436b986 >= 0.5 then
                            e26aad3 = math.floor(d5baa / baa436b986);
                            d5baa, baa436b986 = 0, 0
                        end
                    end)
                end);
                task.spawn(function()
                    while bf2c927ad and c4aab785a do
                        task.wait(0.5);
                        pcall(function()
                            local d7079f5578 = game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValueString();
                            c4aab785a.Text = string.format("FPS %d   %s", e26aad3, tostring(d7079f5578))
                        end)
                    end
                end)
            elseif not ecb50f683 and bf2c927ad then
                pcall(function()
                    if e878e6452 then
                        e878e6452:Disconnect();
                        e878e6452 = nil
                    end
                end);
                bf2c927ad:Destroy();
                bf2c927ad = nil;
                c4aab785a = nil
            end
        end;
        local function cd3e8bd() pcall(function()
                if cf060c1c then
                    return
                end;
                cf060c1c = Instance.new("ScreenGui");
                cf060c1c.Name = "NFKitBall";
                cf060c1c.ResetOnSpawn = false;
                cf060c1c.Parent =(type(gethui) == "function" and gethui()) or game:GetService("CoreGui");
                local e8f2bc8 = Instance.new("TextButton");
                e8f2bc8.Size = UDim2.new(0, 44, 0, 44);
                e8f2bc8.Position = UDim2.new(1, - 56, 0.5, 0);
                e8f2bc8.BackgroundColor3 = Color3.fromRGB(25, 60, 95);
                e8f2bc8.Text = "NF";
                e8f2bc8.TextColor3 = Color3.fromRGB(150, 230, 255);
                e8f2bc8.TextSize = 14;
                e8f2bc8.Font = Enum.Font.GothamBold;
                e8f2bc8.Parent = cf060c1c;
                local c9aa0 = Instance.new("UICorner");
                c9aa0.CornerRadius = UDim.new(1, 0);
                c9aa0.Parent = e8f2bc8;
                local d15bcd38 = Instance.new("Frame");
                d15bcd38.Size = UDim2.new(0, 112, 0, 164);
                d15bcd38.Position = UDim2.new(1, - 124, 0.5, - 82);
                d15bcd38.BackgroundColor3 = Color3.fromRGB(11, 20, 33);
                d15bcd38.BackgroundTransparency = 0.2;
                d15bcd38.Visible = false;
                d15bcd38.Parent = cf060c1c;
                local b7d30177b0 = Instance.new("UICorner");
                b7d30177b0.CornerRadius = UDim.new(0, 10);
                b7d30177b0.Parent = d15bcd38;
                local d693af441 = Instance.new("UIListLayout");
                d693af441.Padding = UDim.new(0, 4);
                d693af441.Parent = d15bcd38;
                local e827e12 = {{"加速", function()
                    local a7801b692 = d1ed85();
                    if a7801b692 then
                        a7801b692.WalkSpeed = 60
                    end
                end}, {"跳高", function()
                    local e7608c72a1 = d1ed85();
                    if e7608c72a1 then
                        e7608c72a1.UseJumpPower = true;
                        e7608c72a1.JumpPower = 120
                    end
                end}, {"回满", function()
                    local ec6dda16 = d1ed85();
                    if ec6dda16 then
                        ec6dda16.Health = ec6dda16.MaxHealth
                    end
                end}, {"还原", function()
                    local ba7fc = d1ed85();
                    if ba7fc then
                        ba7fc.WalkSpeed = 16;
                        ba7fc.JumpPower = 50
                    end
                end}};
                for cd9a27, e17896d8 in ipairs(e827e12) do
                    local ef8fb = Instance.new("TextButton");
                    ef8fb.Size = UDim2.new(1, 0, 0, 30);
                    ef8fb.BackgroundColor3 = Color3.fromRGB(22, 40, 62);
                    ef8fb.Text = e17896d8[1];
                    ef8fb.TextColor3 = Color3.fromRGB(180, 225, 250);
                    ef8fb.TextSize = 12;
                    ef8fb.Font = Enum.Font.Gotham;
                    ef8fb.Parent = d15bcd38;
                    local b3473 = Instance.new("UICorner");
                    b3473.CornerRadius = UDim.new(0, 6);
                    b3473.Parent = ef8fb;
                    ef8fb.MouseButton1Click:Connect(function() pcall(e17896d8[2])
                    end)
                end;
                e8f2bc8.MouseButton1Click:Connect(function() d15bcd38.Visible = not d15bcd38.Visible
                end)
            end)
        end;
        local function a11e7cc7a() pcall(function()
                if os.time() - ecfc36497 < 60 then
                    return
                end;
                ecfc36497 = os.time();
                local e0829eda = game:GetService("Lighting");
                local b42cef = tonumber(e0829eda.ClockTime) or 12;
                if b42cef >= 18 or b42cef < 6 then
                    f415b500("现在是游戏内夜晚，稀有蛋容易在这个时段刷", 5)
                end
            end)
        end;
        local function f878b6bad()
            if not c1ed9b472f or not bb0b4559c then
                return
            end;
            pcall(function()
                local ebe264cd9, cec95ca = d1ed85();
                if not cec95ca then
                    return
                end;
                local b322aa62 = {};
                for b0abc7448a, b086c7101 in ipairs(f98570d19:GetPlayers()) do
                    if b086c7101 ~= f5e73d7166 then
                        local e1db911 = b086c7101.Character and b086c7101.Character:FindFirstChild("HumanoidRootPart");
                        if e1db911 then
                            local a1d66c2 = e1db911.Position - cec95ca.Position;
                            table.insert(b322aa62, {name = b086c7101.Name, d = a1d66c2.Magnitude, v = a1d66c2})
                        end
                    end
                end;
                table.sort(b322aa62, function(f9533e1, e75c21e95d)
                    return f9533e1.d < e75c21e95d.d
                end);
                local e02bcb8 = {};
                for b94f7 = 1, math.min(6, # b322aa62) do
                    local fdfe0bf = b322aa62[b94f7];
                    local ce06b8e76d = 0;
                    pcall(function() ce06b8e76d = math.deg(math.atan2(fdfe0bf.v.X, fdfe0bf.v.Z))
                    end);
                    table.insert(e02bcb8, string.format("%s  %dm  %d°", string.sub(fdfe0bf.name, 1, 9), math.floor(fdfe0bf.d), math.floor(ce06b8e76d)))
                end;
                bb0b4559c.Text = "附近玩家\n" ..(# e02bcb8 > 0 and table.concat(e02bcb8, "\n") or "没人")
            end)
        end;
        local function c27c95()
            if not a02843cb4 then
                return
            end;
            pcall(function()
                local e76ab, ce29294a5 = nil, 9999;
                for d86cec, e3d308c in ipairs(f98570d19:GetPlayers()) do
                    if e3d308c ~= f5e73d7166 then
                        local c556a4381 = e3d308c.Character;
                        local df681 = c556a4381 and(c556a4381:FindFirstChild("Head") or c556a4381:FindFirstChild("HumanoidRootPart"));
                        if df681 then
                            local f90113ad8 =(df681.Position - f1c2ec.CFrame.Position).Magnitude;
                            if f90113ad8 < ce29294a5 then
                                e76ab, ce29294a5 = df681, f90113ad8
                            end
                        end
                    end
                end;
                if e76ab then
                    f1c2ec.CFrame = CFrame.new(f1c2ec.CFrame.Position, e76ab.Position)
                end
            end)
        end;
        task.spawn(function()
            while true do
                a38ba(fabbd5.padapt and 0.05 or 0.22);
                if fabbd5.power then
                    pcall(c4bce8a)
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(0.1);
                if fabbd5.scan then
                    pcall(function() f1c2ec.CFrame = f1c2ec.CFrame * CFrame.Angles(0, math.rad(5), 0)
                    end)
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(0.5);
                if fabbd5.invis then
                    pcall(function()
                        local df120c96d = f5e73d7166.Character;
                        if df120c96d then
                            for cb50b9ec0, c9d5d7 in ipairs(df120c96d:GetDescendants()) do
                                if c9d5d7:IsA("BasePart") and c9d5d7.Name ~= "HumanoidRootPart" then
                                    c9d5d7.Transparency = 1
                                end
                            end
                        end
                    end)
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(20);
                if fabbd5.afk then
                    pcall(function()
                        local c34d86 = d1ed85();
                        if c34d86 then
                            c34d86:ChangeState(Enum.HumanoidStateType.Jumping)
                        end
                    end)
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(2.5);
                if fabbd5.anm then
                    pcall(c19d5c3, true)
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(1.2);
                if fabbd5.alert then
                    pcall(b743995)
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(25);
                if fabbd5.chat then
                    pcall(d62f0669)
                end;
                if fabbd5.shout and not fabbd5.chat then
                    pcall(d62f0669)
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(30);
                if fabbd5.nomad then
                    pcall(a11e7cc7a)
                end
            end
        end);
        local b4dfc157 = - 1;
        task.spawn(function()
            while true do
                task.wait(30);
                if fabbd5.follow and fabbd5.followKws then
                    pcall(function()
                        local c81806, b22447 = d1ed85();
                        if c81806 and b22447 then
                            local c6a0b04 = e80200d(fabbd5.followKws);
                            if c6a0b04 then
                                c81806:MoveTo(c6a0b04.Position)
                            end
                        end
                    end)
                end;
                if fabbd5.luck then
                    local f355b7873 = math.floor(os.time() / 900);
                    if f355b7873 ~= b4dfc157 then
                        b4dfc157 = f355b7873;
                        pcall(function() f415b500("幸运小时窗口：接下来约 3 分钟双倍运气", 5)
                        end)
                    end
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(0.08);
                if fabbd5.atk then
                    pcall(bb2b52b)
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(0.6);
                if fabbd5.dmg then
                    pcall(ec0d7, "dmg")
                end;
                if fabbd5.rate then
                    pcall(ec0d7, "rate")
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(0.25);
                local a3781271fd, dd24dd601 = d1ed85();
                if fabbd5.noc and a3781271fd and dd24dd601 then
                    pcall(function()
                        for a3c0ff44b, b6f540ef in ipairs(f5e73d7166.Character:GetDescendants()) do
                            if b6f540ef:IsA("BasePart") then
                                b6f540ef.CanCollide = false
                            end
                        end
                    end)
                end;
                if fabbd5.god and a3781271fd then
                    pcall(function() a3781271fd.Health = a3781271fd.MaxHealth
                    end)
                end;
                if e490826 and os.clock() - d1b0754eae > 20 then
                    d1b0754eae = os.clock();
                    c8d56d74()
                end;
                if bd97d3 and os.clock() >= c8c5d42135 then
                    c8c5d42135 = os.clock() + math.random(180, 360);
                    task.spawn(e70be6)
                end;
                if fabbd5.slow and a3781271fd then
                    pcall(function() a3781271fd.WalkSpeed = fabbd5.spdVal or 16
                    end)
                end;
                if fabbd5.anti and dd24dd601 then
                    if e6c64fbe33 == nil then
                        e6c64fbe33 = dd24dd601.Position.Y;
                        dde05aeb = dd24dd601.CFrame
                    elseif dd24dd601.Position.Y < e6c64fbe33 - 30 then
                        pcall(function() dd24dd601.CFrame = dde05aeb;
                            dd24dd601.AssemblyLinearVelocity = Vector3.zero
                        end)
                    else
                        e6c64fbe33 = dd24dd601.Position.Y;
                        dde05aeb = dd24dd601.CFrame
                    end
                end;
                if fabbd5.heal and a3781271fd and a3781271fd.Health < a3781271fd.MaxHealth * 0.6 then
                    pcall(function() a3781271fd.Health = a3781271fd.MaxHealth
                    end)
                end;
                if fabbd5.inf and a3781271fd then
                    pcall(function() a3781271fd.UseJumpPower = true;
                        a3781271fd.JumpPower = 999
                    end)
                end;
                if fabbd5.fly and c9d85b and c9d85b.Parent then
                    pcall(function() c9d85b.Velocity = f1c2ec.CFrame.LookVector * 25
                    end)
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(d2c86da and 0.2 or 0.12);
                pcall(c27c95)
            end
        end);
        task.spawn(function()
            while true do
                task.wait(d2c86da and 0.2 or 0.1);
                if fabbd5.aura then
                    pcall(fb96aa3cce)
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(1.2);
                if fabbd5.dodge then
                    pcall(b1fa0)
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(d2c86da and 0.9 or 0.6);
                pcall(f878b6bad)
            end
        end);
        task.spawn(function()
            while true do
                task.wait(d2c86da and 1 or 2.2);
                local a78a9, c3e6f27eb = pcall(c89e70b);
                if not a78a9 then
                    be4e0e = be4e0e + 1;
                    cdf0707c68 = os.clock();
                    if be4e0e >= 3 and not d2c86da then
                        d2c86da = true;
                        pcall(f81fbabff);
                        pcall(function() f415b500("连续报错，已自动切低配稳住", 4)
                        end)
                    end
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(2.5);
                pcall(f251135a7)
            end
        end);
        task.spawn(function()
            while true do
                task.wait(0.6);
                if fabbd5.cosHat or fabbd5.cosTrail or fabbd5.cosGlow or fabbd5.cosRing then
                    pcall(d922487ad)
                end
            end
        end);
        task.spawn(function()
            while true do
                a38ba(d2c86da and 2.4 or 1.4);
                pcall(c1f54893)
            end
        end);
        task.spawn(function()
            while true do
                a38ba(d2c86da and 2.6 or 1.6);
                pcall(c0d00f)
            end
        end);
        task.spawn(function()
            while true do
                a38ba(d2c86da and 2.8 or 1.8);
                pcall(a288c72640)
            end
        end);
        task.spawn(function()
            while true do
                a38ba(fabbd5.qte and 0.06 or 0.18);
                if fabbd5.qte then
                    ff07cae()
                end
            end
        end);
        local function bb60340()
            if not ee06907c4() then
                return
            end;
            local f0d853, e33d2fa7 = d1ed85();
            if not e33d2fa7 then
                return
            end;
            local e6bed98 = {};
            for c522ff, d6f8e34c73 in ipairs(f98570d19:GetPlayers()) do
                if d6f8e34c73 ~= f5e73d7166 then
                    local b84f3b6b = d6f8e34c73.Character and d6f8e34c73.Character:FindFirstChild("HumanoidRootPart");
                    if b84f3b6b then
                        table.insert(e6bed98, b84f3b6b)
                    end
                end
            end;
            if # e6bed98 == 0 then
                e33d2fa7.CFrame = CFrame.new(0, 90, 0);
                return
            end;
            local d7f13 = e6bed98[math.random(1, # e6bed98)];
            eeeb5(d7f13.Position);
            e33d2fa7.CFrame = d7f13.CFrame * CFrame.new(0, 3, 5)
        end;
        local function d918f() pcall(function() game:GetService("TeleportService"):Teleport(game.PlaceId, f5e73d7166)
            end)
        end;
        local function d942e209(dad88c242d) c1ed9b472f = dad88c242d;
            if dad88c242d and not e197bfbb68 then
                e197bfbb68 = Instance.new("ScreenGui");
                e197bfbb68.Name = "NFKitRadar";
                e197bfbb68.ResetOnSpawn = false;
                pcall(function() e197bfbb68.Parent =(type(gethui) == "function" and gethui()) or game:GetService("CoreGui")
                end);
                bb0b4559c = Instance.new("TextLabel");
                bb0b4559c.Size = UDim2.new(0, 200, 0, 140);
                bb0b4559c.Position = UDim2.new(1, - 212, 0, 96);
                bb0b4559c.BackgroundColor3 = Color3.fromRGB(11, 20, 33);
                bb0b4559c.BackgroundTransparency = 0.22;
                bb0b4559c.TextColor3 = Color3.fromRGB(140, 230, 255);
                bb0b4559c.TextSize = 12;
                bb0b4559c.TextXAlignment = Enum.TextXAlignment.Left;
                bb0b4559c.TextYAlignment = Enum.TextYAlignment.Top;
                bb0b4559c.Font = Enum.Font.Code;
                bb0b4559c.Text = "附近玩家";
                bb0b4559c.Parent = e197bfbb68;
                local b4a7a1f5 = Instance.new("UICorner");
                b4a7a1f5.CornerRadius = UDim.new(0, 8);
                b4a7a1f5.Parent = bb0b4559c
            elseif not dad88c242d and e197bfbb68 then
                e197bfbb68:Destroy();
                e197bfbb68 = nil;
                bb0b4559c = nil
            end
        end;
        local function e47f4(f1124, ad76f, bedd7) fabbd5[ad76f] = bedd7;
            fabbd5[f1124[1]] = bedd7;
            if f1124[1] == "follow" then
                fabbd5.followKws = f1124[3]
            end;
            if f1124[1] == "rad" then
                pcall(d942e209, bedd7)
            end;
            if f1124[1] == "fps" then
                pcall(ea718b76, bedd7)
            end;
            if f1124[1] == "aim" then
                a02843cb4 = bedd7
            end;
            if f1124[1] == "pinfo" then
                pcall(dd9f9a7, a8a98(ad76f), bedd7)
            end;
            if f1124[1] == "vis" or f1124[1] == "nm" or f1124[1] == "mon" or f1124[1] == "itm" or f1124[1] == "itm2" or f1124[1] == "itm3" or f1124[1] == "itm4" or f1124[1] == "itm5" then
                pcall(c89e70b)
            end;
            if f1124[1] == "fly" and bedd7 then
                pcall(function()
                    local be98ef, c34f9cfc = d1ed85();
                    if c34f9cfc then
                        c9d85b = Instance.new("BodyVelocity");
                        c9d85b.MaxForce = Vector3.new(1000000000, 1000000000, 1000000000);
                        c9d85b.Velocity = Vector3.zero;
                        c9d85b.Parent = c34f9cfc
                    end
                end)
            end
        end;
        local function ddfe8254(fbccbad, e0c06)
            local f0f3f8 =(c4c805a[fbccbad[1]] == true) or(c4c805a["#" .. tostring(e0c06)] == true);
            if fbccbad[1] == "anti" then
                f0f3f8 = true
            end;
            pcall(function() a2063aa(e0c06):Toggle({Title = fbccbad[2], Value = f0f3f8, Callback = function(b03606c) fabbd5[e0c06] = b03606c;
                    if fbccbad[1] == "dmg" or fbccbad[1] == "rate" or fbccbad[1] == "atk" or fbccbad[1] == "anti" or fbccbad[1] == "slow" or fbccbad[1] == "follow" or fbccbad[1] == "luck" or fbccbad[1] == "power" or fbccbad[1] == "afk" or fbccbad[1] == "scan" or fbccbad[1] == "anm" or fbccbad[1] == "invis" or fbccbad[1] == "infjump" or fbccbad[1] == "alert" or fbccbad[1] == "chat" or fbccbad[1] == "fps" or fbccbad[1] == "nomad" or fbccbad[1] == "aura" or fbccbad[1] == "dodge" or fbccbad[1] == "noc" or fbccbad[1] == "god" or fbccbad[1] == "heal" or fbccbad[1] == "qte" or fbccbad[1] == "fly" then
                        fabbd5[fbccbad[1]] = b03606c
                    end;
                    if fbccbad[1] == "infjump" then
                        fabbd5.inf = b03606c
                    end;
                    if fbccbad[1] == "hitter" or fbccbad[1] == "hitinfo" then
                        fabbd5[fbccbad[1]] = b03606c
                    end;
                    if fbccbad[1] == "follow" then
                        fabbd5.followKws = fbccbad[3]
                    end;
                    if fbccbad[1] == "fps" then
                        pcall(ea718b76, b03606c)
                    end;
                    if fbccbad[1] == "rad" then
                        d942e209(b03606c)
                    end;
                    if fbccbad[1] == "aim" then
                        a02843cb4 = b03606c
                    end;
                    if fbccbad[1] == "noc" and not b03606c then
                        pcall(function()
                            local bac00b0546 = f5e73d7166.Character;
                            if bac00b0546 then
                                for bb753b5fa, f1457827c in ipairs(bac00b0546:GetDescendants()) do
                                    if f1457827c:IsA("BasePart") then
                                        f1457827c.CanCollide = true
                                    end
                                end
                            end
                        end)
                    end;
                    if fbccbad[1] == "night" then
                        local e31fe96 = game:GetService("Lighting");
                        if b03606c then
                            d75e7b17 = {B = e31fe96.Brightness, C = e31fe96.ClockTime, A = e31fe96.Ambient};
                            e31fe96.Brightness = 3;
                            e31fe96.ClockTime = 14;
                            e31fe96.Ambient = Color3.fromRGB(150, 150, 150)
                        elseif d75e7b17 then
                            e31fe96.Brightness = d75e7b17.B;
                            e31fe96.ClockTime = d75e7b17.C;
                            e31fe96.Ambient = d75e7b17.A;
                            d75e7b17 = nil
                        end
                    end;
                    if fbccbad[1] == "fly" then
                        local c644d06c4, ce1622c = d1ed85();
                        if b03606c and ce1622c then
                            if c9d85b then
                                c9d85b:Destroy()
                            end;
                            c9d85b = Instance.new("BodyVelocity");
                            c9d85b.MaxForce = Vector3.new(1000000000, 1000000000, 1000000000);
                            c9d85b.Velocity = Vector3.zero;
                            c9d85b.Parent = ce1622c
                        elseif c9d85b then
                            c9d85b:Destroy();
                            c9d85b = nil
                        end
                    end;
                    if fbccbad[1] == "vis" or fbccbad[1] == "nm" or fbccbad[1] == "mon" or fbccbad[1] == "itm" or fbccbad[1] == "itm2" or fbccbad[1] == "itm3" or fbccbad[1] == "itm4" or fbccbad[1] == "itm5" then
                        c89e70b()
                    end
                end})
            end);
            if f0f3f8 then
                pcall(e47f4, fbccbad, e0c06, true)
            end
        end;
        for bf7c74119a, d2297ad74 in ipairs(eb2069) do
            local fb0d9cb2 = d2297ad74[1];
            if fb0d9cb2 == "spd" then
                pcall(function() a2063aa(bf7c74119a):Slider({Title = d2297ad74[2], Value = 16, Min = 16, Max = 160, Callback = function(b742247) fabbd5.spdVal = b742247;
                        local affca = d1ed85();
                        if affca then
                            affca.WalkSpeed = b742247
                        end
                    end})
                end)
            elseif fb0d9cb2 == "jmp" then
                pcall(function() a2063aa(bf7c74119a):Slider({Title = d2297ad74[2], Value = 50, Min = 30, Max = 200, Callback = function(ca5fbbd8)
                        local eee10 = d1ed85();
                        if eee10 then
                            eee10.UseJumpPower = true;
                            eee10.JumpPower = ca5fbbd8
                        end
                    end})
                end)
            elseif fb0d9cb2 == "tpp" then
                pcall(function() a2063aa(bf7c74119a):Button({Title = d2297ad74[2], Callback = bb60340})
                end)
            elseif fb0d9cb2 == "tps" then
                pcall(function() a2063aa(bf7c74119a):Button({Title = d2297ad74[2], Callback = function()
                        local b076bbc, c84c21 = d1ed85();
                        if c84c21 then
                            c84c21.CFrame = c84c21.CFrame + Vector3.new(0, 130, 0)
                        end
                    end})
                end)
            elseif fb0d9cb2 == "tpo" or fb0d9cb2 == "tpo2" or fb0d9cb2 == "tpo3" or fb0d9cb2 == "tpo4" or fb0d9cb2 == "tpo5" or fb0d9cb2 == "tpo6" or fb0d9cb2 == "tpo7" then
                pcall(function() a2063aa(bf7c74119a):Button({Title = d2297ad74[2], Callback = function()
                        if not ee06907c4() then
                            return
                        end;
                        local bf3e4e41 = e80200d(d2297ad74[3]);
                        local dc721bc5, e0b14 = d1ed85();
                        if bf3e4e41 and e0b14 then
                            eeeb5(bf3e4e41.Position);
                            e0b14.CFrame = CFrame.new(bf3e4e41.Position + Vector3.new(0, 4, 0))
                        end
                    end})
                end)
            elseif fb0d9cb2 == "save" then
                pcall(function() a2063aa(bf7c74119a):Button({Title = "记住当前位置", Callback = function()
                        local c7308e3, f310bf5bad = d1ed85();
                        if f310bf5bad then
                            b1a8976d4 = f310bf5bad.CFrame
                        end
                    end});
                    a2063aa(bf7c74119a):Button({Title = "回到记住的点", Callback = function()
                        local d48d90e, f2fb1074 = d1ed85();
                        if f2fb1074 and b1a8976d4 then
                            f2fb1074.CFrame = b1a8976d4
                        end
                    end})
                end)
            elseif fb0d9cb2 == "stand" then
                pcall(function() a2063aa(bf7c74119a):Button({Title = d2297ad74[2], Callback = function()
                        local ac1082a0eb = f5e73d7166.Character;
                        local c2ac620 = ac1082a0eb and ac1082a0eb:FindFirstChildOfClass("Humanoid");
                        if not c2ac620 then
                            f415b500("没找到角色", 3);
                            return
                        end;
                        c2ac620.PlatformStand = false;
                        pcall(function() c2ac620:ChangeState(Enum.HumanoidStateType.GettingUp)
                        end);
                        pcall(function() c2ac620:SetStateEnabled(Enum.HumanoidStateType.Freefall, true);
                            c2ac620:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false);
                            c2ac620:SetStateEnabled(Enum.HumanoidStateType.Jumping, true);
                            c2ac620:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false);
                            c2ac620:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
                        end);
                        local db4b6b7aa = ac1082a0eb:FindFirstChild("HumanoidRootPart");
                        if db4b6b7aa then
                            for a771be, cb063 in ipairs(db4b6b7aa:GetChildren()) do
                                if cb063:IsA("BallSocketConstraint") or string.find(cb063.Name, "CacheAttachment") then
                                    pcall(function() cb063:Destroy()
                                    end)
                                end
                            end
                        end;
                        for f253936, b7462 in ipairs({"Ragdoll", "Stun", "RotateDisabled", "RagdollWakeupImmunity", "Injured", "Crawling"}) do
                            local fd33fa = ac1082a0eb:FindFirstChild(b7462);
                            if fd33fa then
                                pcall(function() fd33fa:Destroy()
                                end)
                            end
                        end;
                        pcall(function()
                            if ac1082a0eb:GetAttribute("Injured") then
                                ac1082a0eb:SetAttribute("Injured", false)
                            end
                        end);
                        f415b500("已经站起来了", 3)
                    end})
                end)
            elseif fb0d9cb2 == "nocrawl" then
                pcall(function()
                    local b1eeb = false;
                    a2063aa(bf7c74119a):Toggle({Title = d2297ad74[2], Value = false, Callback = function(c1126) b1eeb = c1126;
                        if not c1126 then
                            return
                        end;
                        task.spawn(function()
                            while b1eeb do
                                pcall(function()
                                    local a9d9a106e = f5e73d7166.Character;
                                    local fb6401fb68 = a9d9a106e and a9d9a106e:FindFirstChild("Crawling");
                                    if fb6401fb68 then
                                        fb6401fb68:Destroy()
                                    end
                                end);
                                task.wait(0.4)
                            end
                        end)
                    end})
                end)
            elseif fb0d9cb2 == "redstop" then
                pcall(function()
                    local d8baa68 = false;
                    local fc770263 = "rbxassetid://88400194373338";
                    a2063aa(bf7c74119a):Toggle({Title = d2297ad74[2], Value = false, Callback = function(aa4994e0a) d8baa68 = aa4994e0a;
                        if not aa4994e0a then
                            return
                        end;
                        task.spawn(function()
                            local bda5123fae = nil;
                            while d8baa68 do
                                local a5e9836 = false;
                                pcall(function()
                                    local d9bf2e18d = f5e73d7166:FindFirstChild("PlayerGui");
                                    local ccf125 = d9bf2e18d and d9bf2e18d:FindFirstChild("ImpactFrames");
                                    local adf312 = ccf125 and ccf125:FindFirstChild("TrafficLightEmpty");
                                    a5e9836 = adf312 ~= nil and string.find(tostring(adf312.Image), "88400194373338", 1, true) ~= nil
                                end);
                                local e04db88 = f5e73d7166.Character;
                                local fd24f = e04db88 and e04db88:FindFirstChildOfClass("Humanoid");
                                local f0f51cf2 = e04db88 and e04db88:FindFirstChild("HumanoidRootPart");
                                if a5e9836 and fd24f and f0f51cf2 then
                                    if not bda5123fae then
                                        bda5123fae = {ws = fd24f.WalkSpeed, jp = fd24f.JumpPower}
                                    end;
                                    fd24f.WalkSpeed = 0;
                                    pcall(function() fd24f.JumpPower = 0
                                    end);
                                    pcall(function() f0f51cf2.AssemblyLinearVelocity = Vector3.zero
                                    end);
                                    pcall(function() f0f51cf2.Velocity = Vector3.zero
                                    end)
                                elseif bda5123fae and fd24f then
                                    fd24f.WalkSpeed = bda5123fae.ws;
                                    pcall(function() fd24f.JumpPower = bda5123fae.jp
                                    end);
                                    bda5123fae = nil
                                end;
                                task.wait(0.08)
                            end;
                            if bda5123fae then
                                local d7ebcb6 = f5e73d7166.Character;
                                local a38807335a = d7ebcb6 and d7ebcb6:FindFirstChildOfClass("Humanoid");
                                if a38807335a then
                                    a38807335a.WalkSpeed = bda5123fae.ws;
                                    pcall(function() a38807335a.JumpPower = bda5123fae.jp
                                    end)
                                end
                            end
                        end)
                    end})
                end)
            elseif fb0d9cb2 == "glass" then
                pcall(function()
                    local aa3fb7545 = false;
                    local abfe8 = {};
                    a2063aa(bf7c74119a):Toggle({Title = d2297ad74[2], Value = false, Callback = function(fae5f74c3) aa3fb7545 = fae5f74c3;
                        if not fae5f74c3 then
                            for fef23a5f, f8c39f983 in pairs(abfe8) do
                                pcall(function()
                                    if fef23a5f.Parent then
                                        fef23a5f.Color = f8c39f983
                                    end
                                end)
                            end;
                            abfe8 = {};
                            return
                        end;
                        task.spawn(function()
                            while aa3fb7545 do
                                pcall(function()
                                    local fa394892ba = workspace:FindFirstChild("GlassBridge");
                                    local a810c9 = fa394892ba and fa394892ba:FindFirstChild("GlassHolder");
                                    if a810c9 then
                                        for c2d8ddd, d7be541e in ipairs(a810c9:GetChildren()) do
                                            for ee718f, fd8b11 in ipairs(d7be541e:GetChildren()) do
                                                if fd8b11:IsA("Model") and fd8b11.PrimaryPart then
                                                    local f1ec104 = fd8b11.PrimaryPart:GetAttribute("exploitingisevil") == true;
                                                    local eb64a1c = f1ec104 and Color3.fromRGB(255, 60, 60) or Color3.fromRGB(60, 255, 120);
                                                    for e95402519, bda5f515 in ipairs(fd8b11:GetDescendants()) do
                                                        if bda5f515:IsA("BasePart") then
                                                            if not abfe8[bda5f515] then
                                                                abfe8[bda5f515] = bda5f515.Color
                                                            end;
                                                            bda5f515.Color = eb64a1c;
                                                            bda5f515.Transparency = 0.25
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end);
                                task.wait(1)
                            end
                        end)
                    end})
                end)
            elseif fb0d9cb2 == "bank" then
                pcall(function() a2063aa(bf7c74119a):Button({Title = d2297ad74[2], Callback = function() task.spawn(function()
                            local a5b4e80d0c = workspace:FindFirstChild("Local");
                            a5b4e80d0c = a5b4e80d0c and a5b4e80d0c:FindFirstChild("Gizmos");
                            a5b4e80d0c = a5b4e80d0c and a5b4e80d0c:FindFirstChild("White");
                            local eabec = a5b4e80d0c and a5b4e80d0c:FindFirstChild("MainBankCash");
                            local c2dc7cb1 = eabec and(eabec.PrimaryPart or eabec:FindFirstChildWhichIsA("BasePart", true));
                            if not c2dc7cb1 then
                                f415b500("没找到银行钱堆，可能已经被人拿走了", 4);
                                return
                            end;
                            de3ac65ffe(c2dc7cb1.Position);
                            local d5779d161 = os.clock();
                            while os.clock() - d5779d161 < 20 do
                                local a34e3, f25fe88, c4c15f1bef = d1ed85();
                                if not c4c15f1bef or not c2dc7cb1.Parent then
                                    break
                                end;
                                if(c4c15f1bef.Position - c2dc7cb1.Position).Magnitude < 10 and d9157f6f then
                                    pcall(function() d9157f6f:SendKeyEvent(true, Enum.KeyCode.E, false, game);
                                        task.wait(0.06);
                                        d9157f6f:SendKeyEvent(false, Enum.KeyCode.E, false, game)
                                    end)
                                end;
                                task.wait(0.5)
                            end
                        end)
                    end})
                end)
            elseif fb0d9cb2 == "reg" then
                pcall(function() a2063aa(bf7c74119a):Button({Title = d2297ad74[2], Callback = function() task.spawn(function()
                            local d2282f6685 = workspace:FindFirstChild("Local");
                            d2282f6685 = d2282f6685 and d2282f6685:FindFirstChild("Gizmos");
                            d2282f6685 = d2282f6685 and d2282f6685:FindFirstChild("White");
                            if not d2282f6685 then
                                f415b500("没找到收银机目录", 4);
                                return
                            end;
                            local function ed02eb(ee90e6)
                                if ee90e6:IsA("BasePart") then
                                    return ee90e6
                                end;
                                return ee90e6:FindFirstChildWhichIsA("BasePart", true)
                            end;
                            for a3c1550e = 1, 12 do
                                local d666d86, cef063a6, c14ab = d1ed85();
                                if not c14ab then
                                    break
                                end;
                                local d09bc064, f73f8c53 = nil, math.huge;
                                for c1abe3b8, d777728 in ipairs(d2282f6685:GetChildren()) do
                                    if d777728:GetAttribute("gizmoType") == "Register" then
                                        local a9534a942b = ed02eb(d777728);
                                        if a9534a942b then
                                            local d0a2ce4 =(c14ab.Position - a9534a942b.Position).Magnitude;
                                            if d0a2ce4 < f73f8c53 then
                                                d09bc064, f73f8c53 = a9534a942b, d0a2ce4
                                            end
                                        end
                                    end
                                end;
                                if not d09bc064 then
                                    break
                                end;
                                de3ac65ffe(d09bc064.Position);
                                local a43ac = os.clock();
                                while os.clock() - a43ac < 6 do
                                    local bdd229d, cf0821e5c0, c953c = d1ed85();
                                    if not c953c or not d09bc064.Parent then
                                        break
                                    end;
                                    if(c953c.Position - d09bc064.Position).Magnitude < 10 and d9157f6f then
                                        pcall(function() d9157f6f:SendKeyEvent(true, Enum.KeyCode.E, false, game);
                                            task.wait(0.06);
                                            d9157f6f:SendKeyEvent(false, Enum.KeyCode.E, false, game)
                                        end)
                                    end;
                                    if d09bc064:GetAttribute("gizmoType") ~= "Register" then
                                        break
                                    end;
                                    task.wait(0.5)
                                end
                            end
                        end)
                    end})
                end)
            elseif fb0d9cb2 == "sit" then
                pcall(function()
                    local dc1897a = d2297ad74[3] and d2297ad74[3].p;
                    a2063aa(bf7c74119a):Button({Title = d2297ad74[2], Callback = function()
                        if not ee06907c4() then
                            return
                        end;
                        local b66e6cda, a28e3b2b3 = d1ed85();
                        if a28e3b2b3 and dc1897a then
                            de3ac65ffe(Vector3.new(dc1897a[1], dc1897a[2], dc1897a[3]))
                        end
                    end})
                end)
            elseif fb0d9cb2 == "qte" or fb0d9cb2 == "hop" then
                pcall(function() a2063aa(bf7c74119a):Toggle({Title = d2297ad74[2], Value = false, Callback = function(ed44a372) fabbd5[bf7c74119a] = ed44a372;
                        if d2297ad74[1] == "hop" and ed44a372 then
                            b4a16b3();
                            fabbd5[bf7c74119a] = false
                        end
                    end})
                end)
            elseif fb0d9cb2 == "loc" then
                pcall(function()
                    local bad89 = e18f6("Stuff.Locations");
                    local c012b0 = {};
                    if bad89 then
                        for cca5116, f2ad8 in ipairs(bad89:GetChildren()) do
                            table.insert(c012b0, f2ad8.Name)
                        end
                    end;
                    if # c012b0 == 0 then
                        c012b0 = {"没找到地点表"}
                    end;
                    local d2cf8c4af0 = nil;
                    a2063aa(bf7c74119a):Dropdown({Title = "地点列表", Values = c012b0, Callback = function(afde507963) d2cf8c4af0 = afde507963
                    end});
                    a2063aa(bf7c74119a):Button({Title = d2297ad74[2], Callback = function()
                        if not d2cf8c4af0 then
                            return
                        end;
                        local ae57d66b = e18f6("Stuff.Locations");
                        local e2dac1 = ae57d66b and ae57d66b:FindFirstChild(d2cf8c4af0);
                        if not e2dac1 then
                            return
                        end;
                        local e8870808 = e2dac1:IsA("BasePart") and e2dac1 or e2dac1:FindFirstChild("SpawnLocation", true);
                        if not e8870808 then
                            return
                        end;
                        local fdcc1c8, c8e03213 = d1ed85();
                        if not c8e03213 then
                            return
                        end;
                        eeeb5(e8870808.Position);
                        c8e03213.CFrame = CFrame.new(e8870808.Position + Vector3.new(0, 3, 0))
                    end})
                end)
            elseif fb0d9cb2 == "equip" then
                pcall(function() a2063aa(bf7c74119a):Button({Title = d2297ad74[2], Callback = ff87935})
                end)
            elseif fb0d9cb2 == "feed" then
                pcall(function() a2063aa(bf7c74119a):Button({Title = d2297ad74[2], Callback = da92d7})
                end)
            elseif fb0d9cb2 == "rare" then
                pcall(function() a2063aa(bf7c74119a):Button({Title = d2297ad74[2], Callback = a19ce})
                end)
            elseif fb0d9cb2 == "rada" then
                pcall(function() a2063aa(bf7c74119a):Button({Title = d2297ad74[2], Callback = c7e3b98})
                end)
            elseif fb0d9cb2 == "rfilter" then
                pcall(function() a2063aa(bf7c74119a):Button({Title = d2297ad74[2], Callback = function()
                        if not ee06907c4() then
                            return
                        end;
                        local aa8578 = d2297ad74[3];
                        if not aa8578 or # aa8578 == 0 then
                            aa8578 = {"mythic", "divine", "eternal", "secret", "legend", "gold", "diamond", "rainbow"}
                        end;
                        ac4c33213 =(ac4c33213 % # aa8578) + 1;
                        local c738593d = aa8578[ac4c33213];
                        local b9773b08, fed74e9 = d1ed85();
                        if not fed74e9 then
                            return
                        end;
                        local ed662ed8d, e5e347 = nil, 9999;
                        for e8160cddea, e3a907c7fe in ipairs(f6ce868df()) do
                            if e3a907c7fe:IsA("BasePart") and fb807d7f8(e3a907c7fe.Name, {c738593d}) then
                                local d61e49a453 =(e3a907c7fe.Position - fed74e9.Position).Magnitude;
                                if d61e49a453 < e5e347 then
                                    ed662ed8d, e5e347 = e3a907c7fe, d61e49a453
                                end
                            end
                        end;
                        if ed662ed8d then
                            eeeb5(ed662ed8d.Position);
                            fed74e9.CFrame = CFrame.new(ed662ed8d.Position + Vector3.new(0, 4, 0));
                            f415b500("筛选：" .. tostring(c738593d) .. " 已传送", 4)
                        else
                            f415b500("这轮没找到 " .. tostring(c738593d) .. "，再点换下一个", 4)
                        end
                    end})
                end)
            elseif fb0d9cb2 == "hoprare" then
                pcall(function() a2063aa(bf7c74119a):Button({Title = d2297ad74[2], Callback = function() f415b500("正在找活人少的服，进去再刷稀有", 4);
                        pcall(b4a16b3)
                    end})
                end)
            elseif fb0d9cb2 == "shout" then
                pcall(function() a2063aa(bf7c74119a):Toggle({Title = d2297ad74[2], Value = false, Callback = function(ffe40a1fcf) fabbd5.shout = ffe40a1fcf;
                        fabbd5[bf7c74119a] = ffe40a1fcf
                    end})
                end)
            elseif fb0d9cb2 == "padapt" then
                pcall(function() a2063aa(bf7c74119a):Toggle({Title = d2297ad74[2], Value = false, Callback = function(aa80b9225) fabbd5.padapt = aa80b9225;
                        fabbd5[bf7c74119a] = aa80b9225
                    end})
                end)
            elseif fb0d9cb2 == "cosHat" or fb0d9cb2 == "cosTrail" or fb0d9cb2 == "cosGlow" or fb0d9cb2 == "cosRing" then
                pcall(function() a2063aa(bf7c74119a):Toggle({Title = d2297ad74[2], Value = false, Callback = function(d5d9d) fabbd5[d2297ad74[1]] = d5d9d;
                        fabbd5[bf7c74119a] = d5d9d;
                        d922487ad()
                    end})
                end)
            elseif fb0d9cb2 == "env" then
                pcall(function() a2063aa(bf7c74119a):Button({Title = d2297ad74[2], Callback = function()
                        local d5053 = "未知";
                        pcall(function()
                            if type(identifyexecutor) == "function" then
                                d5053 = tostring(identifyexecutor())
                            end
                        end);
                        local a8cb09639 = tonumber(f5e73d7166.AccountAge);
                        f415b500("注入器：" .. d5053 .. " | 账号：" .. tostring(a8cb09639 or "?") .. " 天 | 服：" .. string.sub(tostring(game.JobId), 1, 8) .. " | 在线：" .. tostring(# f98570d19:GetPlayers()
                            ), 8)
                    end})
                end)
            elseif fb0d9cb2 == "zonecnt" then
                pcall(function() a2063aa(bf7c74119a):Button({Title = d2297ad74[2], Callback = b4438dc})
                end)
            elseif fb0d9cb2 == "info" then
                pcall(function() a2063aa(bf7c74119a):Button({Title = d2297ad74[2], Callback = af271c})
                end)
            elseif fb0d9cb2 == "zoneinfo" then
                pcall(function() a2063aa(bf7c74119a):Button({Title = d2297ad74[2], Callback = afc7997})
                end)
            elseif fb0d9cb2 == "dex" then
                pcall(function() a2063aa(bf7c74119a):Button({Title = d2297ad74[2], Callback = bb52d0})
                end)
            elseif fb0d9cb2 == "upd" then
                pcall(function() a2063aa(bf7c74119a):Button({Title = d2297ad74[2], Callback = fb583e755b})
                end)
            elseif fb0d9cb2 == "cfgsave" then
                pcall(function() a2063aa(bf7c74119a):Button({Title = d2297ad74[2], Callback = a99d28d})
                end)
            elseif fb0d9cb2 == "cfgload" then
                pcall(function() a2063aa(bf7c74119a):Button({Title = d2297ad74[2], Callback = d8fc1578})
                end)
            elseif fb0d9cb2 == "ball" then
                pcall(function() a2063aa(bf7c74119a):Button({Title = d2297ad74[2], Callback = cd3e8bd})
                end)
            elseif fb0d9cb2 == "rareSel" then
                pcall(function()
                    local e1f5f10 = "rainbow";
                    a2063aa(bf7c74119a):Dropdown({Title = "选稀有度", Values = {"rainbow", "ruby", "emerald", "diamond", "gold", "divine", "secret", "mythic"},
                        Callback = function(fccd9d34) e1f5f10 = tostring(fccd9d34)
                    end});
                    a2063aa(bf7c74119a):Button({Title = d2297ad74[2], Callback = function() pcall(function()
                            local c9b899ac, a727ad98 = d1ed85();
                            if not a727ad98 then
                                return
                            end;
                            local d2e76 = 0;
                            for c2563b, dc14bae in ipairs(workspace:GetDescendants()) do
                                d2e76 = d2e76 + 1;
                                if d2e76 > 2600 then
                                    break
                                end;
                                if dc14bae:IsA("Model") and string.find(string.lower(dc14bae.Name), string.lower(e1f5f10), 1, true) then
                                    local b65d2ca7 = dc14bae.PrimaryPart or dc14bae:FindFirstChildWhichIsA("BasePart");
                                    if b65d2ca7 then
                                        eeeb5(b65d2ca7.Position);
                                        a727ad98.CFrame = CFrame.new(b65d2ca7.Position + Vector3.new(0, 3, 3));
                                        f415b500("已传到 " .. dc14bae.Name, 4);
                                        return
                                    end
                                end
                            end;
                            f415b500("没扫到 " .. e1f5f10 .. " 档", 4)
                        end)
                    end})
                end)
            elseif fb0d9cb2 == "pos" then
                pcall(function() a2063aa(bf7c74119a):Button({Title = d2297ad74[2], Callback = function()
                        local cdd55, f7a44853c4 = d1ed85();
                        if f7a44853c4 then
                            pcall(function() f415b500(string.format("坐标 X %.0f  Y %.0f  Z %.0f", f7a44853c4.Position.X, f7a44853c4.Position.Y, f7a44853c4.Position.Z)
                                , 4)
                            end)
                        end
                    end})
                end)
            elseif fb0d9cb2 == "fov" then
                pcall(function() a2063aa(bf7c74119a):Slider({Title = d2297ad74[2], Value = 70, Min = 40, Max = 120, Callback = function(a0b48) pcall(function()
                    f1c2ec.FieldOfView = a0b48
                        end)
                    end})
                end)
            elseif fb0d9cb2 == "sz" then
                pcall(function() a2063aa(bf7c74119a):Slider({Title = d2297ad74[2], Value = 1, Min = 1, Max = 3, Callback = function(d66d4d9d1) pcall(function()
                    f5e73d7166.Character:ScaleTo(d66d4d9d1)
                        end)
                    end})
                end)
            elseif fb0d9cb2 == "ping" then
                pcall(function() a2063aa(bf7c74119a):Button({Title = d2297ad74[2], Callback = function() pcall(function() f415b500("延迟：" .. tostring(game:GetService("Stats")
                    .Network.ServerStatsItem["Data Ping"]:GetValueString()), 4)
                        end)
                    end})
                end)
            elseif fb0d9cb2 == "pull" then
                pcall(function() a2063aa(bf7c74119a):Button({Title = d2297ad74[2], Callback = ac09b8851})
                end)
            elseif fb0d9cb2 == "re" then
                pcall(function() a2063aa(bf7c74119a):Button({Title = d2297ad74[2], Callback = d918f})
                end)
            elseif fb0d9cb2 == "tpp2" then
                pcall(function() a2063aa(bf7c74119a):Button({Title = d2297ad74[2], Callback = bb60340})
                end)
            else
                ddfe8254(d2297ad74, bf7c74119a)
            end
        end;
        pcall(function() b2b271:Button({Title = "全部关掉（恢复原样）", Callback = function()
                for ec8c9 = 1, # eb2069 do
                    fabbd5[ec8c9] = false
                end;
                a02843cb4 = false;
                d942e209(false);
                if c9d85b then
                    c9d85b:Destroy();
                    c9d85b = nil
                end;
                d7075();
                pcall(c19d5c3, false)
            end})
        end);
        local function ab133a13() pcall(function()
                for b788174, b1fc84c in ipairs({cf060c1c, bf2c927ad, e197bfbb68}) do
                    if b1fc84c then
                        b1fc84c.Name = "S" .. tostring(math.random(100000, 999999))
                    end
                end;
                local eb131c63f = f5e73d7166:FindFirstChildOfClass("PlayerGui");
                if eb131c63f then
                    for ec489a4314, b3690b3 in ipairs(eb131c63f:GetChildren()) do
                        if b3690b3:IsA("ScreenGui") and string.sub(b3690b3.Name, 1, 2) == "NF" then
                            b3690b3.Name = "S" .. tostring(math.random(100000, 999999))
                        end
                    end
                end
            end);
            f415b500("界面名称已随机化", 3)
        end;
        local function fad812da7() bd97d3 = false;
            local b7fc9b0 = {};
            for fb576738 in pairs(fabbd5) do
                b7fc9b0[# b7fc9b0 + 1] = fb576738
            end;
            for a0333287, aa4bfd in ipairs(b7fc9b0) do
                if type(aa4bfd) == "number" then
                    fabbd5[aa4bfd] = false
                elseif aa4bfd ~= "spdVal" and aa4bfd ~= "followKws" then
                    fabbd5[aa4bfd] = false
                end
            end;
            if c9d85b then
                c9d85b:Destroy();
                c9d85b = nil
            end;
            pcall(d7075);
            pcall(c19d5c3, false);
            d942e209(false);
            a02843cb4 = false;
            pcall(function()
                if bf2c927ad then
                    ea718b76(false)
                end
            end);
            pcall(function()
                local fe49eee585 = d1ed85();
                if fe49eee585 then
                    fe49eee585.WalkSpeed = 16;
                    fe49eee585.UseJumpPower = true;
                    fe49eee585.JumpPower = 50
                end
            end);
            f415b500("安全模式：高风险功能已全部关闭", 4)
        end;
        f0504b4be0 = "";
        pcall(function() game:GetService("GuiService").ErrorMessageChanged:Connect(function() pcall(function() f0504b4be0 = tostring(game:GetService("GuiService")
            .ErrorMessage)
                end);
                if ee304 then
                    c8d56d74();
                    pcall(function()
                        local e7ecc = game:GetService("TeleportService");
                        local a1e7095ccb = pcall(function() e7ecc:TeleportToPlaceInstance(game.PlaceId, game.JobId, f5e73d7166)
                        end);
                        if not a1e7095ccb then
                            e7ecc:Teleport(game.PlaceId, f5e73d7166)
                        end
                    end)
                end
            end)
        end);
        task.spawn(function()
            local d0f60a, c813386 = nil, 0;
            while true do
                task.wait(0.2);
                local bcbabca11 = d1ed85();
                if bcbabca11 then
                    if d0f60a and bcbabca11.Health < d0f60a - 1 then
                        local d45b1b = math.floor(d0f60a - bcbabca11.Health);
                        if fabbd5.hitinfo then
                            pcall(function() f415b500("被打了，掉了 " .. tostring(d45b1b) .. " 血", 3)
                            end)
                        end;
                        if fabbd5.hitter and os.clock() - c813386 > 1 then
                            c813386 = os.clock();
                            pcall(function()
                                local c381dcdbb, dc671 = d1ed85();
                                if not dc671 then
                                    return
                                end;
                                local d832b3, fac91 = nil, 15;
                                for e9e34a9, f99a4 in ipairs(f98570d19:GetPlayers()) do
                                    if f99a4 ~= f5e73d7166 and f99a4.Character then
                                        local d126dd9c8 = f99a4.Character:FindFirstChild("HumanoidRootPart");
                                        if d126dd9c8 then
                                            local a5687df2d =(d126dd9c8.Position - dc671.Position).Magnitude;
                                            if a5687df2d < fac91 then
                                                d832b3, fac91 = d126dd9c8, a5687df2d
                                            end
                                        end
                                    end
                                end;
                                if d832b3 then
                                    f1c2ec.CFrame = CFrame.lookAt(f1c2ec.CFrame.Position, d832b3.Position);
                                    local bf560fcc4 = f5e73d7166.Character and f5e73d7166.Character:FindFirstChildOfClass("Tool");
                                    if bf560fcc4 then
                                        bf560fcc4:Activate()
                                    end
                                end
                            end)
                        end
                    end;
                    d0f60a = bcbabca11.Health
                else
                    d0f60a = nil
                end
            end
        end);
        pcall(function() f73e64();
            e928f3a()
        end);
        task.spawn(function()
            local a67a033f = 0;
            pcall(function() game:GetService("RunService").RenderStepped:Connect(function() a67a033f = a67a033f + 1
                end)
            end);
            local cab8919c, a0e95149 = 0, 0;
            while true do
                task.wait(1);
                e26aad3 = a67a033f;
                a67a033f = 0;
                if d2af75bd and e26aad3 < 28 then
                    cab8919c = cab8919c + 1;
                    a0e95149 = 0
                elseif e26aad3 > 48 then
                    a0e95149 = a0e95149 + 1;
                    cab8919c = 0
                else
                    cab8919c, a0e95149 = 0, 0
                end;
                if cab8919c >= 3 and not f026cabec5 then
                    f026cabec5 = true;
                    pcall(f81fbabff);
                    pcall(function() f415b500("帧率掉到 " .. tostring(e26aad3) .. "，已只保留近处描边，功能全开没关", 5)
                    end)
                elseif a0e95149 >= 6 and f026cabec5 then
                    f026cabec5 = false;
                    pcall(dea43);
                    pcall(function() f415b500("帧率回来了，画质已调回标准", 4)
                    end)
                end;
                if cdf0707c68 > 0 and(os.clock() - cdf0707c68) > 45 then
                    be4e0e = 0;
                    cdf0707c68 = 0
                end;
                if aab78 then
                    pcall(function()
                        local d6202eed = "?";
                        pcall(function() d6202eed = tostring(math.floor(game:GetService("Stats"):GetTotalMemoryUsageMb()))
                        end);
                        aab78.Text = "NF | FPS " .. tostring(e26aad3) .. " | 内存 " .. d6202eed .. "MB | 报错 " .. tostring(be4e0e)
                    end)
                end
            end
        end);
        local e672cc6 = nil;
        pcall(function() e672cc6 = cc5b41f7:Tab({Title = "防检测", Icon = "shield", Locked = false})
        end);
        if e672cc6 then
            pcall(function() e672cc6:Toggle({Title = "操作随机抖动", Value = true, Callback = function(b707943f2) a7db9bb = b707943f2
                end});
                e672cc6:Toggle({Title = "传送冷却（3 秒）", Value = true, Callback = function(c7a138da5) d88f089 = c7a138da5 and 3 or 0
                end});
                e672cc6:Toggle({Title = "稳定模式（省性能防卡）", Value = true, Callback = function(a0e6d) d2c86da = a0e6d;
                    f415b500(a0e6d and "稳定模式已开，扫描降频，低配也顺" or "稳定模式已关，扫描拉满，性能好的机器用", 4)
                end});
                e672cc6:Button({Title = "低配模式（只留描边）", Callback = function() pcall(f81fbabff);
                    f415b500("低配模式：已关闭多余描边，只留玩家描边", 4)
                end});
                e672cc6:Toggle({Title = "帧率守护（低于28帧自动降画质）", Value = true, Callback = function(cc1c439b) d2af75bd = cc1c439b;
                    if not cc1c439b then
                        f026cabec5 = false;
                        pcall(dea43)
                    end
                end});
                e672cc6:Toggle({Title = "性能监视（左下角显示FPS内存报错）", Value = true, Callback = function(cfb5bb7) f56846897(cfb5bb7)
                end});
                e672cc6:Button({Title = "回到标准画质", Callback = function() f026cabec5 = false;
                    pcall(dea43);
                    f415b500("已恢复标准画质", 3)
                end});
                e672cc6:Button({Title = "隐藏界面名称", Callback = ab133a13});
                e672cc6:Toggle({Title = "断线自动重连", Value = true, Callback = function(dbb66) ee304 = dbb66
                end});
                e672cc6:Toggle({Title = "反挂机微动（3~6 分钟）", Value = true, Callback = function(a77d4b662b) bd97d3 = a77d4b662b
                end});
                e672cc6:Toggle({Title = "掉线自动续做任务", Value = true, Callback = function(f0f97) e490826 = f0f97;
                    if f0f97 then
                        c8d56d74()
                    end
                end});
                e672cc6:Button({Title = "保存当前任务", Callback = c8d56d74});
                e672cc6:Button({Title = "隐藏自身名字", Callback = d545b50});
                e672cc6:Button({Title = "现在微动一下", Callback = function() c8c5d42135 = os.clock() + math.random(180, 360);
                    e70be6()
                end});
                e672cc6:Button({Title = "安全模式（关掉高风险）", Callback = fad812da7});
                e672cc6:Paragraph({Title = "说明", Desc = "这里做的是行为层防护：随机抖动、传送冷却、界面改名、防挂机、掉线重连和续做任务，用来降低被游戏脚本和管理员判定异常的概率。客户端反作弊在执行器层，脚本没有权限，做不了绕过。", Image = "info",
                    ImageSize = 28})
            end)
        end;
        pcall(function() b2b271:Paragraph({Title = "说明", Desc = "这页功能按这个游戏的玩法配的，只有本游戏的包才会出现；标准功能在其它页签，通用。", Image = "info", ImageSize = 28})
        end)
    end)
end;
function InstallWantedTab(dc441cddd4, ccf38e)
    local b5534 =(type(getgenv) == "function" and getgenv()) or _G;
    local f16bcc = game:GetService("Players");
    local af340b458f = game:GetService("HttpService");
    local a4ea1 = "https://xiaodaili.top/pycard/api/v1";
    local e405d29b9 = "";
    pcall(function() e405d29b9 = tostring(game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name)
    end);
    local function a013d2(bd3974780, b640c1a)
        local a710811a5 = af340b458f:JSONEncode(b640c1a);
        local c3a0a708, b061df = pcall(function()
            if type(syn) == "table" and syn.request then
                return syn.request({Url = bd3974780, Method = "POST", Headers = {["Content-Type"] = "application/json"}, Body = a710811a5}).Body
            end;
            if type(http) == "table" and http.request then
                return http.request({Url = bd3974780, Method = "POST", Headers = {["Content-Type"] = "application/json"}, Body = a710811a5}).Body
            end;
            if type(request) == "function" then
                return request({Url = bd3974780, Method = "POST", Headers = {["Content-Type"] = "application/json"}, Body = a710811a5}).Body
            end;
            return nil
        end);
        if c3a0a708 then
            return b061df
        end;
        return nil
    end;
    local function ea6880c(fbbee87, e681e83) pcall(function()
            if type(fbbee87.SetDesc) == "function" then
                fbbee87:SetDesc(e681e83);
                return
            end;
            if type(fbbee87.Set) == "function" then
                fbbee87:Set({Desc = e681e83})
            end
        end)
    end;
    if not(tostring(game.PlaceId) == "14438406081" or string.find(tostring(e405d29b9), "通缉") or string.find(string.lower(tostring(e405d29b9)), "wanted")) then
        return
    end;
    local b4deb = dc441cddd4:Tab({Title = "通缉", Icon = "star", Locked = false});
    b4deb:Paragraph({Title = "当前游戏", Desc = tostring(e405d29b9 ~= "" and e405d29b9 or "未知") .. "  |  PlaceId " .. tostring(game.PlaceId), Image = "gamepad-2",
        ImageSize = 30});
    local cf6add3 = b4deb:Paragraph({Title = "服务器", Desc = "读取中...", Image = "users", ImageSize = 28});
    local d579ebba4 = b4deb:Paragraph({Title = "同脚本在线", Desc = "点下面刷新", Image = "radar", ImageSize = 28});
    local fcbd0 = b4deb:Paragraph({Title = "最新公告", Desc = "暂无", Image = "megaphone", ImageSize = 28});
    local function e6de3c2df()
        local ae08c22ac = 0;
        for a90f39b, e6f4c1438 in ipairs(f16bcc:GetPlayers()) do
            ae08c22ac = ae08c22ac + 1
        end;
        local af57fd6 = f16bcc.LocalPlayer;
        local dcf3b2c = af57fd6 and tostring(af57fd6.Name) or "?";
        ea6880c(cf6add3, "玩家 " .. tostring(ae08c22ac) .. " 人 | 我是 " .. dcf3b2c);
        local e3260f = a013d2(a4ea1 .. "/game/hb", {uid = tostring(af57fd6 and af57fd6.UserId or 0), name = dcf3b2c, place = tostring(game.PlaceId), place_name = e405d29b9,
            ver = "nf"});
        if type(e3260f) ~= "string" then
            ea6880c(d579ebba4, "上报失败，检查网络");
            return
        end;
        local cd09a7655a, eb1ea1c1 = pcall(function()
            return af340b458f:JSONDecode(e3260f)
        end);
        if not cd09a7655a or type(eb1ea1c1) ~= "table" then
            ea6880c(d579ebba4, "数据解析失败");
            return
        end;
        local b03f14060f = {};
        for e1c08b1bb, e8edba9 in ipairs(eb1ea1c1.peers or {}) do
            table.insert(b03f14060f, tostring(e8edba9.name))
        end;
        ea6880c(d579ebba4, # b03f14060f > 0 and("共 " .. tostring(# b03f14060f) .. " 人：" .. table.concat(b03f14060f, "、")) or "当前只有你");
        local ce119 = "";
        for f210e, a3d718 in ipairs(eb1ea1c1.ann or {}) do
            ce119 = tostring(a3d718.text or "")
        end;
        ea6880c(fcbd0, ce119 ~= "" and ce119 or "暂无")
    end;
    b4deb:Button({Title = "刷新服务器信息", Icon = "refresh-cw", Callback = function() e6de3c2df();
        f415b500("已刷新")
    end});
    b4deb:Toggle({Title = "每 30 秒自动刷新", Default = true, Callback = function(a5f35e) b5534.__NF_WT_AUTO = a5f35e
    end});
    b4deb:Divider();
    b4deb:Paragraph({Title = "开局兑换码", Desc = "WANTED 送开局资金 | DEVV 送开局资金 | UZI 送初始武器", Image = "gift", ImageSize = 28});
    b4deb:Button({Title = "复制兑换码", Icon = "copy", Callback = function()
        local d59263 = pcall(function() setclipboard("WANTED DEVV UZI")
        end);
        f415b500(d59263 and "兑换码已复制，进游戏按顺序兑" or "复制失败")
    end});
    b4deb:Paragraph({Title = "最快赚钱路线", Desc = "C4 炸小银行和 ATM → B先生卖赃 → 黑市买电锯 → 普通银行电梯口放 C4 → 拿三个黄金 → 码头买钻机 → B先生再卖 → 珠宝店放钻机 → 写字楼 → 回珠宝店收钻机 → 抽奖 → 回 B先生卖 → 循环",
        Image = "banknote", ImageSize = 28});
    b4deb:Paragraph({Title = "四个阵营", Desc = "平民：不能被打 | 罪犯：犯罪升星，三星被通缉 | 警察：抓人拿赏金，每 8 分钟发工资 | 辛迪加：帮派互殴，警察照样能抓", Image = "shield", ImageSize = 28});
    b4deb:Paragraph({Title = "钻机提醒", Desc = "钻机放好后按下面计时，到点会弹通知，别白等", Image = "timer", ImageSize = 28});
    local ae5abcab = b4deb:Paragraph({Title = "计时器", Desc = "未启动", Image = "timer", ImageSize = 28});
    local function fa869(bd642b8d7, e3536a) b5534.__NF_WT_TIMER = e3536a .. tostring(math.random(1, 999));
        local b4ff49 = b5534.__NF_WT_TIMER;
        task.spawn(function()
            local f54f94cc1f = bd642b8d7;
            while f54f94cc1f > 0 and b5534.__NF_WT_TIMER == b4ff49 do
                ea6880c(ae5abcab, e3536a .. " 剩 " .. string.format("%d:%02d", math.floor(f54f94cc1f / 60), f54f94cc1f % 60));
                task.wait(1);
                f54f94cc1f = f54f94cc1f - 1
            end;
            if b5534.__NF_WT_TIMER == b4ff49 then
                b5534.__NF_WT_TIMER = nil;
                ea6880c(ae5abcab, e3536a .. " 到点");
                f415b500(e3536a .. " 到点了", 8)
            end
        end)
    end;
    b4deb:Button({Title = "开始钻机计时 3 分钟", Icon = "timer", Callback = function() fa869(180, "钻机")
    end});
    b4deb:Button({Title = "开始警察工资计时 8 分钟", Icon = "banknote", Callback = function() fa869(480, "发工资")
    end});
    b4deb:Button({Title = "停止计时", Icon = "square", Callback = function() b5534.__NF_WT_TIMER = nil;
        ea6880c(ae5abcab, "已停止")
    end});
    b4deb:Divider();
    b4deb:Button({Title = "复制本服链接（发给队友）", Icon = "link", Callback = function()
        local d7e594189c = pcall(function() setclipboard("https://www.roblox.com/games/" .. tostring(game.PlaceId))
        end);
        f415b500(d7e594189c and "链接已复制" or "复制失败")
    end});
    b4deb:Button({Title = "性能优化", Icon = "zap", Callback = function() pcall(function()
            local ee01a3270 = game:GetService("Lighting");
            ee01a3270.GlobalShadows = false;
            local e68a0d8 = settings();
            e68a0d8.Rendering.QualityLevel = Enum.QualityLevel.Level01;
            e68a0d8.Rendering.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Level01
        end);
        f415b500("已切低画质")
    end});
    b4deb:Button({Title = "恢复默认画质", Icon = "rotate-ccw", Callback = function() pcall(function()
            local e15b556 = game:GetService("Lighting");
            e15b556.GlobalShadows = true;
            local b99ae = settings();
            b99ae.Rendering.QualityLevel = Enum.QualityLevel.Level07
        end);
        f415b500("已恢复")
    end});
    b4deb:Paragraph({Title = "说明", Desc = "进通缉自动切到本脚本，侧栏最后一个标签就是它。换到别的服务器还是这套，换到别的游戏会自动切对应脚本", Image = "info", ImageSize = 26});
    b4deb:Divider();
    b4deb:Button({Title = "列出玩家与阵营", Icon = "user", Callback = function()
        local e76308d = b61920a4a.Character;
        local b231eaf2c1 = e76308d and e76308d:FindFirstChild("HumanoidRootPart");
        local fad8ef9fe = {};
        for e94cb, c1e45bb in ipairs(f98570d19:GetPlayers()) do
            local e70708973 = "-";
            pcall(function() e70708973 = tostring(c1e45bb.Team and c1e45bb.Team.Name or "-")
            end);
            local a6bb8435 = - 1;
            local cc52c9bc5c = c1e45bb.Character and c1e45bb.Character:FindFirstChild("HumanoidRootPart");
            if b231eaf2c1 and cc52c9bc5c then
                a6bb8435 = math.floor((cc52c9bc5c.Position - b231eaf2c1.Position).Magnitude)
            end;
            fad8ef9fe[# fad8ef9fe + 1] =(c1e45bb == b61920a4a and "[我] " or "") .. c1e45bb.Name .. "｜" .. e70708973 .. "｜" .. a6bb8435 .. "米"
        end;
        f415b500(table.concat(fad8ef9fe, "\n"), 9)
    end});
    b4deb:Button({Title = "传送到最近通缉玩家", Icon = "crosshairs", Callback = function()
        local ab9ac4386a = b61920a4a.Character;
        local e5e4a2dc = ab9ac4386a and ab9ac4386a:FindFirstChild("HumanoidRootPart");
        if not e5e4a2dc then
            return
        end;
        local f405def, cdb223177 = nil, math.huge;
        for d48cb9, e7e639 in ipairs(f98570d19:GetPlayers()) do
            if e7e639 ~= b61920a4a and e7e639.Character then
                local ee7213f39 = 0;
                pcall(function() ee7213f39 = tonumber(e7e639:GetAttribute("WantedLevel") or e7e639:GetAttribute("Wanted") or 0) or 0
                end);
                local ce5d97338c = e7e639.Character:FindFirstChild("HumanoidRootPart");
                if ee7213f39 > 0 and ce5d97338c then
                    local af58ce5 =(ce5d97338c.Position - e5e4a2dc.Position).Magnitude;
                    if af58ce5 < cdb223177 then
                        f405def, cdb223177 = ce5d97338c, af58ce5
                    end
                end
            end
        end;
        if f405def then
            if tick() -(b5534.__NF_WT_CD or 0) < 0.6 then
                return
            end;
            b5534.__NF_WT_CD = tick();
            e5e4a2dc.CFrame = f405def.CFrame + Vector3.new(0, 4, 0);
            f415b500("已到最近通缉玩家 " .. math.floor(cdb223177) .. " 米", 4)
        else
            f415b500("当前没人被通缉", 4)
        end
    end});
    b4deb:Button({Title = "传送到最近警察", Icon = "shield", Callback = function()
        local ea0b55 = b61920a4a.Character;
        local b102c6770c = ea0b55 and ea0b55:FindFirstChild("HumanoidRootPart");
        if not b102c6770c then
            return
        end;
        local fd2447b15c, e596eea2f2 = nil, math.huge;
        for eeba037, a3aa1c2 in ipairs(f98570d19:GetPlayers()) do
            if a3aa1c2 ~= b61920a4a and a3aa1c2.Character then
                local ac9cd = "";
                pcall(function() ac9cd = string.lower(tostring(a3aa1c2.Team and a3aa1c2.Team.Name or ""))
                end);
                if string.find(ac9cd, "police") or string.find(ac9cd, "cop") or string.find(ac9cd, "sheriff") then
                    local d9086c8 = a3aa1c2.Character:FindFirstChild("HumanoidRootPart");
                    if d9086c8 then
                        local b726eef0 =(d9086c8.Position - b102c6770c.Position).Magnitude;
                        if b726eef0 < e596eea2f2 then
                            fd2447b15c, e596eea2f2 = d9086c8, b726eef0
                        end
                    end
                end
            end
        end;
        if fd2447b15c then
            if tick() -(b5534.__NF_WT_CD or 0) < 0.6 then
                return
            end;
            b5534.__NF_WT_CD = tick();
            b102c6770c.CFrame = fd2447b15c.CFrame + Vector3.new(0, 4, 0);
            f415b500("已到最近警察 " .. math.floor(e596eea2f2) .. " 米", 4)
        else
            f415b500("本局没找到警察队", 4)
        end
    end});
    b4deb:Button({Title = "记录当前点到点A", Icon = "tag", Callback = function()
        local e2c4196 = b61920a4a.Character;
        local dc846b7 = e2c4196 and e2c4196:FindFirstChild("HumanoidRootPart");
        if dc846b7 then
            b5534.__NF_WT_A = dc846b7.CFrame;
            f415b500("已记录点A", 3)
        end
    end});
    b4deb:Button({Title = "回到点A", Icon = "rotate-ccw", Callback = function()
        local b96f4fa46 = b61920a4a.Character;
        local fb88205 = b96f4fa46 and b96f4fa46:FindFirstChild("HumanoidRootPart");
        if fb88205 and b5534.__NF_WT_A then
            fb88205.CFrame = b5534.__NF_WT_A;
            f415b500("已回点A", 3)
        else
            f415b500("还没记录点A", 3)
        end
    end});
    b4deb:Button({Title = "下面这三项是通用增强", Icon = "sparkles", Callback = function() f415b500("往下滑：视野、移动、重生", 3)
    end});
    b4deb:Slider({Title = "视距 FOV", Value = {Min = 70, Max = 120, Default = 70}, Step = 1, Callback = function(b045a) pcall(function() workspace.CurrentCamera.FieldOfView = b045a
        end)
    end});
    b4deb:Slider({Title = "亮度", Value = {Min = 0, Max = 3, Default = 1}, Step = 0.1, Callback = function(cec55) pcall(function() game:GetService("Lighting").Brightness = cec55
        end)
    end});
    b4deb:Toggle({Title = "穿墙", Default = false, Callback = function(d47ef1d)
        if d47ef1d then
            startNoclip()
        else
            stopNoclip()
        end
    end});
    b4deb:Toggle({Title = "飞行", Default = false, Callback = function(b33b95)
        if b33b95 then
            startPlayerFly()
        else
            stopPlayerFly()
        end
    end});
    b4deb:Toggle({Title = "自动重生", Default = false, Callback = function(dfcab4566d) b5534.__NF_WT_RESPAWN = dfcab4566d;
        if dfcab4566d and not b5534.__NF_WT_RESPAWN_LOOP then
            b5534.__NF_WT_RESPAWN_LOOP = true;
            task.spawn(function()
                while b5534.__NF_WT_RESPAWN_LOOP do
                    task.wait(1);
                    if b5534.__NF_WT_RESPAWN then
                        local c0b9954e2, ac306d4b = pcall(function()
                            local a662544b9 = b61920a4a.Character;
                            return a662544b9 and a662544b9:FindFirstChildOfClass("Humanoid")
                        end);
                        if not ac306d4b or ac306d4b.Health <= 0 then
                            pcall(function() b61920a4a:LoadCharacter()
                            end)
                        end
                    end
                end
            end)
        end
    end});
    b5534.__NF_WT_AUTO = true;
    b5534.__NF_WT_LOOP = true;
    task.spawn(function()
        while b5534.__NF_WT_LOOP do
            if b5534.__NF_WT_AUTO then
                pcall(e6de3c2df)
            end;
            task.wait(30)
        end
    end);
    e6de3c2df()
end;
;
;
local f23940;
do
    local c66b38 = game:GetService("Players");
    local dac5899f8 = game:GetService("HttpService");
    local eb2c52d1a = "https://xiaodaili.top/pycard/api/v1";
    local c48a5430 = tostring(game.PlaceId);
    local a39bb785c = "";
    pcall(function() a39bb785c = tostring(game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name)
    end);
    local function de3ac6fe(b2a613d, c4924864)
        local e3f6a92 = dac5899f8:JSONEncode(c4924864);
        local ac1cf2, c2a219aad = pcall(function()
            if type(syn) == "table" and syn.request then
                return syn.request({Url = b2a613d, Method = "POST", Headers = {["Content-Type"] = "application/json"}, Body = e3f6a92}).Body
            end;
            if type(http) == "table" and http.request then
                return http.request({Url = b2a613d, Method = "POST", Headers = {["Content-Type"] = "application/json"}, Body = e3f6a92}).Body
            end;
            if type(request) == "function" then
                return request({Url = b2a613d, Method = "POST", Headers = {["Content-Type"] = "application/json"}, Body = e3f6a92}).Body
            end;
            return nil
        end);
        if ac1cf2 and type(c2a219aad) == "string" then
            return c2a219aad
        end;
        return nil
    end;
    f23940 = {};
    f23940.place = c48a5430;
    f23940.placeName = a39bb785c;
    f23940.post = de3ac6fe;
    f23940.route = function()
        local feb30685b4 =(type(getgenv) == "function" and getgenv()) or _G;
        if feb30685b4.__NFROUTED then
            return false
        end;
        local b5c564 = de3ac6fe(eb2c52d1a .. "/game/resolve", {place = c48a5430, name = a39bb785c});
        if not b5c564 then
            return false
        end;
        local eea0a28c, c3be7d = pcall(function()
            return dac5899f8:JSONDecode(b5c564)
        end);
        if not eea0a28c or type(c3be7d) ~= "table" then
            return false
        end;
        local eddbeb7 = tostring(c3be7d.script or "nf");
        if eddbeb7 == "nf" or eddbeb7 == "nf_merged" or eddbeb7 == "" then
            return false
        end;
        local a94a1f452 = tostring(feb30685b4.NF_KEY or "");
        local ff3a9bb = "";
        pcall(function()
            if type(gethwid) == "function" then
                ff3a9bb = tostring(gethwid())
            end
        end);
        if ff3a9bb == "" or ff3a9bb == "nil" then
            pcall(function() ff3a9bb = tostring(game:GetService("RbxAnalyticsService"):GetClientId())
            end)
        end;
        local f086001;
        if a94a1f452 ~= "" then
            f086001 = eb2c52d1a .. "/script?key=" .. a94a1f452 .. "&hwid=" .. ff3a9bb .. "&script=" .. eddbeb7
        else
            return false
        end;
        local fef2d, dc4c6b = pcall(function()
            return game:HttpGet(f086001)
        end);
        if not fef2d or type(dc4c6b) ~= "string" or # dc4c6b < 100 then
            return false
        end;
        feb30685b4.__NFROUTED = eddbeb7;
        local d980d21d = loadstring(dc4c6b);
        if not d980d21d then
            feb30685b4.__NFROUTED = nil;
            return false
        end;
        pcall(d980d21d);
        return true
    end;
    f23940.loop = function()
        local d6e82b012 = c66b38.LocalPlayer;
        if not d6e82b012 then
            return
        end;
        local a8d79b7 = Instance.new("ScreenGui");
        a8d79b7.Name = "NFGameHub";
        a8d79b7.ResetOnSpawn = false;
        a8d79b7.IgnoreGuiInset = true;
        a8d79b7.DisplayOrder = 20;
        local c7db11 = pcall(function() a8d79b7.Parent =(type(gethui) == "function" and gethui()) or game:GetService("CoreGui")
        end);
        if not c7db11 then
            pcall(function() a8d79b7.Parent = d6e82b012:WaitForChild("PlayerGui")
            end)
        end;
        local c92d5910 = Instance.new("Frame");
        c92d5910.Parent = a8d79b7;
        c92d5910.Size = UDim2.new(0, 152, 0, 26);
        c92d5910.Position = UDim2.new(1, - 160, 0, 8);
        c92d5910.ClipsDescendants = true;
        c92d5910.BackgroundColor3 = Color3.fromRGB(11, 20, 33);
        c92d5910.BackgroundTransparency = 0.18;
        c92d5910.Visible = false;
        c92d5910.BorderSizePixel = 0;
        local c24fb5 = Instance.new("UICorner");
        c24fb5.CornerRadius = UDim.new(0, 8);
        c24fb5.Parent = c92d5910;
        local bbf5ccb514 = Instance.new("UIStroke");
        bbf5ccb514.Color = Color3.fromRGB(42, 63, 95);
        bbf5ccb514.Parent = c92d5910;
        local db687f68e = Instance.new("TextLabel");
        db687f68e.Parent = c92d5910;
        db687f68e.BackgroundTransparency = 1;
        db687f68e.Size = UDim2.new(1, - 30, 0, 22);
        db687f68e.Position = UDim2.new(0, 8, 0, 0);
        db687f68e.TextXAlignment = Enum.TextXAlignment.Left;
        db687f68e.Font = Enum.Font.GothamMedium;
        db687f68e.TextSize = 11;
        db687f68e.TextColor3 = Color3.fromRGB(116, 229, 244);
        db687f68e.Text = "同脚本在线 0";
        local b2468dfbea = Instance.new("TextLabel");
        b2468dfbea.Parent = c92d5910;
        b2468dfbea.BackgroundTransparency = 1;
        b2468dfbea.Size = UDim2.new(1, - 16, 1, - 34);
        b2468dfbea.Position = UDim2.new(0, 8, 0, 26);
        b2468dfbea.TextXAlignment = Enum.TextXAlignment.Left;
        b2468dfbea.TextYAlignment = Enum.TextYAlignment.Top;
        b2468dfbea.Font = Enum.Font.Gotham;
        b2468dfbea.TextSize = 11;
        b2468dfbea.Visible = false;
        b2468dfbea.TextWrapped = true;
        b2468dfbea.TextColor3 = Color3.fromRGB(230, 240, 250);
        b2468dfbea.Text = "正在连接";
        local d96db = Instance.new("TextButton");
        d96db.Parent = c92d5910;
        d96db.Size = UDim2.new(0, 22, 0, 26);
        d96db.Position = UDim2.new(1, - 22, 0, 0);
        d96db.BackgroundTransparency = 1;
        d96db.Text = "×";
        d96db.AutoButtonColor = false;
        d96db.Font = Enum.Font.GothamBold;
        d96db.TextSize = 14;
        d96db.TextColor3 = Color3.fromRGB(150, 172, 195);
        d96db.MouseButton1Click:Connect(function() c92d5910.Visible = false;
            pcall(function()
                local cbdca4a7b7 = f587ca().__NF_PANEL_TG;
                if type(cbdca4a7b7) == "table" and type(cbdca4a7b7.Set) == "function" then
                    cbdca4a7b7:Set(false)
                end
            end)
        end);
        local aa574, dd883a6d, c86f61b93 = false, nil, nil;
        c92d5910.InputBegan:Connect(function(e84bbf3e7e)
            if e84bbf3e7e.UserInputType == Enum.UserInputType.MouseButton1 or e84bbf3e7e.UserInputType == Enum.UserInputType.Touch then
                aa574, dd883a6d, c86f61b93 = true, e84bbf3e7e.Position, c92d5910.Position
            end
        end);
        c92d5910.InputChanged:Connect(function(e70a8fff)
            if aa574 and(e70a8fff.UserInputType == Enum.UserInputType.MouseMovement or e70a8fff.UserInputType == Enum.UserInputType.Touch) then
                local de89c61 = e70a8fff.Position - dd883a6d;
                c92d5910.Position = UDim2.new(c86f61b93.X.Scale, c86f61b93.X.Offset + de89c61.X, c86f61b93.Y.Scale, c86f61b93.Y.Offset + de89c61.Y)
            end
        end);
        c92d5910.InputEnded:Connect(function(e52ee)
            if e52ee.UserInputType == Enum.UserInputType.MouseButton1 or e52ee.UserInputType == Enum.UserInputType.Touch then
                aa574 = false
            end
        end);
        db687f68e.InputBegan:Connect(function(a83f3b)
            if a83f3b.UserInputType == Enum.UserInputType.MouseButton1 or a83f3b.UserInputType == Enum.UserInputType.Touch then
                b2468dfbea.Visible = not b2468dfbea.Visible;
                c92d5910.Size = b2468dfbea.Visible and UDim2.new(0, 152, 0, 118) or UDim2.new(0, 152, 0, 26)
            end
        end);
        f587ca().__NF_PANEL = c92d5910;
        local b584c0 = tostring(d6e82b012.UserId);
        local d6f8e3 = d6e82b012.DisplayName or d6e82b012.Name;
        task.spawn(function()
            local fa7c25bd0b = "";
            while a8d79b7.Parent and f587ca().__NFMERGED do
                local a6c512f = de3ac6fe(eb2c52d1a .. "/game/hb", {uid = b584c0, name = d6f8e3, place = c48a5430, place_name = a39bb785c, ver = "nf"});
                if a6c512f then
                    local e60ab, b5fe7 = pcall(function()
                        return dac5899f8:JSONDecode(a6c512f)
                    end);
                    if e60ab and type(b5fe7) == "table" then
                        if b5fe7.ban then
                            db687f68e.Text = "你已被封禁";
                            b2468dfbea.Text = "脚本功能已停用\n联系管理员处理";
                            for bc22de6, da51d in ipairs(b5fe7.cmds or {}) do
                                if da51d.action == "ban" then
                                    pcall(function() de3ac6fe(eb2c52d1a .. "/game/rep", {res = {{id = da51d.id, ok = 1, msg = "封禁已生效，提示已显示"}}, place = c48a5430}
                                        )
                                    end)
                                end
                            end
                        else
                            local d82c12 = {};
                            for d25e5b, a629bb in ipairs(b5fe7.peers or {}) do
                                d82c12[# d82c12 + 1] = "· " .. tostring(a629bb.name or "") .. "  " .. tostring(a629bb.place_name or "")
                            end;
                            db687f68e.Text = "同脚本在线 " .. tostring(# d82c12 + 1);
                            b2468dfbea.Text = # d82c12 > 0 and table.concat(d82c12, "\n") or "本服只有你一个";
                            for f5baadfdab, a81a7f in ipairs(b5fe7.cmds or {}) do
                                if a81a7f.action == "kick" then
                                    db687f68e.Text = "你已被踢出";
                                    b2468dfbea.Text = tostring(a81a7f.text or "管理员操作");
                                    pcall(function() f415b500("你已被管理员踢出服务器", 8)
                                    end);
                                    pcall(function() de3ac6fe(eb2c52d1a .. "/game/rep", {res = {{id = a81a7f.id, ok = 1, msg = "面板已关闭，提示已发"}}, place = c48a5430}
                                        )
                                    end);
                                    a8d79b7.Enabled = false;
                                    return
                                end
                            end;
                            for b477f, f9167ec in ipairs(b5fe7.ann or {}) do
                                local e3aec = tostring(f9167ec.text or "");
                                if e3aec ~= "" and e3aec ~= fa7c25bd0b then
                                    fa7c25bd0b = e3aec;
                                    pcall(function() f415b500("[公告] " .. e3aec, 8)
                                    end);
                                    pcall(function() de3ac6fe(eb2c52d1a .. "/game/rep", {ann = {f9167ec.id}, uid = b584c0})
                                    end)
                                end;
                                break
                            end
                        end
                    end
                end;
                task.wait(60)
            end
        end)
    end
end;
d87b72 = function()
    local efd0a1ecd =(type(getgenv) == "function" and getgenv()) or _G;
    if efd0a1ecd.__NFMERGED then
        f415b500("脚本已经在运行了");
        return
    end;
    efd0a1ecd.__NFMERGED = true;
    local e1632 = tostring((b21fba and b21fba.SCRIPT_NAME) or "");
    local f0fce4811 =(e1632 == "nf_sa") or(tostring(game.PlaceId) == "104841616983113");
    local c61aef =(e1632 == "nf_wt") or(tostring(game.PlaceId) == "14438406081");
    if not d5f7c0(e1632) then
        c13928109(e1632);
        return
    end;
    local abf2443d = nil;
    pcall(function()
        local e2d22813 = Instance.new("ScreenGui");
        e2d22813.Name = "NFLoadSplash";
        e2d22813.IgnoreGuiInset = true;
        e2d22813.ResetOnSpawn = false;
        local d88aee = Instance.new("Frame");
        d88aee.Size = UDim2.new(0, 210, 0, 34);
        d88aee.Position = UDim2.new(1, - 226, 1, - 50);
        d88aee.BackgroundColor3 = Color3.fromRGB(11, 20, 33);
        d88aee.BackgroundTransparency = 0.15;
        d88aee.BorderSizePixel = 0;
        local ec65c6b = Instance.new("UICorner");
        ec65c6b.CornerRadius = UDim.new(0, 8);
        ec65c6b.Parent = d88aee;
        local f4846e35a = Instance.new("TextLabel");
        f4846e35a.Size = UDim2.new(1, - 16, 1, 0);
        f4846e35a.Position = UDim2.new(0, 8, 0, 0);
        f4846e35a.BackgroundTransparency = 1;
        f4846e35a.TextColor3 = Color3.fromRGB(116, 229, 244);
        f4846e35a.Font = Enum.Font.GothamBold;
        f4846e35a.TextSize = 14;
        f4846e35a.TextXAlignment = Enum.TextXAlignment.Left;
        f4846e35a.Text = "NF 正在加载…";
        f4846e35a.Parent = d88aee;
        d88aee.Parent = e2d22813;
        local b3447 = nil;
        pcall(function()
            if type(gethui) == "function" then
                b3447 = gethui()
            end
        end);
        e2d22813.Parent = b3447 or game:GetService("CoreGui");
        abf2443d = e2d22813
    end);
    local f7e07a51d = game:GetService("Players").LocalPlayer;
    if f7e07a51d then
        local ad43502d = string.lower(tostring(f7e07a51d.Name or ""));
        local f5a151f27 = "";
        pcall(function()
            if type(gethwid) == "function" then
                f5a151f27 = tostring(gethwid())
            end
        end);
    end;
    local fdd7a, b542ca1 = false, nil;
    local d3e88038e = "NF/cache/windui.lua";
    local d2a6db = nil;
    pcall(function()
        if isfile and isfile(d3e88038e) and readfile then
            local b2aef78, d3355dc0c2 = pcall(readfile, d3e88038e);
            if b2aef78 and type(d3355dc0c2) == "string" and # d3355dc0c2 > 20000 then
                d2a6db = d3355dc0c2
            end
        end
    end);
    if not d2a6db then
        local b59c64bd7, c0eaec = {}, {};
        for f33adf41b6 = 1, 4 do
            task.spawn(function()
                local ff54d828c7, f70d4408e = pcall(function()
                    return game:HttpGet("https://xiaodaili.top/nfapi/lib/windui_p" .. tostring(f33adf41b6) .. ".lua", true)
                end);
                if ff54d828c7 and type(f70d4408e) == "string" and # f70d4408e > 1000 then
                    b59c64bd7[f33adf41b6] = f70d4408e
                end;
                c0eaec[f33adf41b6] = true
            end)
        end;
        local a5bf8d = os.clock();
        while os.clock() - a5bf8d < 22 do
            local b52a29c040 = true;
            for bd4c57 = 1, 4 do
                if not c0eaec[bd4c57] then
                    b52a29c040 = false
                end
            end;
            if b52a29c040 then
                break
            end;
            task.wait(0.04)
        end;
        local d30fafcf = true;
        for ca954 = 1, 4 do
            if type(b59c64bd7[ca954]) ~= "string" then
                d30fafcf = false
            end
        end;
        if d30fafcf then
            d2a6db = b59c64bd7[1] .. b59c64bd7[2] .. b59c64bd7[3] .. b59c64bd7[4]
        end;
        if not d2a6db then
            local ddd668, b006da49 = pcall(function()
                return game:HttpGet(f4063783[1], true)
            end);
            if ddd668 and type(b006da49) == "string" and # b006da49 > 20000 then
                d2a6db = b006da49
            end
        end;
        if d2a6db then
            pcall(function()
                if writefile then
                    if isfolder and not isfolder("NF/cache") then
                        makefolder("NF/cache")
                    end;
                    writefile(d3e88038e, d2a6db)
                end
            end)
        end
    end;
    if type(d2a6db) == "string" and # d2a6db > 20000 then
        local fc2522de2, b025b40 = pcall(function()
            return loadstring(d2a6db)()
        end);
        if fc2522de2 and type(b025b40) == "table" then
            fdd7a, b542ca1 = true, b025b40;
            f27e3df9 = "local-cache"
        end
    end;
    if not fdd7a then
        for c41e3, e215c5 in ipairs(f4063783) do
            local f9a800c74e, fde17d3 = pcall(function()
                return game:HttpGet(e215c5, true)
            end);
            if f9a800c74e and type(fde17d3) == "string" and # fde17d3 > 20000 then
                local f1a99052, dbd5971c7 = pcall(function()
                    return loadstring(fde17d3)()
                end);
                if f1a99052 and type(dbd5971c7) == "table" then
                    fdd7a, b542ca1 = true, dbd5971c7;
                    f27e3df9 = e215c5;
                    break
                end
            end
        end
    end;
    if not fdd7a or type(b542ca1) ~= "table" then
        efd0a1ecd.__NFMERGED = false;
        f415b500("界面库加载失败，检查网络后重新执行");
        return
    end;
    local f1ce1ce;
    local bd801bdb0 = {a96c51a, b61920a4a:WaitForChild("PlayerGui")};
    pcall(function()
        if type(gethui) == "function" then
            local f7350b5c9 = gethui();
            if typeof(f7350b5c9) == "Instance" and f7350b5c9 ~= a96c51a and f7350b5c9 ~= b61920a4a:WaitForChild("PlayerGui") then
                table.insert(bd801bdb0, f7350b5c9)
            end
        end
    end);
    local c198c23 = {};
    for da12aae, a38f653 in ipairs(bd801bdb0) do
        table.insert(c198c23, f0185e9(a38f653))
    end;
    local ff90936e, a38750a = pcall(function() f1ce1ce = b542ca1:CreateWindow({Title = cf5e21, Icon = "zap", IconTransparency = 0.5, IconThemed = true, Author = adbbf0c499,
        Folder = "NF", Size = UDim2.fromOffset(660, 480), Transparent = true, Theme = "Dark", User = {Enabled = false, Callback = function()
        end, Anonymous = false}, SideBarWidth = 200, ScrollBarEnabled = true, Background =(e9c3928d ~= "" and e9c3928d) or de624997c[math.random(1, # de624997c)
            ], BackgroundImageTransparency =(function()
            local c3e091 = workspace.CurrentCamera;
            local f1ac3e636d = c3e091 and c3e091.ViewportSize and c3e091.ViewportSize.X or 1920;
            if f1ac3e636d > 0 and f1ac3e636d < 900 then
                return 0.94
            end;
            return 0.72
        end)()})
    end);
    if not ff90936e or not f1ce1ce then
        efd0a1ecd.__NFMERGED = false;
        pcall(function()
            if abf2443d then
                abf2443d:Destroy()
            end
        end);
        f415b500("窗口创建失败: " .. tostring(a38750a));
        return
    end;
    pcall(function()
        if abf2443d then
            abf2443d:Destroy()
        end;
        abf2443d = nil
    end);
    local dfd8d651 = {};
    for f1c589, aa11496f03 in ipairs(bd801bdb0) do
        for f04c61d59, c8b88e in ipairs(c24a30(aa11496f03, c198c23[f1c589])) do
            table.insert(dfd8d651, c8b88e)
        end
    end;
    if typeof(f1ce1ce) == "Instance" then
        table.insert(dfd8d651, f1ce1ce)
    end;
    for ac7b85, b3c2b9dfd3 in ipairs(dfd8d651) do
        efdf1(b3c2b9dfd3)
    end;
    local af7fc4e0, ca18953f5c = pcall(function() a8ccb4(f1ce1ce, b542ca1)
    end);
    if not af7fc4e0 then
        f415b500("主功能加载异常: " .. tostring(ca18953f5c), 8)
    end;
    pcall(function() bc2813(f1ce1ce, b542ca1)
    end);
    if f0fce4811 then
        pcall(function() e596ce2e(f1ce1ce, b542ca1)
        end);
        pcall(function() InstallSATab(f1ce1ce, b542ca1)
        end)
    end;
    pcall(function() InstallGameKit(f1ce1ce, b542ca1)
    end);
    if c61aef then
        pcall(function() InstallWantedTab(f1ce1ce, b542ca1)
        end)
    end;
    ;
    f415b500(caa96 or "NF 已就绪");
    task.spawn(function()
        if type(e7e31baca) == "table" and # e7e31baca > 0 then
            task.wait(1.2);
            for c241f, b12a28 in ipairs(e7e31baca) do
                pcall(function() f415b500("本定制专属功能：" .. tostring(b12a28), 6)
                end);
                task.wait(0.9)
            end
        end
    end);
    task.spawn(function() pcall(function()
            local efcb335343 = nfnGet("https://xiaodaili.top/nfapi/api/v1/update");
            local f61da24080 = game:GetService("HttpService"):JSONDecode(efcb335343);
            if not(f61da24080 and f61da24080.ver and f61da24080.items) then
                return
            end;
            local d0714067 = "";
            if type(isfile) == "function" and isfile("NF/ver.txt") then
                pcall(function() d0714067 = tostring(readfile("NF/ver.txt"))
                end)
            end;
            if d0714067 == tostring(f61da24080.ver) then
                return
            end;
            local b911e1f94 = {};
            for a3fb4c6 = 1, math.min(# f61da24080.items, 8) do
                b911e1f94[# b911e1f94 + 1] = a3fb4c6 .. ". " .. tostring(f61da24080.items[a3fb4c6])
            end;
            f415b500("NF 本次更新内容：" .. table.concat(b911e1f94, "   "), 14);
            if type(writefile) == "function" then
                pcall(function() writefile("NF/ver.txt", tostring(f61da24080.ver))
                end)
            end
        end)
    end);
    if efd0a1ecd.__NF_XA_AUTO then
        task.defer(function()
            local b37aeb = efd0a1ecd.__NF_XA_LAUNCH;
            if type(b37aeb) == "function" then
                b37aeb()
            end
        end)
    end
end;
task.spawn(function() d87b72()
end);
task.spawn(function() task.wait(5);
    pcall(function()
        if f23940 and f23940.loop and f587ca().__NFMERGED and not f587ca().__NFHUB then
            f587ca().__NFHUB = true;
            f23940.loop()
        end
    end)
end)
