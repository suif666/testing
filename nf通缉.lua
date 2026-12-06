local b5ec5fdc50 = game:GetService("Players");
local b96b2ecd = game:GetService("RunService");
local d0bfe805 = game:GetService("UserInputService");
local acdba = game:GetService("HttpService");
local f854e722 = game:GetService("StarterGui");
local fc31bdbf2 = game:GetService("TweenService");
local e0fabd6db = b5ec5fdc50.LocalPlayer;
if not e0fabd6db then
    local a9492c29bd = os.clock();
    while not e0fabd6db and os.clock() - a9492c29bd < 12 do
        task.wait(0.2);
        e0fabd6db = b5ec5fdc50.LocalPlayer
    end;
    if not e0fabd6db then
        e0fabd6db = b5ec5fdc50:GetPlayers()[1]
    end
end;
if not e0fabd6db then
    warn("NF: 还没拿到玩家角色，请等进到游戏里再执行一次");
    return
end;
local edb4ccdd4d = {accent = Color3.fromRGB(116, 229, 244), accent2 = Color3.fromRGB(105, 168, 240), bg = Color3.fromRGB(11, 20, 33), panel = Color3.fromRGB(19,
    33, 53), line = Color3.fromRGB(58, 76, 96), text = Color3.fromRGB(238, 244, 250), sub = Color3.fromRGB(158, 173, 190), ok = Color3.fromRGB(90, 230, 179), bad = Color3.fromRGB(255,
    95, 120)};
local ce408912f5 = {SCRIPT_NAME = "nf_wt"};
local fb15c7ba4 = {};
pcall(function()
    if type(getgenv) == "function" then
        local b33c8171 = getgenv();
        if type(b33c8171) == "table" and type(b33c8171.NF_BRAND) == "table" then
            fb15c7ba4 = b33c8171.NF_BRAND
        end
    end
end);
if type(fb15c7ba4) ~= "table" or next(fb15c7ba4) == nil then
    fb15c7ba4 =(type(_G.NF_BRAND) == "table") and _G.NF_BRAND or {}
end;
local function e6eae92()
    if type(getgenv) == "function" then
        local a211ade, ec31e = pcall(getgenv);
        if a211ade and type(ec31e) == "table" then
            return ec31e
        end
    end;
    return _G
end;
function nfnGet(ee620ec)
    local a293462, f3a43dd9fa = pcall(function()
        return game:HttpGet(ee620ec, true)
    end);
    if a293462 and type(f3a43dd9fa) == "string" and # f3a43dd9fa > 64 and not string.find(f3a43dd9fa, "404: Not Found", 1, true) and not string.find(f3a43dd9fa,
        "Not Found", 1, true) then
        return f3a43dd9fa
    end;
    pcall(function()
        if type(notify) == "function" then
            notify("这个附加模块的源站已下线，已跳过（不影响主界面）", 5)
        end
    end);
    return "return function() end"
end;
local f012a0 = {nf_sa = {ids = {"104841616983113"}, names = {"aurelio", "圣奥里"}}, nf_sd = {ids = {"136020512003847"}, names = {"san diego"}}, nf_war = {ids = {
    "4639625707"}, names = {"oil warfare"}}, nf_vio = {ids = {"93978595733734"}, names = {"violence district"}}, nf_gb = {ids = {"126884695634066", "97598239454123"}
    , names = {"grow a garden", "花园"}}, nf_cs = {ids = {"301549746", "114234929420007"}, names = {"counter", "csgo", "cs:"}}, nf_demo = {ids = {"18199615050"},
    names = {"demonology", "恶魔学"}}, nf_nico = {ids = {"10118559731", "16208246546"}, names = {"nico"}}, nf_dd = {ids = {"9413725849", "8374258816", "4782712625",
    "123485911993242"}, names = {"dark deception"}}, nf_chain = {ids = {"10204250851"}, names = {"chain"}}, nf_ink = {ids = {"99567941238278"}, names = {"ink"}},
    nf_feed = {ids = {"130055146086183", "120219252362013"}, names = {"throw food", "feed"}}, nf_egg = {ids = {"107778070777162"}, names = {"steal an egg", "偷一个蛋"}}
    , nf_wt = {ids = {"14438406081"}, names = {"wanted"}}, nf_oh = {ids = {"7239319209"}, names = {"ohio"}}, nf_rivals = {ids = {"17625359962"}, names = {"rivals"}}
    };
local function f5be6f8323(fb37a03)
    local ef4dac9154 = f012a0[tostring(fb37a03 or "")];
    if not ef4dac9154 then
        return true
    end;
    local b51e7 = tostring(game.PlaceId);
    for b738e7ca5, ac93c9 in ipairs(ef4dac9154.ids or {}) do
        if b51e7 == tostring(ac93c9) then
            return true
        end
    end;
    local a219e8, abf064bf = pcall(function()
        return game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name
    end);
    if a219e8 and abf064bf then
        local fc0c33629d = string.lower(tostring(abf064bf));
        for f1ff83aad, c222f38a in ipairs(ef4dac9154.names or {}) do
            if string.find(fc0c33629d, string.lower(tostring(c222f38a)), 1, true) then
                return true
            end
        end
    end;
    return false
end;
local function a4dd1543(b55f4e85)
    local d7698a742;
    pcall(function()
        if type(gethui) == "function" then
            d7698a742 = gethui()
        end
    end);
    if not d7698a742 then
        d7698a742 = game:GetService("CoreGui")
    end;
    local cc07922 = Instance.new("ScreenGui");
    cc07922.Name = "NFWrongServer";
    cc07922.IgnoreGuiInset = true;
    cc07922.ResetOnSpawn = false;
    cc07922.DisplayOrder = 300;
    pcall(function() cc07922.Parent = d7698a742
    end);
    if not cc07922.Parent then
        pcall(function() cc07922.Parent = e0fabd6db:FindFirstChild("PlayerGui")
        end)
    end;
    if not cc07922.Parent then
        pcall(function() cc07922:Destroy()
        end);
        return
    end;
    local f3eaa5a7 = Instance.new("Frame");
    f3eaa5a7.Size = UDim2.new(0, 320, 0, 320);
    f3eaa5a7.Position = UDim2.new(0.5, 0, 0.44, 0);
    f3eaa5a7.AnchorPoint = Vector2.new(0.5, 0.5);
    f3eaa5a7.BackgroundColor3 = Color3.fromRGB(10, 13, 20);
    f3eaa5a7.BackgroundTransparency = 0.05;
    f3eaa5a7.BorderSizePixel = 0;
    f3eaa5a7.Parent = cc07922;
    local bc8941a699 = Instance.new("UICorner");
    bc8941a699.CornerRadius = UDim.new(1, 0);
    bc8941a699.Parent = f3eaa5a7;
    local bf8ed629 = Instance.new("UIStroke");
    bf8ed629.Color = Color3.fromRGB(255, 176, 32);
    bf8ed629.Thickness = 2;
    bf8ed629.Parent = f3eaa5a7;
    local be890d1 = Instance.new("TextLabel");
    be890d1.Size = UDim2.new(1, 0, 0, 96);
    be890d1.Position = UDim2.new(0, 0, 0, 46);
    be890d1.BackgroundTransparency = 1;
    be890d1.Text = "⚠";
    be890d1.TextSize = 68;
    be890d1.Font = Enum.Font.GothamBold;
    be890d1.TextColor3 = Color3.fromRGB(255, 176, 32);
    be890d1.Parent = f3eaa5a7;
    local c91f97e615 = Instance.new("TextLabel");
    c91f97e615.Size = UDim2.new(1, 0, 0, 30);
    c91f97e615.Position = UDim2.new(0, 0, 0, 148);
    c91f97e615.BackgroundTransparency = 1;
    c91f97e615.Text = "错误代码:277";
    c91f97e615.TextSize = 22;
    c91f97e615.Font = Enum.Font.GothamBold;
    c91f97e615.TextColor3 = Color3.fromRGB(255, 196, 70);
    c91f97e615.Parent = f3eaa5a7;
    local c2887 = Instance.new("TextLabel");
    c2887.Size = UDim2.new(1, - 28, 0, 28);
    c2887.Position = UDim2.new(0, 14, 0, 184);
    c2887.BackgroundTransparency = 1;
    c2887.Text = "该代码不属于该服务器";
    c2887.TextSize = 18;
    c2887.TextWrapped = true;
    c2887.Font = Enum.Font.GothamMedium;
    c2887.TextColor3 = Color3.fromRGB(240, 243, 248);
    c2887.Parent = f3eaa5a7;
    local e32f4708 = Instance.new("TextLabel");
    e32f4708.Size = UDim2.new(1, - 36, 0, 44);
    e32f4708.Position = UDim2.new(0, 18, 0, 214);
    e32f4708.BackgroundTransparency = 1;
    e32f4708.Text = "请换用当前服务器对应的加载码";
    e32f4708.TextSize = 13;
    e32f4708.TextWrapped = true;
    e32f4708.Font = Enum.Font.GothamMedium;
    e32f4708.TextColor3 = Color3.fromRGB(150, 158, 172);
    e32f4708.Parent = f3eaa5a7;
    local dccf874c = Instance.new("TextButton");
    dccf874c.Size = UDim2.new(0, 92, 0, 34);
    dccf874c.Position = UDim2.new(0.5, - 46, 0, 270);
    dccf874c.BackgroundColor3 = Color3.fromRGB(36, 40, 50);
    dccf874c.BorderSizePixel = 0;
    dccf874c.Text = "关闭";
    dccf874c.TextSize = 14;
    dccf874c.Font = Enum.Font.GothamMedium;
    dccf874c.TextColor3 = Color3.fromRGB(230, 234, 240);
    dccf874c.Parent = f3eaa5a7;
    local abd25 = Instance.new("UICorner");
    abd25.CornerRadius = UDim.new(0, 8);
    abd25.Parent = dccf874c;
    dccf874c.MouseButton1Click:Connect(function() pcall(function() cc07922:Destroy()
        end)
    end);
    local e60b06b6 = "";
    pcall(function() e60b06b6 = tostring(game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name or "")
    end);
    pcall(function()
        local c154e2aa25 = game:GetService("HttpService"):JSONEncode({uid = tostring(e0fabd6db.UserId), place = tostring(game.PlaceId), place_name = e60b06b6,
            script = tostring(b55f4e85 or "")});
        local f5683 = "https://xiaodaili.top/nfapi/api/v1/game/mismatch";
        if type(syn) == "table" and syn.request then
            syn.request({Url = f5683, Method = "POST", Headers = {["Content-Type"] = "application/json"}, Body = c154e2aa25})
        elseif type(http) == "table" and http.request then
            http.request({Url = f5683, Method = "POST", Headers = {["Content-Type"] = "application/json"}, Body = c154e2aa25})
        elseif type(request) == "function" then
            request({Url = f5683, Method = "POST", Headers = {["Content-Type"] = "application/json"}, Body = c154e2aa25})
        end
    end)
end;
local a22e1a0a6 = tostring(fb15c7ba4.title or "NF");
local db902462 = tostring(fb15c7ba4.author or "小代理");
local d9c8b3 = fb15c7ba4.welcome;
local a6b5c = tostring(fb15c7ba4.bg or "");
local c6d246 = fb15c7ba4.btn;
local cd78895d =(type(fb15c7ba4.feats) == "table") and fb15c7ba4.feats or {};
local c36a78d8 = {"https://xiaodaili.top/nfapi/lib/windui.lua", "https://xiaodaili.top/pycard/api/v1/uilib",
    "https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua", "https://cdn.jsdelivr.net/gh/Footagesus/WindUI@main/dist/main.lua",
    "https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"};
local f1576c625 = c36a78d8[1];
local bd604 = {"https://xiaodaili.top/pycard/assets/bg1.jpg", "https://xiaodaili.top/pycard/assets/bg2.jpg", "https://xiaodaili.top/pycard/assets/bg3.jpg",
    "https://xiaodaili.top/pycard/assets/bg4.jpg"};
local cbf80cdfb1;
local e7a26b9c6b;
local d811a421;
local cf4f7;
local function e1260f(e74045ba, a93878) pcall(function() f854e722:SetCore("SendNotification", {Title = a22e1a0a6, Text = tostring(e74045ba), Duration = a93878 or 4}
    )
    end)
end;
local fa06f1c = {slow = false, fps = 60, frames = 0, t0 = os.clock(), lowAt = 0, highAt = 0};
getgenv().__NFPerf = fa06f1c;
getgenv().__NFSlow = false;
b96b2ecd.Heartbeat:Connect(function() fa06f1c.frames = fa06f1c.frames + 1;
    local ca0f5 = os.clock();
    local e53e7d6ba = ca0f5 - fa06f1c.t0;
    if e53e7d6ba >= 1 then
        fa06f1c.fps = math.floor(fa06f1c.frames / e53e7d6ba);
        fa06f1c.frames = 0;
        fa06f1c.t0 = ca0f5;
        if fa06f1c.fps < 26 then
            fa06f1c.lowAt = fa06f1c.lowAt + 1;
            if fa06f1c.lowAt >= 3 and not fa06f1c.slow then
                fa06f1c.slow = true;
                getgenv().__NFSlow = true;
                pcall(function() e1260f("NF：检测到卡顿，已自动降频保护", 6)
                end)
            end
        else
            fa06f1c.lowAt = 0
        end;
        if fa06f1c.fps > 42 then
            fa06f1c.highAt = fa06f1c.highAt + 1;
            if fa06f1c.highAt >= 5 and fa06f1c.slow then
                fa06f1c.slow = false;
                getgenv().__NFSlow = false;
                fa06f1c.highAt = 0;
                pcall(function() e1260f("NF：帧率恢复，已解除降频", 4)
                end)
            end
        else
            fa06f1c.highAt = 0
        end
    end
end);
local e612101b6 = game:GetService("CoreGui");
local function bd93b2(b8f421fe)
    local af6d5b, e2c84, c2f9cb3642 = b8f421fe:ToHSV();
    if c2f9cb3642 < 0.18 and e2c84 < 0.6 then
        af6d5b, e2c84, c2f9cb3642 = 215 / 360, math.min(0.5, e2c84 + 0.24), math.max(0.02, c2f9cb3642 * 0.92)
    elseif e2c84 < 0.15 then
        af6d5b, e2c84 = 215 / 360, 0.09
    elseif(af6d5b >= 346 / 360 or af6d5b <= 4 / 360) and e2c84 > 0.35 and c2f9cb3642 >= 0.78 then
        af6d5b, e2c84 = 187 / 360, math.min(0.55, e2c84)
    elseif af6d5b >= 300 / 360 and af6d5b <= 345 / 360 then
        af6d5b, e2c84 = 187 / 360, math.min(0.85, e2c84)
    elseif af6d5b >= 265 / 360 and af6d5b < 300 / 360 then
        af6d5b, e2c84 = 212 / 360, math.min(0.82, e2c84)
    elseif af6d5b >= 240 / 360 and af6d5b < 265 / 360 then
        af6d5b, e2c84 = 212 / 360, math.min(0.8, e2c84)
    elseif af6d5b >= 90 / 360 and af6d5b < 175 / 360 then
        af6d5b, e2c84 = 158 / 360, math.min(0.82, e2c84)
    elseif af6d5b >= 25 / 360 and af6d5b < 90 / 360 then
        af6d5b, e2c84 = 38 / 360, math.min(1, e2c84 * 0.95)
    end;
    return Color3.fromHSV(af6d5b, e2c84, c2f9cb3642)
end;
local function a0f1786069(ee271)
    if typeof(ee271) ~= "Instance" then
        return
    end;
    if ee271:IsA("GuiObject") then
        pcall(function() ee271.BackgroundColor3 = bd93b2(ee271.BackgroundColor3)
        end)
    end;
    if ee271:IsA("TextLabel") or ee271:IsA("TextButton") or ee271:IsA("TextBox") then
        pcall(function() ee271.TextColor3 = bd93b2(ee271.TextColor3);
            ee271.TextStrokeColor3 = bd93b2(ee271.TextStrokeColor3)
        end)
    end;
    if ee271:IsA("TextBox") then
        pcall(function() ee271.PlaceholderColor3 = bd93b2(ee271.PlaceholderColor3)
        end)
    end;
    if ee271:IsA("ImageLabel") or ee271:IsA("ImageButton") then
        pcall(function() ee271.ImageColor3 = bd93b2(ee271.ImageColor3)
        end)
    end;
    if ee271:IsA("UIStroke") then
        pcall(function() ee271.Color = bd93b2(ee271.Color)
        end)
    end;
    if ee271:IsA("UIGradient") then
        pcall(function()
            local f310db3 = {};
            for a9cc58e, fd1b7c719 in ipairs(ee271.Color.Keypoints) do
                table.insert(f310db3, ColorSequenceKeypoint.new(fd1b7c719.Time, bd93b2(fd1b7c719.Value)))
            end;
            ee271.Color = ColorSequence.new(f310db3)
        end)
    end
end;
local function cbcd4(b516b7c)
    if typeof(b516b7c) ~= "Instance" then
        return
    end;
    for eb6663, ecbf9ccdb6 in ipairs(b516b7c:GetDescendants()) do
        a0f1786069(ecbf9ccdb6)
    end;
    b516b7c.DescendantAdded:Connect(function(e307ce0b) task.defer(function() a0f1786069(e307ce0b)
        end)
    end)
end;
local function e659c65e0(d187bec0)
    local c10908e1d4 = {};
    local ea9ddf5ad, aa93d3f4f = pcall(function()
        return d187bec0:GetChildren()
    end);
    if ea9ddf5ad then
        for f6bb74125e, c364a02 in ipairs(aa93d3f4f) do
            c10908e1d4[c364a02] = true
        end
    end;
    return c10908e1d4
end;
local function b700b(a7e2d8, b2619)
    local cb49649370 = {};
    local ea970f1, f287160914 = pcall(function()
        return a7e2d8:GetChildren()
    end);
    if ea970f1 then
        for f84b6957cb, da489d in ipairs(f287160914) do
            if not b2619[da489d] and(da489d:IsA("LayerCollector") or da489d:IsA("GuiBase2d") or da489d:IsA("Folder")) then
                table.insert(cb49649370, da489d)
            end
        end
    end;
    return cb49649370
end;
;
function e7a26b9c6b(fa35c2f36, a6fda)
    local e0f37 = game:GetService("Players");
    local ab09bbfd = game:GetService("ReplicatedStorage");
    local b90a1 = game:GetService("RunService");
    local c0588ff = game:GetService("UserInputService");
    local f90abcd5fb = game:GetService("GuiService");
    local bfe89a = game:GetService("ContextActionService");
    local a88b0 = game:GetService("HttpService");
    local dbe952e6 = game:GetService("Workspace");
    local bc221db1 = e0f37.LocalPlayer;
    if not bc221db1 then
        e0f37:GetPropertyChangedSignal("LocalPlayer"):Wait();
        bc221db1 = e0f37.LocalPlayer
    end;
    local function d4911fb7c()
        local cdca04;
        pcall(function()
            if type(gethui) == "function" then
                cdca04 = gethui()
            end
        end);
        if cdca04 then
            return cdca04
        end;
        pcall(function() cdca04 = game:FindService("CoreGui")
        end);
        if cdca04 then
            return cdca04
        end;
        pcall(function() cdca04 = bc221db1:WaitForChild("PlayerGui", 5)
        end);
        if cdca04 then
            return cdca04
        end;
        pcall(function() cdca04 = bc221db1:FindFirstChild("PlayerGui")
        end);
        return cdca04
    end;
    local e15a56 = d4911fb7c();
    local ba16efa = ab09bbfd:FindFirstChild("Remote");
    if not ba16efa then
        pcall(function() ba16efa = ab09bbfd:WaitForChild("Remote", 3)
        end)
    end;
    local f2c0245 = ba16efa and ba16efa:FindFirstChild("PlayerEvent");
    local dc8505 = ba16efa and ba16efa:FindFirstChild("PlayerFunc");
    local c1aeb = {["红色"] = Color3.fromRGB(255, 72, 90),["橙色"] = Color3.fromRGB(255, 150, 60),["黄色"] = Color3.fromRGB(255, 205, 90),["绿色"] = Color3.fromRGB(60,
        220, 150),["青色"] = Color3.fromRGB(0, 229, 255),["蓝色"] = Color3.fromRGB(60, 140, 255),["紫色"] = Color3.fromRGB(150, 110, 255),["粉色"] = Color3.fromRGB(255, 120,
        190),["白色"] = Color3.fromRGB(255, 255, 255),["黑色"] = Color3.fromRGB(6, 10, 18)};
    local function e94a762f(a8997f60c) a8997f60c = a8997f60c or 5;
        return Color3.fromHSV((tick() % a8997f60c) / a8997f60c, 1, 1)
    end;
    local function bd57748(c293b07d38)
        if c293b07d38 == "彩虹色" then
            return e94a762f()
        end;
        return c1aeb[c293b07d38] or Color3.fromRGB(255, 0, 0)
    end;
    local function ec522a(e64943e3) e64943e3 = e64943e3 or bc221db1;
        local af604cf713 = e64943e3.Character;
        if not af604cf713 then
            return
        end;
        local eecf68fa3d = af604cf713:FindFirstChildOfClass("Humanoid");
        local e6fd97d07 = af604cf713:FindFirstChild("HumanoidRootPart") or af604cf713:FindFirstChild("Torso") or af604cf713:FindFirstChild("UpperTorso");
        if not eecf68fa3d or not e6fd97d07 then
            return
        end;
        return af604cf713, eecf68fa3d, e6fd97d07
    end;
    local function d2b52579cf(b0cae64)
        local d07ed5baaa, d65f6d2 = ec522a(b0cae64);
        return d65f6d2 ~= nil and d65f6d2.Health > 0
    end;
    local function b6cb3fcded(b676c1e)
        return b676c1e and b676c1e.Team and b676c1e.Team.Name or "Civilian"
    end;
    local function bb4110d55e()
        local fd53ed20, e3f49 = ec522a(bc221db1);
        if not fd53ed20 or not e3f49 then
            return
        end;
        local d9bd5ad7 = fd53ed20:FindFirstChildOfClass("Tool");
        if d9bd5ad7 then
            return d9bd5ad7
        end;
        local cc2fda = bc221db1:FindFirstChild("Backpack");
        if not cc2fda then
            return
        end;
        for c56ebbe, d44a5e2b84 in ipairs(cc2fda:GetChildren()) do
            if d44a5e2b84:IsA("Tool") then
                e3f49:EquipTool(d44a5e2b84);
                task.wait(0.1);
                return fd53ed20:FindFirstChildOfClass("Tool")
            end
        end
    end;
    if not a6fda then
        return
    end;
    local de92a = "NF_Settings.txt";
    local b2c86589 = {randomBg = true, borderColor = nil, isBorderRainbow = true, borderEnabled = false};
    local function b00fe43d()
        local a2d10e0, e14b95 = pcall(function()
            return readfile(de92a)
        end);
        if a2d10e0 and e14b95 then
            local e6fdf527, ac3ce = pcall(function()
                return a88b0:JSONDecode(e14b95)
            end);
            if e6fdf527 and type(ac3ce) == "table" then
                for b7f271, b339181 in pairs(ac3ce) do
                    b2c86589[b7f271] = b339181
                end
            end
        end
    end;
    local function bff3a5() pcall(function() writefile(de92a, a88b0:JSONEncode(b2c86589))
        end)
    end;
    b00fe43d();
    local f4b3f9bb9 = {"https://xiaodaili.top/nfapi/lib/bg/m1.jpg", "https://xiaodaili.top/nfapi/lib/bg/m2.jpg", "https://xiaodaili.top/nfapi/lib/bg/m3.jpg",
        "https://xiaodaili.top/nfapi/lib/bg/m4.jpg", "https://xiaodaili.top/nfapi/lib/bg/m5.jpg", "https://xiaodaili.top/nfapi/lib/bg/m6.jpg"};
    local ba603;
    local c32a2f338;
    local c536d3c;
    local d10e82364 = false;
    local df7ce9d = nil;
    local function d78be655(cf8bac94, a93cee7)
        local cebe8ff4e3 = ba603 and ba603.UIElements and ba603.UIElements.Main;
        if not cebe8ff4e3 then
            return
        end;
        local d3a13c7f9b = cebe8ff4e3:FindFirstChild("MainBorder");
        if not d3a13c7f9b then
            return
        end;
        local b5b36 = d3a13c7f9b:FindFirstChild("BorderGradient");
        if not b5b36 then
            return
        end;
        d3a13c7f9b.Enabled = b2c86589.borderEnabled;
        if c536d3c then
            c536d3c:Disconnect();
            c536d3c = nil
        end;
        if a93cee7 then
            b5b36.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromHex("FF0000")), ColorSequenceKeypoint.new(0.16, Color3.fromHex("F9A006")),
                ColorSequenceKeypoint.new(0.33, Color3.fromHex("F9A006")), ColorSequenceKeypoint.new(0.5, Color3.fromHex("17E89B")), ColorSequenceKeypoint.new(0.66,
                Color3.fromHex("1979E6")), ColorSequenceKeypoint.new(0.83, Color3.fromHex("0C3D76")), ColorSequenceKeypoint.new(1, Color3.fromHex("82E1EE"))});
            c536d3c = b90a1.Heartbeat:Connect(function()
                if b5b36.Parent then
                    b5b36.Rotation =(b5b36.Rotation + 1.5) % 360
                end
            end);
            b2c86589.isBorderRainbow = true;
            b2c86589.borderColor = nil
        else
            local e30a9 = cf8bac94 or Color3.new(1, 1, 1);
            d3a13c7f9b.Color = e30a9;
            b5b36.Color = ColorSequence.new(e30a9);
            b5b36.Rotation = 0;
            b2c86589.isBorderRainbow = false;
            b2c86589.borderColor = nil
        end;
        bff3a5()
    end;
    local aad89 = {stamina = false, food = false, combatBlock = false, ghost = false, noRagdoll = false, noFallDamage = false, antiPrisonPull = false, autoMoney = false,
        infiniteAmmo = false, rapidFire = false, farmer = false, taxi = false, bus = false, autoMission = false, autoHack = false, golf = false, autoCuff = false};
    local fd9b465076;
    local ecaa746;
    local f2525;
    pcall(function()
        local c5ba51 = bc221db1:FindFirstChild("PlayerScripts") or bc221db1:WaitForChild("PlayerScripts", 2.5);
        local a3825fa2 = c5ba51 and(c5ba51:FindFirstChild("Framework") or c5ba51:WaitForChild("Framework", 2.5));
        if a3825fa2 then
            local b85a058776 = a3825fa2:FindFirstChild("Character");
            if b85a058776 then
                fd9b465076 = require(b85a058776)
            end;
            local c6b5f71d4 = a3825fa2:FindFirstChild("Core");
            if c6b5f71d4 then
                ecaa746 = require(c6b5f71d4)
            end
        end;
        local bbb3010 = a3825fa2:FindFirstChild("Character");
        local efc8824ae3 = bbb3010 and bbb3010:FindFirstChild("Inventory");
        if efc8824ae3 then
            f2525 = require(efc8824ae3)
        end
    end);
    local function d772b1fa8c() b90a1.Heartbeat:Connect(function()
            if ecaa746 then
                if aad89.stamina then
                    pcall(function() ecaa746.stamina = 100
                    end)
                end;
                if aad89.food then
                    pcall(function() ecaa746.food = 100
                    end)
                end
            end;
            if aad89.infiniteAmmo then
                local dfee40 = dbe952e6:FindFirstChild("Characters") and dbe952e6.Characters:FindFirstChild(bc221db1.Name);
                if dfee40 then
                    for b9323ef1, fbfa6904 in ipairs(dfee40:GetChildren()) do
                        local d080d1d8 = fbfa6904:FindFirstChild("Config");
                        if d080d1d8 then
                            local c5897 = d080d1d8:FindFirstChild("Ammo");
                            local deeab4b1 = d080d1d8:FindFirstChild("TotalAmmo");
                            if c5897 then
                                c5897.Value = math.huge
                            end;
                            if deeab4b1 then
                                deeab4b1.Value = math.huge
                            end
                        end
                    end
                end
            end
        end)
    end;
    d772b1fa8c();
    local function cb030()
        if not aad89.rapidFire or not getgc then
            return
        end;
        for b55d5d8, b0683e8 in pairs(getgc(true)) do
            if type(b0683e8) == "table" then
                if rawget(b0683e8, "SHOOT_MODE") ~= nil then
                    rawset(b0683e8, "SHOOT_MODE", 2)
                end;
                if rawget(b0683e8, "RPM") ~= nil then
                    rawset(b0683e8, "RPM", math.huge)
                end
            end
        end
    end;
    local c2666d;
    local function eebf0(bb51716c) aad89.combatBlock = bb51716c;
        if bb51716c and not c2666d and hookmetamethod and newcclosure then
            c2666d = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
                local aeecb779e = {...};
                local b1649fe = getnamecallmethod();
                if aad89.combatBlock and b1649fe == "FireServer" and aeecb779e[1] == "combatMode" then
                    return nil
                end;
                return c2666d(self, ...)
            end))
        end
    end;
    local e082cfc3a = {};
    local d92f75bd3;
    local ecc57ee9;
    local f6f0a4c50;
    local da070a1;
    local c26fbb97b4 = false;
    local f26d68e1 = false;
    local a553fc = UDim2.new(0, 100, 0.5, - 25);
    local function d6d59()
        for a934dc, fe57d35e5 in ipairs(e082cfc3a) do
            pcall(function() fe57d35e5:Disconnect()
            end)
        end;
        e082cfc3a = {}
    end;
    local function dc0dfb12(a47472e, a20c7ea)
        if not a47472e then
            return
        end;
        pcall(function() a47472e:SetAttribute("Invisible", a20c7ea or nil);
            for e0df1ae, b444487 in ipairs(a47472e:GetDescendants()) do
                if b444487:IsA("BasePart") and b444487.Name ~= "HumanoidRootPart" then
                    b444487.LocalTransparencyModifier = a20c7ea and 0.55 or 0;
                    b444487.Material = a20c7ea and Enum.Material.ForceField or Enum.Material.SmoothPlastic
                elseif b444487:IsA("Decal") and b444487.Name == "face" then
                    b444487.Transparency = a20c7ea and 0.55 or 0
                end
            end
        end)
    end;
    local function bbdd4a993()
        if not f6f0a4c50 then
            return
        end;
        f6f0a4c50.Text = aad89.ghost and "隐身: 开" or "隐身: 关";
        f6f0a4c50.TextColor3 = aad89.ghost and Color3.fromRGB(23, 232, 155) or Color3.fromRGB(255, 0, 0)
    end;
    local function c01a3dcb(c592191bb) aad89.ghost = c592191bb;
        local eae34b256 = bc221db1.Character;
        if not eae34b256 then
            return
        end;
        if c592191bb then
            pcall(function()
                local c1245e84 = ab09bbfd:FindFirstChild("Stuff");
                local c39d983 = c1245e84 and c1245e84:FindFirstChild("Locations");
                local a08114f39 = c39d983 and c39d983:GetChildren()[1] or nil;
                if dc8505 then
                    dc8505:InvokeServer("hideCharacterLocation", a08114f39)
                end
            end);
            if f2525 and f2525.canEquipSlot then
                pcall(function() f2525.canEquipSlot(true)
                end)
            end;
            if fd9b465076 and fd9b465076.lockHumanoidState then
                pcall(function() fd9b465076.lockHumanoidState("ghostMode", nil)
                end)
            end;
            pcall(function() f90abcd5fb.TouchControlsEnabled = true;
                bfe89a:UnbindAction("LoadingGuiNoResetOnDeath");
                bfe89a:UnbindAction("DisableCameraMovementNoResetOnDeath")
            end);
            dc0dfb12(eae34b256, true);
            d6d59();
            if d92f75bd3 then
                d92f75bd3:Disconnect()
            end;
            d92f75bd3 = b90a1.RenderStepped:Connect(function()
                if aad89.ghost and bc221db1.Character then
                    dc0dfb12(bc221db1.Character, true)
                end
            end)
        else
            if d92f75bd3 then
                d92f75bd3:Disconnect();
                d92f75bd3 = nil
            end;
            d6d59();
            pcall(function()
                if dc8505 then
                    dc8505:InvokeServer("hideCharacterLocation", false)
                end
            end);
            dc0dfb12(eae34b256, false)
        end;
        bbdd4a993()
    end;
    local function ddf20bf250()
        if da070a1 then
            da070a1:Disconnect();
            da070a1 = nil
        end;
        if ecc57ee9 then
            ecc57ee9:Destroy();
            ecc57ee9 = nil;
            f6f0a4c50 = nil
        end
    end;
    local function b1376089f0() ddf20bf250();
        if not f26d68e1 then
            return
        end;
        ecc57ee9 = Instance.new("ScreenGui");
        ecc57ee9.Name = "GhostQuickSwitch";
        ecc57ee9.ResetOnSpawn = false;
        ecc57ee9.Parent = e15a56 or d4911fb7c();
        f6f0a4c50 = Instance.new("TextButton");
        f6f0a4c50.Size = UDim2.new(0, 80, 0, 35);
        f6f0a4c50.Position = a553fc;
        f6f0a4c50.BackgroundColor3 = Color3.fromRGB(14, 18, 23);
        f6f0a4c50.BackgroundTransparency = 0.4;
        f6f0a4c50.BorderSizePixel = 0;
        f6f0a4c50.Font = Enum.Font.GothamSemibold;
        f6f0a4c50.TextSize = 12;
        f6f0a4c50.Parent = ecc57ee9;
        f6f0a4c50.Active = not c26fbb97b4;
        f6f0a4c50.Draggable = not c26fbb97b4;
        local d796f9 = Instance.new("UICorner");
        d796f9.CornerRadius = UDim.new(0, 8);
        d796f9.Parent = f6f0a4c50;
        local b0ed339aab = Instance.new("UIStroke");
        b0ed339aab.Name = "RainbowStroke";
        b0ed339aab.Thickness = 1.5;
        b0ed339aab.Parent = f6f0a4c50;
        bbdd4a993();
        da070a1 = b90a1.RenderStepped:Connect(function()
            if b0ed339aab.Parent then
                b0ed339aab.Color = e94a762f(5)
            end
        end);
        f6f0a4c50.MouseButton1Click:Connect(function() c01a3dcb(not aad89.ghost)
        end);
        f6f0a4c50:GetPropertyChangedSignal("Position"):Connect(function()
            if not c26fbb97b4 then
                a553fc = f6f0a4c50.Position
            end
        end)
    end;
    local a4f93;
    local f48b06a;
    local c3b646;
    pcall(function()
        local f3f236944 = getrawmetatable(game);
        c3b646 = f3f236944.__namecall;
        setreadonly(f3f236944, false);
        f3f236944.__namecall = newcclosure(function(self, ...)
            local c910fd43 = {...};
            local be598a1ba = getnamecallmethod();
            if aad89.noFallDamage and be598a1ba == "FireServer" and tostring(self) == "PlayerEvent" and c910fd43[1] == "takeDamage" then
                return nil
            end;
            return c3b646(self, ...)
        end);
        setreadonly(f3f236944, true)
    end);
    local d104ab26;
    local a03ec18;
    pcall(function()
        local e1db6355d3 = require(ab09bbfd.Modules.Ragdoll);
        d104ab26 = e1db6355d3.activate;
        a03ec18 = e1db6355d3.activateServer;
        e1db6355d3.activate = function(fc00ed9cf1, a6055, a382b6, ...)
            if aad89.noRagdoll and a6055 then
                return
            end;
            return d104ab26(fc00ed9cf1, a6055, a382b6, ...)
        end;
        if a03ec18 then
            e1db6355d3.activateServer = function(a6e8bf15cd, ee21b, fccce, ...)
                if aad89.noRagdoll and ee21b then
                    return
                end;
                return a03ec18(a6e8bf15cd, ee21b, fccce, ...)
            end
        end
    end);
    local function e766768a1a(c1f72d0f) aad89.antiPrisonPull = c1f72d0f;
        pcall(function()
            local e85a4 = require(ab09bbfd.Modules.Algorithms);
            if c1f72d0f and not a4f93 then
                a4f93 = e85a4.charPivotTo;
                e85a4.charPivotTo = function()
                    return nil
                end
            elseif not c1f72d0f and a4f93 then
                e85a4.charPivotTo = a4f93;
                a4f93 = nil
            end
        end);
        pcall(function()
            if not ecaa746 then
                return
            end;
            if c1f72d0f and not f48b06a then
                f48b06a = ecaa746.notify;
                ecaa746.notify = function(ee4334c)
                    if ee4334c and ee4334c.message and string.find(ee4334c.message, "You can't leave prison yet") then
                        return nil
                    end;
                    return f48b06a(ee4334c)
                end
            elseif not c1f72d0f and f48b06a then
                ecaa746.notify = f48b06a;
                f48b06a = nil
            end
        end)
    end;
    local function f4d8eae02d(bc08cf5)
        if not bc08cf5 or not bc08cf5.Parent then
            return
        end;
        local e6c646 = bc08cf5.Parent;
        if e6c646:IsA("BasePart") then
            return e6c646.Position
        end;
        if e6c646:IsA("Attachment") then
            return e6c646.WorldPosition
        end;
        if e6c646:IsA("Model") then
            local ddd606b80 = e6c646.PrimaryPart or e6c646:FindFirstChildWhichIsA("BasePart");
            if ddd606b80 then
                return ddd606b80.Position
            end
        end
    end;
    local function c1044e42(ba8b05)
        if not ba8b05 then
            return
        end;
        pcall(function()
            if fireproximityprompt then
                fireproximityprompt(ba8b05, 0)
            else
                ba8b05.HoldDuration = 0;
                ba8b05:InputHoldBegin();
                task.wait(0.1);
                ba8b05:InputHoldEnd()
            end
        end)
    end;
    local function eb4e961(cb669)
        local d30118, c473b3, f9cf0d = ec522a(bc221db1);
        if not d30118 or not f9cf0d or not cb669 then
            return
        end;
        local bebe7f5 = CFrame.new(cb669 + Vector3.new(0, 3, 0));
        d30118:PivotTo(bebe7f5);
        pcall(function()
            if f2c0245 then
                local a0e5bcc67 =((d30118:GetAttribute("CharPivotToId") or 0) + 1) % 100;
                d30118:SetAttribute("CharPivotToId", a0e5bcc67);
                f2c0245:FireServer("charPivotTo", bebe7f5, d30118, a0e5bcc67)
            end
        end)
    end;
    local function e6befa0() task.spawn(function()
            while true do
                if aad89.autoMoney then
                    local ffa2308d, ad201, c222e04eea = ec522a(bc221db1);
                    if c222e04eea then
                        local db6d6f, a75f6c259;
                        for a8f2980e8, a85906db1 in ipairs(dbe952e6:GetDescendants()) do
                            if a85906db1:IsA("ProximityPrompt") and(a85906db1.Name == "CashDrop" or a85906db1.Name == "GetItem") then
                                local ad9379 = f4d8eae02d(a85906db1);
                                if ad9379 then
                                    local f75f151 =(c222e04eea.Position - ad9379).Magnitude;
                                    if not a75f6c259 or f75f151 < a75f6c259 then
                                        a75f6c259 = f75f151;
                                        db6d6f = a85906db1
                                    end
                                end
                            end
                        end;
                        if db6d6f and a75f6c259 and a75f6c259 < 60 then
                            if a75f6c259 > 8 then
                                eb4e961(f4d8eae02d(db6d6f));
                                task.wait(0.3)
                            end;
                            c1044e42(db6d6f)
                        end
                    end
                end;
                task.wait(0.3)
            end
        end)
    end;
    e6befa0();
    local f1eaa3f = {missionInterval = 2, priorityHighReward = false, taxiSafe = false, taxiDelayMode = "随机时间", taxiOrigin = nil};
    local function ea594b()
        if not getgc then
            return
        end;
        for d86be2c9, adb37141d in pairs(getgc(true)) do
            if type(adb37141d) == "table" and rawget(adb37141d, "teamJobs") then
                return adb37141d.teamJobs
            end
        end
    end;
    local function a8397a826()
        if bc221db1:GetAttribute("Mission") then
            return true
        end;
        local e089f42 = ea594b();
        if e089f42 then
            for e9de4e1a, beeb1b6 in pairs(e089f42) do
                if beeb1b6.joined then
                    return true
                end
            end
        end;
        return false
    end;
    local function b2c6c7d()
        local e766c60 = ea594b();
        if not e766c60 then
            return
        end;
        local af3e26, d06fe = nil, - math.huge;
        for bf5fe742, e3ec62c16 in pairs(e766c60) do
            if not e3ec62c16.joined then
                if not f1eaa3f.priorityHighReward then
                    return bf5fe742
                end;
                local dee251fee =(e3ec62c16.profitability or 1) * 1000000 +(e3ec62c16.reward or 0);
                if dee251fee > d06fe then
                    d06fe = dee251fee;
                    af3e26 = bf5fe742
                end
            end
        end;
        return af3e26
    end;
    local function b10150() task.spawn(function()
            while true do
                if aad89.autoMission and dc8505 and not a8397a826() then
                    local f2e35bba = b2c6c7d();
                    if f2e35bba then
                        pcall(function() dc8505:InvokeServer("talkToMission", tostring(f2e35bba) .. "join")
                        end)
                    end
                end;
                task.wait(f1eaa3f.missionInterval)
            end
        end)
    end;
    b10150();
    local function c26c08()
        local a125c = ab09bbfd:FindFirstChild("Gameplay");
        local a498273 = a125c and a125c:FindFirstChild("Missions");
        local afcd8171 = a498273 and a498273:FindFirstChild("Active");
        if afcd8171 then
            for f1b59b1, a29ce0d in ipairs(afcd8171:GetChildren()) do
                if a29ce0d.Name:find("^Farmer") then
                    for ab90e921c8, ba910d3bb4 in ipairs({"DropOff", "Target", "Goal"}) do
                        local a28bb321 = a29ce0d:FindFirstChild(ba910d3bb4);
                        if a28bb321 and a28bb321:IsA("BasePart") then
                            return a28bb321.Position
                        end;
                        if a28bb321 and a28bb321:IsA("ObjectValue") and a28bb321.Value and a28bb321.Value:IsA("BasePart") then
                            return a28bb321.Value.Position
                        end
                    end
                end
            end
        end
    end;
    local function a3a43ca() task.spawn(function()
            while true do
                if aad89.farmer then
                    local c30428eb02 = c26c08();
                    if c30428eb02 then
                        eb4e961(c30428eb02);
                        task.wait(0.4)
                    end;
                    local c065df512c, e9b2beaf7, ef157 = ec522a(bc221db1);
                    if ef157 then
                        local fc2f16e20e, dfbdd43ce;
                        for fd2c12549, a10d074c0 in ipairs(dbe952e6:GetDescendants()) do
                            if a10d074c0:IsA("ProximityPrompt") and a10d074c0.ActionText == "Pick Up" then
                                local a490198 = f4d8eae02d(a10d074c0);
                                if a490198 then
                                    local f3aceb6 =(ef157.Position - a490198).Magnitude;
                                    if not dfbdd43ce or f3aceb6 < dfbdd43ce then
                                        dfbdd43ce, fc2f16e20e = f3aceb6, a10d074c0
                                    end
                                end
                            end
                        end;
                        if fc2f16e20e then
                            c1044e42(fc2f16e20e)
                        end
                    end
                end;
                task.wait(0.3)
            end
        end)
    end;
    a3a43ca();
    local function c774e() task.spawn(function()
            local e617493456;
            while true do
                if aad89.taxi then
                    local c2db20153 = dbe952e6:FindFirstChild("Gameplay");
                    c2db20153 = c2db20153 and c2db20153:FindFirstChild("Entities");
                    c2db20153 = c2db20153 and c2db20153:FindFirstChild("ClientContent");
                    if c2db20153 and c2db20153:IsA("Model") then
                        local f47495 = c2db20153.PrimaryPart or c2db20153:FindFirstChildWhichIsA("BasePart");
                        local baf538399, ef26896, ade409c = ec522a(bc221db1);
                        if f47495 and ade409c then
                            local be8777 = f47495.Position;
                            local ece784c2 = e617493456 == nil or(be8777 - e617493456).Magnitude > 5;
                            if ece784c2 then
                                e617493456 = be8777;
                                if f1eaa3f.taxiSafe and f1eaa3f.taxiOrigin then
                                    ade409c.CFrame = CFrame.new(f1eaa3f.taxiOrigin);
                                    local d4f6af9c =(f1eaa3f.taxiOrigin - be8777).Magnitude;
                                    local f253b;
                                    if f1eaa3f.taxiDelayMode == "距离测算" then
                                        local faa63a38f = math.clamp(d4f6af9c, 2000, 6000);
                                        f253b = math.clamp(15 +(faa63a38f - 2000) / 4000 * 30 +(math.random() * 2 - 1), 15, 45)
                                    else
                                        f253b = d4f6af9c > 2000 and math.random(15, 45) or 15
                                    end;
                                    task.wait(f253b)
                                end;
                                ade409c.CFrame = CFrame.new(be8777)
                            end
                        end
                    end
                end;
                task.wait(0.5)
            end
        end)
    end;
    c774e();
    local function b0786()
        local ef4a2 = dbe952e6:FindFirstChild("Gameplay");
        local f43d7 = ef4a2 and ef4a2:FindFirstChild("Entities");
        local d29c8ac = f43d7 and f43d7:FindFirstChild("ClientContent");
        local c044d0 = d29c8ac and d29c8ac:GetChildren()[1];
        return c044d0 and c044d0:FindFirstChild("Area")
    end;
    local function da5447b9() task.spawn(function()
            while true do
                if aad89.bus then
                    local b4095c = b0786();
                    local a5aa95, e8865274, a833ac = ec522a(bc221db1);
                    if b4095c and e8865274 and a833ac then
                        local bd8ad6a6 = e8865274.SeatPart;
                        if bd8ad6a6 then
                            local e59c16 =((b4095c.CFrame * CFrame.new(17.5, 3, 6.5)) * CFrame.Angles(0, math.rad(270), 0)) * a833ac.CFrame:ToObjectSpace(bd8ad6a6.CFrame)
                                ;
                            bd8ad6a6.CFrame = e59c16;
                            bd8ad6a6.AssemblyLinearVelocity = Vector3.zero;
                            bd8ad6a6.AssemblyAngularVelocity = Vector3.zero;
                            task.wait(0.1);
                            e8865274.Sit = false
                        else
                            a833ac.CFrame =(b4095c.CFrame * CFrame.new(17.5, 3, 6.5)) * CFrame.Angles(0, math.rad(270), 0)
                        end;
                        task.wait(5)
                    end
                end;
                task.wait(1)
            end
        end)
    end;
    da5447b9();
    local d15a55 = {};
    local function d2ee4c11c() task.spawn(function()
            local function dce71a9(d4fbe3f)
                local ea0f14f = dbe952e6;
                for b6cfe6e5eb, f8b09821a in ipairs(d4fbe3f) do
                    ea0f14f = ea0f14f and ea0f14f:FindFirstChild(f8b09821a);
                    if not ea0f14f then
                        return
                    end
                end;
                return ea0f14f
            end;
            while true do
                if aad89.golf and dc8505 then
                    pcall(function() dc8505:InvokeServer("miniGolf", "createLobby");
                        task.wait(0.1);
                        dc8505:InvokeServer("miniGolf", "setLobbyBid", {bid = 500});
                        task.wait(0.1);
                        dc8505:InvokeServer("miniGolf", "setLobbyReady");
                        task.wait(4);
                        dc8505:InvokeServer("miniGolf", "shot");
                        task.wait(0.5);
                        local c54abda2 = dce71a9({"Gameplay", "Entities", "Content", bc221db1.Name});
                        local ab9d36b01 = dce71a9({"Gameplay", "Entities", "Content", "_Flag", "FlagPole", "Part"});
                        if c54abda2 and ab9d36b01 and c54abda2:IsA("BasePart") then
                            c54abda2.Position = ab9d36b01.Position
                        end
                    end)
                end;
                task.wait(aad89.golf and 5 or 1)
            end
        end)
    end;
    d2ee4c11c();
    local a9811eb = {auraEnabled = false, auraRange = 50, auraDamage = 5, auraInterval = 0.05, auraOnlyPolice = false, auraOnlyCivilian = false, auraCombatCheck = false,
        bulletEnabled = false, bulletFov = 360, bulletDistance = 300, bulletPart = "Head", bulletShowFov = true, bulletColor = "红色", bulletCombatCheck = false,
        bulletOnlyPolice = false, bulletOnlyCivilian = false};
    local function d3436216d6(d8ff238b6a, b7a22971a, ac005)
        if not d8ff238b6a or d8ff238b6a == bc221db1 then
            return false
        end;
        if b7a22971a then
            return d8ff238b6a.Team and d8ff238b6a.Team.Name == "Police"
        end;
        if ac005 then
            return d8ff238b6a.Team and d8ff238b6a.Team.Name == "Civilian"
        end;
        return true
    end;
    local function d4f2edcba(dbb8d53cd0, b479d5ffe)
        if not b479d5ffe then
            return true
        end;
        return dbb8d53cd0:GetAttribute("CombatMode") == true or dbb8d53cd0:GetAttribute("Pursuit") == true
    end;
    local e11ec2fd4e = 0;
    b90a1.Heartbeat:Connect(function()
        if not a9811eb.auraEnabled or not f2c0245 then
            return
        end;
        local f1e3c7407d = tick();
        if f1e3c7407d - e11ec2fd4e < a9811eb.auraInterval then
            return
        end;
        local f642a2b770, f204d24f, c640e17 = ec522a(bc221db1);
        if not c640e17 then
            return
        end;
        local ca3746, c8ef644;
        for cfa1987, d93b25 in ipairs(e0f37:GetPlayers()) do
            if d3436216d6(d93b25, a9811eb.auraOnlyPolice, a9811eb.auraOnlyCivilian) and d2b52579cf(d93b25) and d4f2edcba(d93b25, a9811eb.auraCombatCheck) then
                local bed44, cf9629, b53f12a = ec522a(d93b25);
                if b53f12a then
                    local f6b98cc8 =(b53f12a.Position - c640e17.Position).Magnitude;
                    if f6b98cc8 <= a9811eb.auraRange and(not c8ef644 or f6b98cc8 < c8ef644) then
                        c8ef644 = f6b98cc8;
                        ca3746 = d93b25
                    end
                end
            end
        end;
        if ca3746 then
            local d764f29d2b, ca598e, e564c269d = ec522a(ca3746);
            local b31b2f9c04 = c640e17.Position;
            pcall(function() f2c0245:FireServer("damage", {bodyParts = {{"Head", 1}}, shotCode = {b31b2f9c04,(e564c269d.Position - b31b2f9c04).Unit}, pos = e564c269d.Position,
                target = ca3746, damageFactor = a9811eb.auraDamage, bulletProofTool = false})
            end);
            e11ec2fd4e = f1e3c7407d
        end
    end);
    local b32eb8d = Drawing.new("Circle");
    b32eb8d.Filled = false;
    b32eb8d.NumSides = 64;
    b32eb8d.Visible = false;
    local function a6e72()
        local a29afd5c0 = dbe952e6.CurrentCamera;
        if not a29afd5c0 then
            return
        end;
        local fb8d27b = Vector2.new(a29afd5c0.ViewportSize.X / 2, a29afd5c0.ViewportSize.Y / 2);
        local dbfe3d292, e85de7f9d2 = nil, a9811eb.bulletFov;
        for e4b2f3, b163db in ipairs(e0f37:GetPlayers()) do
            if d3436216d6(b163db, a9811eb.bulletOnlyPolice, a9811eb.bulletOnlyCivilian) and d2b52579cf(b163db) and d4f2edcba(b163db, a9811eb.bulletCombatCheck)
                then
                local def314a = b163db.Character;
                local c3ed2aa9 = def314a and(def314a:FindFirstChild(a9811eb.bulletPart) or def314a:FindFirstChild("HumanoidRootPart"));
                if c3ed2aa9 then
                    local d3f059e =(c3ed2aa9.Position - a29afd5c0.CFrame.Position).Magnitude;
                    if d3f059e <= a9811eb.bulletDistance then
                        local aa8e0f30, b81275b = a29afd5c0:WorldToScreenPoint(c3ed2aa9.Position);
                        if b81275b and aa8e0f30.Z > 0 then
                            local af13d6 =(Vector2.new(aa8e0f30.X, aa8e0f30.Y) - fb8d27b).Magnitude;
                            if af13d6 < e85de7f9d2 then
                                e85de7f9d2 = af13d6;
                                dbfe3d292 = c3ed2aa9.Position
                            end
                        end
                    end
                end
            end
        end;
        return dbfe3d292
    end;
    pcall(function()
        local c6a40f = dbe952e6.Raycast;
        hookfunction(dbe952e6.Raycast, function(self, fc8bb28, d716a36c, cabe37df5)
            if a9811eb.bulletEnabled and fc8bb28 and d716a36c then
                local babb9d14, a7daa, b710206e2 = ec522a(bc221db1);
                if b710206e2 and(fc8bb28 - b710206e2.Position).Magnitude < 15 then
                    local d41acdd9 = a6e72();
                    if d41acdd9 then
                        d716a36c =(d41acdd9 - fc8bb28).Unit * d716a36c.Magnitude
                    end
                end
            end;
            return c6a40f(self, fc8bb28, d716a36c, cabe37df5)
        end)
    end);
    b90a1.RenderStepped:Connect(function()
        local c6ddb = dbe952e6.CurrentCamera;
        if not c6ddb then
            return
        end;
        b32eb8d.Position = Vector2.new(c6ddb.ViewportSize.X / 2, c6ddb.ViewportSize.Y / 2);
        b32eb8d.Radius = a9811eb.bulletFov;
        b32eb8d.Thickness = 2;
        b32eb8d.Color = bd57748(a9811eb.bulletColor);
        b32eb8d.Visible = a9811eb.bulletEnabled and a9811eb.bulletShowFov
    end);
    local bd419 = {enabled = false, prediction = false, teamCheck = false, wallCheck = false, showFov = false, showCrosshair = false, showTracer = false,
        friendCheck = false, onlyPolice = false, onlyCivilian = false, combatCheck = false, fov = 50, smoothness = 1, targetMode = "准心最近", targetPart = "头", color = "红色",
        fovThickness = 2};
    local e2d5c = Drawing.new("Circle");
    e2d5c.Filled = false;
    e2d5c.NumSides = 64;
    local a15a7c9 = Drawing.new("Line");
    local c6f019d = {Top = Drawing.new("Line"), Bottom = Drawing.new("Line"), Left = Drawing.new("Line"), Right = Drawing.new("Line"), Center = Drawing.new("Line")
        };
    for ccd04e, ee7284c7 in pairs(c6f019d) do
        ee7284c7.Thickness = 2;
        ee7284c7.Visible = false
    end;
    local fd4537 = {["头"] = {"Head"},["胸"] = {"UpperTorso", "Torso"},["左手"] = {"LeftHand", "Left Arm"},["右手"] = {"RightHand", "Right Arm"},["左腿"] = {"LeftFoot",
        "Left Leg"},["右腿"] = {"RightFoot", "Right Leg"}};
    local function f78febfe(e46f2508)
        for e4eb0b4b0, a6a4fb32 in ipairs(fd4537[bd419.targetPart] or {"Head"}) do
            local b84b734f4 = e46f2508:FindFirstChild(a6a4fb32);
            if b84b734f4 then
                return b84b734f4
            end
        end;
        return e46f2508:FindFirstChild("HumanoidRootPart")
    end;
    local function b53fec26f6(aa8183978)
        if not bd419.wallCheck then
            return true
        end;
        local bc9db = dbe952e6.CurrentCamera;
        local fc73196 = RaycastParams.new();
        fc73196.FilterDescendantsInstances = {bc221db1.Character, bc9db};
        fc73196.FilterType = Enum.RaycastFilterType.Exclude;
        fc73196.IgnoreWater = true;
        local a5ee1 = dbe952e6:Raycast(bc9db.CFrame.Position, aa8183978.Position - bc9db.CFrame.Position, fc73196);
        return not a5ee1 or a5ee1.Instance:IsDescendantOf(aa8183978.Parent)
    end;
    local function af8bdb163()
        local c12758e2 = dbe952e6.CurrentCamera;
        if not c12758e2 then
            return
        end;
        local f6021 = Vector2.new(c12758e2.ViewportSize.X / 2, c12758e2.ViewportSize.Y / 2);
        local eced1ce97, e9c9d4bb5;
        for b6260, af9797c0 in ipairs(e0f37:GetPlayers()) do
            if af9797c0 ~= bc221db1 and d2b52579cf(af9797c0) and d3436216d6(af9797c0, bd419.onlyPolice, bd419.onlyCivilian) and d4f2edcba(af9797c0, bd419.combatCheck)
                then
                if bd419.teamCheck and bc221db1.Team and af9797c0.Team == bc221db1.Team then
                    continue
                end;
                if bd419.friendCheck then
                    local b5315419, ae5caf22c1 = pcall(function()
                        return bc221db1:IsFriendsWith(af9797c0.UserId)
                    end);
                    if b5315419 and ae5caf22c1 then
                        continue
                    end
                end;
                local d1bbb3 = af9797c0.Character;
                local ced5c71 = d1bbb3 and f78febfe(d1bbb3);
                local dd2402ef, a5e17, f73682 = ec522a(af9797c0);
                if ced5c71 and a5e17 and f73682 and b53fec26f6(ced5c71) then
                    local dcf1f86, d56b3 = c12758e2:WorldToViewportPoint(ced5c71.Position);
                    if d56b3 then
                        local f8951 =(Vector2.new(dcf1f86.X, dcf1f86.Y) - f6021).Magnitude;
                        if f8951 <= bd419.fov then
                            local bf59a49;
                            if bd419.targetMode == "距离最近" then
                                local fe30f13e, a276481, aff64ab6 = ec522a(bc221db1);
                                bf59a49 = aff64ab6 and(aff64ab6.Position - f73682.Position).Magnitude or math.huge
                            elseif bd419.targetMode == "血量最低" then
                                bf59a49 = a5e17.Health
                            else
                                bf59a49 = f8951
                            end;
                            if not e9c9d4bb5 or bf59a49 < e9c9d4bb5 then
                                e9c9d4bb5 = bf59a49;
                                eced1ce97 = {player = af9797c0, part = ced5c71, screen = dcf1f86}
                            end
                        end
                    end
                end
            end
        end;
        return eced1ce97
    end;
    b90a1.RenderStepped:Connect(function(fe4c11)
        local c01ed02c3 = dbe952e6.CurrentCamera;
        if not c01ed02c3 then
            return
        end;
        local cd495935 = Vector2.new(c01ed02c3.ViewportSize.X / 2, c01ed02c3.ViewportSize.Y / 2);
        local b9c0d = bd57748(bd419.color);
        e2d5c.Position = cd495935;
        e2d5c.Radius = bd419.fov;
        e2d5c.Thickness = bd419.fovThickness;
        e2d5c.Color = b9c0d;
        e2d5c.Visible = bd419.enabled and bd419.showFov;
        local c9f91411d4, b372e7 = 5, 15;
        c6f019d.Top.From = Vector2.new(cd495935.X, cd495935.Y - c9f91411d4);
        c6f019d.Top.To = Vector2.new(cd495935.X, cd495935.Y - c9f91411d4 - b372e7);
        c6f019d.Bottom.From = Vector2.new(cd495935.X, cd495935.Y + c9f91411d4);
        c6f019d.Bottom.To = Vector2.new(cd495935.X, cd495935.Y + c9f91411d4 + b372e7);
        c6f019d.Left.From = Vector2.new(cd495935.X - c9f91411d4, cd495935.Y);
        c6f019d.Left.To = Vector2.new(cd495935.X - c9f91411d4 - b372e7, cd495935.Y);
        c6f019d.Right.From = Vector2.new(cd495935.X + c9f91411d4, cd495935.Y);
        c6f019d.Right.To = Vector2.new(cd495935.X + c9f91411d4 + b372e7, cd495935.Y);
        c6f019d.Center.From = Vector2.new(cd495935.X - 2, cd495935.Y);
        c6f019d.Center.To = Vector2.new(cd495935.X + 2, cd495935.Y);
        for d66b34b, ece842da in pairs(c6f019d) do
            ece842da.Color = b9c0d;
            ece842da.Visible = bd419.showCrosshair
        end;
        a15a7c9.Visible = false;
        if bd419.enabled then
            local baed66d1 = af8bdb163();
            if baed66d1 then
                if bd419.showTracer then
                    a15a7c9.From = cd495935;
                    a15a7c9.To = Vector2.new(baed66d1.screen.X, baed66d1.screen.Y);
                    a15a7c9.Color = b9c0d;
                    a15a7c9.Thickness = 2;
                    a15a7c9.Transparency = 0.5;
                    a15a7c9.Visible = true
                end;
                local a7165b1542 = baed66d1.part.Position;
                if bd419.prediction then
                    a7165b1542 = a7165b1542 + baed66d1.part.AssemblyLinearVelocity * fe4c11 * 1.5
                end;
                local e81e2ce49e = CFrame.new(c01ed02c3.CFrame.Position, a7165b1542);
                c01ed02c3.CFrame = bd419.smoothness >= 1 and e81e2ce49e or c01ed02c3.CFrame:Lerp(e81e2ce49e, bd419.smoothness)
            end
        end
    end);
    local d6a6901864 = {enabled = false, range = 150, interval = 0.05, bodyPart = "Head", jobCheck = false, wallCheck = false, aliveCheck = false, combatCheck = false,
        policeLock = false, civilianLock = false, beam = false};
    local e2c57 = {["头部"] = "Head",["躯干"] = "Torso",["左臂"] = "LeftArm",["右臂"] = "RightArm",["左腿"] = "LeftLeg",["右腿"] = "RightLeg"};
    local function d7888(e6aaaf, cd7df7)
        local c7d6be16 = Instance.new("Part");
        local ae4d11953 = Instance.new("Part");
        for c39fdcbfd, b6889d89f in ipairs({c7d6be16, ae4d11953}) do
            b6889d89f.Anchored = true;
            b6889d89f.CanCollide = false;
            b6889d89f.Transparency = 1;
            b6889d89f.Size = Vector3.new(0.1, 0.1, 0.1);
            b6889d89f.Parent = dbe952e6
        end;
        c7d6be16.Position = e6aaaf;
        ae4d11953.Position = cd7df7;
        local c49ac2 = Instance.new("Attachment", c7d6be16);
        local f526a8074 = Instance.new("Attachment", ae4d11953);
        local ac5dd = Instance.new("Beam", c7d6be16);
        ac5dd.Attachment0 = c49ac2;
        ac5dd.Attachment1 = f526a8074;
        ac5dd.Width0 = 0.15;
        ac5dd.Width1 = 0.15;
        ac5dd.Color = ColorSequence.new(Color3.fromRGB(180, 200, 255));
        task.delay(0.8, function() pcall(function() c7d6be16:Destroy();
                ae4d11953:Destroy()
            end)
        end)
    end;
    task.spawn(function()
        while true do
            if d6a6901864.enabled and f2c0245 then
                local feb800c, ef747e220, d7813aa7 = ec522a(bc221db1);
                if d7813aa7 then
                    bb4110d55e();
                    local be91ed31f0 = d7813aa7.Position;
                    local dc311c = b6cb3fcded(bc221db1);
                    for c95056a, bf361 in ipairs(e0f37:GetPlayers()) do
                        if bf361 ~= bc221db1 and d3436216d6(bf361, d6a6901864.policeLock, d6a6901864.civilianLock) and d4f2edcba(bf361, d6a6901864.combatCheck)
                            then
                            local b87d5, f12ac, fbbb6f7e5 = ec522a(bf361);
                            if b87d5 and f12ac and fbbb6f7e5 and(not d6a6901864.aliveCheck or f12ac.Health > 0) then
                                if d6a6901864.jobCheck and b6cb3fcded(bf361) == dc311c then
                                    continue
                                end;
                                if(fbbb6f7e5.Position - be91ed31f0).Magnitude <= d6a6901864.range then
                                    if d6a6901864.wallCheck then
                                        local b201735 = RaycastParams.new();
                                        b201735.FilterDescendantsInstances = {bc221db1.Character, dbe952e6.CurrentCamera};
                                        b201735.FilterType = Enum.RaycastFilterType.Exclude;
                                        local fda852 = dbe952e6:Raycast(dbe952e6.CurrentCamera.CFrame.Position, fbbb6f7e5.Position - dbe952e6.CurrentCamera.CFrame.Position,
                                            b201735);
                                        if fda852 and not fda852.Instance:IsDescendantOf(b87d5) then
                                            continue
                                        end
                                    end;
                                    pcall(function() f2c0245:FireServer("damage", {bodyParts = {{d6a6901864.bodyPart, 1}}, shotCode = {be91ed31f0,(fbbb6f7e5.Position - be91ed31f0)
                                        .Unit}, pos = fbbb6f7e5.Position, target = bf361, damageFactor = 1.5, bulletProofTool = false});
                                        if d6a6901864.beam then
                                            d7888(be91ed31f0, fbbb6f7e5.Position)
                                        end
                                    end)
                                end
                            end
                        end
                    end
                end
            end;
            task.wait(d6a6901864.interval)
        end
    end);
    local b12b8 = {active = false, size = 10, transparency = 0.7, teamCheck = false, color = "红色", material = "Neon", rainbow = false, checkCorpses = false,
        outline = false, collision = false, glow = false, pulse = false, affectNPC = false};
    local a775f = {};
    local function a6a124(de929ba1f3)
        local d92822df = de929ba1f3 and de929ba1f3:FindFirstChild("HumanoidRootPart");
        if not d92822df then
            return
        end;
        local de2954 = a775f[d92822df];
        if de2954 then
            d92822df.Size = de2954.Size;
            d92822df.Transparency = de2954.Transparency;
            d92822df.Material = de2954.Material;
            d92822df.CanCollide = de2954.CanCollide;
            d92822df.Color = de2954.Color
        end;
        local a642f = d92822df:FindFirstChild("NF_HitboxHighlight");
        if a642f then
            a642f:Destroy()
        end;
        local b1f98 = d92822df:FindFirstChild("NF_HitboxLight");
        if b1f98 then
            b1f98:Destroy()
        end
    end;
    local function c8e47(b00e44129)
        local cdbebae4dc = b00e44129 and b00e44129:FindFirstChild("HumanoidRootPart");
        if not cdbebae4dc then
            return
        end;
        if not a775f[cdbebae4dc] then
            a775f[cdbebae4dc] = {Size = cdbebae4dc.Size, Transparency = cdbebae4dc.Transparency, Material = cdbebae4dc.Material, CanCollide = cdbebae4dc.CanCollide,
                Color = cdbebae4dc.Color}
        end;
        if not b12b8.active then
            a6a124(b00e44129);
            return
        end;
        local a2a3e8c3f = b00e44129:FindFirstChildOfClass("Humanoid");
        if b12b8.checkCorpses and a2a3e8c3f and a2a3e8c3f.Health <= 0 then
            a6a124(b00e44129);
            return
        end;
        local e0e0b60 = b12b8.size;
        if b12b8.pulse then
            e0e0b60 = e0e0b60 *(math.sin(tick() * 2) * 0.2 + 1)
        end;
        cdbebae4dc.Size = Vector3.new(e0e0b60, e0e0b60, e0e0b60);
        cdbebae4dc.Transparency = b12b8.transparency;
        cdbebae4dc.Material = Enum.Material[b12b8.material] or Enum.Material.Neon;
        cdbebae4dc.CanCollide = b12b8.collision;
        cdbebae4dc.Color = b12b8.rainbow and e94a762f(5) or bd57748(b12b8.color);
        if b12b8.outline then
            local f0c67 = cdbebae4dc:FindFirstChild("NF_HitboxHighlight") or Instance.new("Highlight");
            f0c67.Name = "NF_HitboxHighlight";
            f0c67.FillTransparency = 1;
            f0c67.OutlineColor = cdbebae4dc.Color;
            f0c67.OutlineTransparency = b12b8.transparency;
            f0c67.Parent = cdbebae4dc
        else
            local a7306 = cdbebae4dc:FindFirstChild("NF_HitboxHighlight");
            if a7306 then
                a7306:Destroy()
            end
        end;
        if b12b8.glow then
            local dc594e62 = cdbebae4dc:FindFirstChild("NF_HitboxLight") or Instance.new("PointLight");
            dc594e62.Name = "NF_HitboxLight";
            dc594e62.Brightness = 5;
            dc594e62.Range = 15;
            dc594e62.Color = cdbebae4dc.Color;
            dc594e62.Parent = cdbebae4dc
        else
            local bfcbdf = cdbebae4dc:FindFirstChild("NF_HitboxLight");
            if bfcbdf then
                bfcbdf:Destroy()
            end
        end
    end;
    b90a1.Heartbeat:Connect(function()
        for becbf5, f57028951c in ipairs(e0f37:GetPlayers()) do
            if f57028951c ~= bc221db1 and f57028951c.Character then
                if b12b8.teamCheck and bc221db1.Team and f57028951c.Team == bc221db1.Team then
                    a6a124(f57028951c.Character)
                else
                    c8e47(f57028951c.Character)
                end
            end
        end;
        if b12b8.affectNPC then
            for fe8d69e5c, aaa52 in ipairs(dbe952e6:GetDescendants()) do
                if aaa52:IsA("Model") and aaa52:FindFirstChildOfClass("Humanoid") and not e0f37:GetPlayerFromCharacter(aaa52) then
                    c8e47(aaa52)
                end
            end
        end
    end);
    local ef65f9f91 = {enabled = false, name = true, distance = true, health = true, highlight = true, tracer = false, tracerOrigin = "屏幕底部", showFugitive = true,
        selectedTeams = {Chef = true, Civilian = true, Delivery = true, Farmer = true, Fire = true, Police = true, Medical = true, Prisoner = true,["Road Service"] = true,
        Transit = true}, trackers = {}};
    local a12e4 = {Chef = "厨师", Civilian = "平民", Delivery = "配送员", Farmer = "农民", Fire = "消防员", Police = "警察", Medical = "医护人员", Prisoner = "囚犯",["Road Service"] = "道路服务",
        Transit = "交通"};
    local c3f7bfccf = {Chef = Color3.fromRGB(249, 160, 6), Civilian = Color3.fromRGB(100, 200, 255), Delivery = Color3.fromRGB(250, 178, 55), Farmer = Color3.fromRGB(50,
        200, 145), Fire = Color3.fromRGB(255, 50, 50), Police = Color3.fromRGB(50, 100, 255), Medical = Color3.fromRGB(65, 219, 240), Prisoner = Color3.fromRGB(174,
        225, 231),["Road Service"] = Color3.fromRGB(251, 197, 104), Transit = Color3.fromRGB(100, 255, 255)};
    local function dcf0d8e53f(cbdee)
        return cbdee.Team and cbdee.Team.Name == "Civilian" and(cbdee:GetAttribute("CombatMode") or cbdee:GetAttribute("Pursuit"))
    end;
    local function fbf1b18bb(a7e141388a)
        if not ef65f9f91.enabled or a7e141388a == bc221db1 or not a7e141388a.Character then
            return false
        end;
        if ef65f9f91.showFugitive and dcf0d8e53f(a7e141388a) then
            return true
        end;
        local ef28e89 = a7e141388a.Team and a7e141388a.Team.Name;
        return ef28e89 and ef65f9f91.selectedTeams[ef28e89] == true
    end;
    local function f3e8a(ee381bc7ef)
        local a11e964 = ef65f9f91.trackers[ee381bc7ef];
        if not a11e964 then
            return
        end;
        for c15676, b074a in pairs(a11e964) do
            pcall(function()
                if typeof(b074a) == "RBXScriptConnection" then
                    b074a:Disconnect()
                elseif typeof(b074a) == "Instance" then
                    b074a:Destroy()
                elseif type(b074a) == "userdata" and b074a.Remove then
                    b074a:Remove()
                end
            end)
        end;
        ef65f9f91.trackers[ee381bc7ef] = nil
    end;
    local function ba02f9(f5b20) f3e8a(f5b20);
        if not fbf1b18bb(f5b20) then
            return
        end;
        local d5c25bec6 = f5b20.Character;
        local e0423b91 = d5c25bec6 and d5c25bec6:FindFirstChild("HumanoidRootPart");
        if not e0423b91 then
            return
        end;
        local b2cd791e = e15a56 or d4911fb7c();
        if not b2cd791e then
            return
        end;
        local aaac685dc = Instance.new("BillboardGui");
        aaac685dc.Name = "PlayerESP_" .. f5b20.Name;
        aaac685dc.AlwaysOnTop = true;
        aaac685dc.Size = UDim2.new(4, 0, 4, 0);
        aaac685dc.StudsOffset = Vector3.new(0, 3, 0);
        aaac685dc.Adornee = e0423b91;
        aaac685dc.Parent = b2cd791e;
        local f4008e1 = Instance.new("Frame");
        f4008e1.BackgroundTransparency = 1;
        f4008e1.Size = UDim2.fromScale(1, 1);
        f4008e1.Parent = aaac685dc;
        local c30da3bf45 = Instance.new("TextLabel");
        c30da3bf45.Size = UDim2.new(1, 0, 0.5, 0);
        c30da3bf45.BackgroundTransparency = 1;
        c30da3bf45.Font = Enum.Font.SourceSansBold;
        c30da3bf45.TextSize = 14;
        c30da3bf45.TextStrokeTransparency = 0.5;
        c30da3bf45.Parent = f4008e1;
        local c4dfd3448 = Instance.new("TextLabel");
        c4dfd3448.Size = UDim2.new(1, 0, 0.5, 0);
        c4dfd3448.Position = UDim2.new(0, 0, 0.5, 0);
        c4dfd3448.BackgroundTransparency = 1;
        c4dfd3448.Font = Enum.Font.SourceSans;
        c4dfd3448.TextSize = 12;
        c4dfd3448.TextStrokeTransparency = 0.5;
        c4dfd3448.Parent = f4008e1;
        local a77c3 = Instance.new("Highlight");
        a77c3.Name = "PlayerESP_Highlight";
        a77c3.Adornee = d5c25bec6;
        a77c3.FillTransparency = 0.7;
        a77c3.OutlineTransparency = 0;
        a77c3.Parent = b2cd791e;
        local ebed6 = Drawing.new("Line");
        ebed6.Thickness = 1;
        ebed6.Transparency = 0.5;
        ebed6.Visible = false;
        local c9cba = b90a1.Heartbeat:Connect(function()
            if not fbf1b18bb(f5b20) or not f5b20.Character or not e0423b91.Parent then
                ebed6.Visible = false;
                if aaac685dc.Parent then
                    aaac685dc.Enabled = false
                end;
                return
            end;
            aaac685dc.Enabled = true;
            local aa1172e4 = ef65f9f91.showFugitive and dcf0d8e53f(f5b20);
            local f00312b9d = f5b20.Team and f5b20.Team.Name;
            local dc899d = aa1172e4 and Color3.fromRGB(255, 0, 0) or c3f7bfccf[f00312b9d] or Color3.fromRGB(23, 232, 155);
            local a44fb5c8f = aa1172e4 and "逃犯" or a12e4[f00312b9d] or(f00312b9d or "未知");
            c30da3bf45.Text = "[" .. a44fb5c8f .. "] " .. f5b20.Name;
            c30da3bf45.TextColor3 = dc899d;
            c30da3bf45.Visible = ef65f9f91.name;
            a77c3.FillColor = dc899d;
            a77c3.OutlineColor = dc899d;
            a77c3.Enabled = ef65f9f91.highlight;
            local d618493aca, c5aa37872 = ec522a(f5b20);
            local a445ef0, f2b089aa7a, d4176fa0 = ec522a(bc221db1);
            local b325fff0ce = {};
            if ef65f9f91.distance and d4176fa0 then
                table.insert(b325fff0ce, string.format("%.1f",(d4176fa0.Position - e0423b91.Position).Magnitude))
            end;
            if ef65f9f91.health and c5aa37872 then
                table.insert(b325fff0ce, tostring(math.floor(c5aa37872.Health)))
            end;
            c4dfd3448.Text = # b325fff0ce > 0 and("[" .. table.concat(b325fff0ce, "/") .. "]") or "";
            c4dfd3448.TextColor3 = dc899d;
            c4dfd3448.Visible = ef65f9f91.distance or ef65f9f91.health;
            local e1087 = dbe952e6.CurrentCamera;
            if ef65f9f91.tracer and e1087 then
                local e41bc5761, fdcf3 = e1087:WorldToViewportPoint(e0423b91.Position);
                if fdcf3 then
                    local dcdf7 = e1087.ViewportSize;
                    if ef65f9f91.tracerOrigin == "屏幕中心" then
                        ebed6.From = Vector2.new(dcdf7.X / 2, dcdf7.Y / 2)
                    elseif ef65f9f91.tracerOrigin == "屏幕顶部" then
                        ebed6.From = Vector2.new(dcdf7.X / 2, 0)
                    else
                        ebed6.From = Vector2.new(dcdf7.X / 2, dcdf7.Y)
                    end;
                    ebed6.To = Vector2.new(e41bc5761.X, e41bc5761.Y);
                    ebed6.Color = dc899d;
                    ebed6.Visible = true
                else
                    ebed6.Visible = false
                end
            else
                ebed6.Visible = false
            end
        end);
        ef65f9f91.trackers[f5b20] = {bill = aaac685dc, highlight = a77c3, tracer = ebed6, update = c9cba}
    end;
    local function d9051da()
        for f9e3ddb60 in pairs(ef65f9f91.trackers) do
            if not fbf1b18bb(f9e3ddb60) then
                f3e8a(f9e3ddb60)
            end
        end;
        if ef65f9f91.enabled then
            for c90cb21be, f51f766 in ipairs(e0f37:GetPlayers()) do
                if f51f766 ~= bc221db1 and fbf1b18bb(f51f766) and not ef65f9f91.trackers[f51f766] then
                    ba02f9(f51f766)
                end
            end
        end
    end;
    e0f37.PlayerAdded:Connect(function(ec8b2da5) ec8b2da5.CharacterAdded:Connect(function() task.wait(0.5);
            if ef65f9f91.enabled then
                ba02f9(ec8b2da5)
            end
        end)
    end);
    e0f37.PlayerRemoving:Connect(f3e8a);
    b90a1.Heartbeat:Connect(function()
        if ef65f9f91.enabled then
            d9051da()
        end
    end);
    local c2341af8b = {range = 200, delay = 0.5, combatCheck = false, teleport = false};
    local fdcf359c2;
    local function f16d33b49()
        if fdcf359c2 then
            return
        end;
        fdcf359c2 = task.spawn(function()
            while aad89.autoCuff do
                local f5941e, bbff6a, dd0162 = ec522a(bc221db1);
                if dd0162 and dc8505 then
                    for e3203239a, b6bf530c in ipairs(e0f37:GetPlayers()) do
                        if b6bf530c ~= bc221db1 and d2b52579cf(b6bf530c) and d4f2edcba(b6bf530c, c2341af8b.combatCheck) then
                            local a5a0e, fce025de, d46b10e47 = ec522a(b6bf530c);
                            if d46b10e47 and(d46b10e47.Position - dd0162.Position).Magnitude <= c2341af8b.range then
                                pcall(function() dc8505:InvokeServer("handcuff", b6bf530c, false)
                                end)
                            end
                        end
                    end;
                    if c2341af8b.teleport then
                        local baac4f3, fc5d03dbb5;
                        for a9eed267, bcb1d11 in ipairs(e0f37:GetPlayers()) do
                            if bcb1d11 ~= bc221db1 and bcb1d11.Team and bcb1d11.Team.Name == "Civilian" and(bcb1d11:GetAttribute("WantedLevel") or 0) > 0 then
                                local cfd30c6eb, bd57d8d6cb, aeb431dc6 = ec522a(bcb1d11);
                                if aeb431dc6 then
                                    local e1db9c5b5 =(aeb431dc6.Position - dd0162.Position).Magnitude;
                                    if e1db9c5b5 <= c2341af8b.range and(not fc5d03dbb5 or e1db9c5b5 < fc5d03dbb5) then
                                        baac4f3, fc5d03dbb5 = bcb1d11, e1db9c5b5
                                    end
                                end
                            end
                        end;
                        if baac4f3 then
                            local a5414, c65893e, e569ed162 = ec522a(baac4f3);
                            if e569ed162 then
                                dd0162.CFrame = CFrame.new(e569ed162.Position - e569ed162.CFrame.LookVector * 3)
                            end
                        end
                    end
                end;
                task.wait(c2341af8b.delay)
            end;
            fdcf359c2 = nil
        end)
    end;
    local b1f13ca59b = {walkEnabled = false, walkSpeed = 200, jumpEnabled = false, jumpPower = 50, jumpMultiplier = 1, infiniteJump = false, flyEnabled = false,
        flySpeed = 12, flyMode = "物理", noclip = false};
    local bb3505df1b = {walkConn = nil, jumpConn = nil, flyConn = nil, bodyVelocity = nil, bodyGyro = nil, noclipConn = nil, collisionCache = {}};
    local d4e921;
    local d1e09f;
    local ab74a6a = false;
    local ae9fbd = false;
    local bb3bb9cc81 = UDim2.new(0, 100, 0.5, - 25);
    local da02f8546;
    local bedac3;
    local b86ff9fda = nil;
    pcall(function() b86ff9fda = require(bc221db1.PlayerScripts:WaitForChild("PlayerModule", 3)):GetControls()
    end);
    local function c9b6d19()
        if bb3505df1b.walkConn then
            bb3505df1b.walkConn:Disconnect();
            bb3505df1b.walkConn = nil
        end
    end;
    local function ef4b35ffbc() c9b6d19();
        if not b1f13ca59b.walkEnabled then
            return
        end;
        bb3505df1b.walkConn = b90a1.Heartbeat:Connect(function()
            local faa266, b5d47b1 = ec522a(bc221db1);
            if b5d47b1 and b1f13ca59b.walkEnabled then
                b5d47b1.WalkSpeed = b1f13ca59b.walkSpeed
            end
        end)
    end;
    local function a8a9e(a580c98715)
        if not a580c98715 then
            return false
        end;
        local d43620d = a580c98715:GetState();
        return d43620d == Enum.HumanoidStateType.Landed or d43620d == Enum.HumanoidStateType.Running or d43620d == Enum.HumanoidStateType.RunningNoPhysics
    end;
    local function bf876326f()
        if bb3505df1b.jumpConn then
            bb3505df1b.jumpConn:Disconnect();
            bb3505df1b.jumpConn = nil
        end
    end;
    local function dccc356() bf876326f();
        if not b1f13ca59b.jumpEnabled then
            return
        end;
        bb3505df1b.jumpConn = c0588ff.JumpRequest:Connect(function()
            if not b1f13ca59b.jumpEnabled then
                return
            end;
            local bee33d7479, e97ac4bbd, aa71c = ec522a(bc221db1);
            if not e97ac4bbd or not aa71c or e97ac4bbd.Health <= 0 then
                return
            end;
            if not b1f13ca59b.infiniteJump and not a8a9e(e97ac4bbd) then
                return
            end;
            local cda05 = b1f13ca59b.jumpPower * b1f13ca59b.jumpMultiplier * 0.1;
            aa71c.CFrame = aa71c.CFrame + Vector3.new(0, cda05, 0)
        end)
    end;
    local function b999787()
        if bb3505df1b.flyConn then
            bb3505df1b.flyConn:Disconnect();
            bb3505df1b.flyConn = nil
        end;
        if bb3505df1b.bodyVelocity then
            bb3505df1b.bodyVelocity:Destroy();
            bb3505df1b.bodyVelocity = nil
        end;
        if bb3505df1b.bodyGyro then
            bb3505df1b.bodyGyro:Destroy();
            bb3505df1b.bodyGyro = nil
        end;
        local f9ed757ceb, fc4addc = ec522a(bc221db1);
        if fc4addc then
            fc4addc.PlatformStand = false;
            fc4addc.AutoRotate = true
        end
    end;
    local function bb4b63a19b()
        if bb3505df1b.flyConn then
            bb3505df1b.flyConn:Disconnect();
            bb3505df1b.flyConn = nil
        end;
        local b247f26cfa, b6c70ad = ec522a(bc221db1);
        if b6c70ad then
            b6c70ad.AutoRotate = true
        end
    end;
    local function a7a5a()
        if not d1e09f then
            return
        end;
        d1e09f.Text = b1f13ca59b.flyEnabled and "飞行: 开" or "飞行: 关";
        d1e09f.TextColor3 = b1f13ca59b.flyEnabled and Color3.fromRGB(23, 232, 155) or Color3.fromRGB(255, 0, 0)
    end;
    local function e06ca13() b999787();
        bb4b63a19b();
        b1f13ca59b.flyEnabled = false;
        a7a5a()
    end;
    local function db8f1d989c() b999787();
        bb4b63a19b();
        local ca83ea37, d5c6acfaf6, aa63345696 = ec522a(bc221db1);
        if not aa63345696 or not d5c6acfaf6 then
            return
        end;
        b1f13ca59b.flyEnabled = true;
        d5c6acfaf6.AutoRotate = false;
        bb3505df1b.flyConn = b90a1.RenderStepped:Connect(function(ca21d4)
            if not b1f13ca59b.flyEnabled or b1f13ca59b.flyMode ~= "传送" then
                return
            end;
            local b8b5a, e69cff78, af0b5f4 = ec522a(bc221db1);
            local a5df1 = dbe952e6.CurrentCamera;
            if not af0b5f4 or not e69cff78 or not a5df1 then
                return
            end;
            local d0c9e = b86ff9fda and b86ff9fda:GetMoveVector() or Vector3.zero;
            local fa35bdaf = a5df1.CFrame.LookVector * - d0c9e.Z + a5df1.CFrame.RightVector * d0c9e.X;
            local abf463 = 0;
            if c0588ff:IsKeyDown(Enum.KeyCode.Space) then
                abf463 = 1
            elseif c0588ff:IsKeyDown(Enum.KeyCode.LeftControl) then
                abf463 = - 1
            end;
            local bb785a8e32 =(fa35bdaf + Vector3.new(0, abf463, 0)) * b1f13ca59b.flySpeed * ca21d4;
            af0b5f4.CFrame = af0b5f4.CFrame + bb785a8e32;
            af0b5f4.AssemblyLinearVelocity = Vector3.zero;
            af0b5f4.AssemblyAngularVelocity = Vector3.zero;
            e69cff78:ChangeState(Enum.HumanoidStateType.Climbing)
        end);
        a7a5a()
    end;
    local function f0755e2() bb4b63a19b();
        b999787();
        local ee2d8dfd, e8a5281, a570e516aa = ec522a(bc221db1);
        if not a570e516aa or not e8a5281 then
            return
        end;
        b1f13ca59b.flyEnabled = true;
        local ab600a = Instance.new("BodyVelocity");
        ab600a.Name = "NFPlayerFlyVelocity";
        ab600a.MaxForce = Vector3.new(9000000000, 9000000000, 9000000000);
        ab600a.Velocity = Vector3.zero;
        ab600a.Parent = a570e516aa;
        bb3505df1b.bodyVelocity = ab600a;
        local ef6ba = Instance.new("BodyGyro");
        ef6ba.Name = "NFPlayerFlyGyro";
        ef6ba.MaxTorque = Vector3.new(9000000000, 9000000000, 9000000000);
        ef6ba.P = 90000;
        ef6ba.Parent = a570e516aa;
        bb3505df1b.bodyGyro = ef6ba;
        e8a5281.PlatformStand = true;
        e8a5281.AutoRotate = false;
        bb3505df1b.flyConn = b90a1.RenderStepped:Connect(function()
            if not b1f13ca59b.flyEnabled or b1f13ca59b.flyMode ~= "物理" then
                return
            end;
            local a6abae, e6b9f9e, a02448ab96 = ec522a(bc221db1);
            local faa7e2b = dbe952e6.CurrentCamera;
            if not a02448ab96 or not e6b9f9e or not faa7e2b then
                return
            end;
            if bb3505df1b.bodyVelocity and bb3505df1b.bodyGyro then
                local a6f25e7 = b86ff9fda and b86ff9fda:GetMoveVector() or Vector3.zero;
                local b9f05920 = faa7e2b.CFrame.LookVector * - a6f25e7.Z + faa7e2b.CFrame.RightVector * a6f25e7.X;
                local b0feb6c5 = 0;
                if c0588ff:IsKeyDown(Enum.KeyCode.Space) then
                    b0feb6c5 = 1
                elseif c0588ff:IsKeyDown(Enum.KeyCode.LeftControl) then
                    b0feb6c5 = - 1
                end;
                bb3505df1b.bodyVelocity.Velocity =(b9f05920 + Vector3.new(0, b0feb6c5, 0)) * b1f13ca59b.flySpeed;
                bb3505df1b.bodyGyro.CFrame = faa7e2b.CFrame
            end
        end);
        a7a5a()
    end;
    local function ee7d19986()
        if b1f13ca59b.flyMode == "物理" then
            f0755e2()
        else
            db8f1d989c()
        end
    end;
    local function fbdb013544()
        if da02f8546 then
            da02f8546:Disconnect();
            da02f8546 = nil
        end;
        if d4e921 then
            d4e921:Destroy();
            d4e921 = nil;
            d1e09f = nil
        end
    end;
    local function f8641915b() fbdb013544();
        if not ab74a6a then
            return
        end;
        d4e921 = Instance.new("ScreenGui");
        d4e921.Name = "PlayerFlyQuickSwitch";
        d4e921.ResetOnSpawn = false;
        d4e921.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
        d4e921.Parent = e15a56 or d4911fb7c();
        d1e09f = Instance.new("TextButton");
        d1e09f.Name = "PlayerFlyButton";
        d1e09f.Size = UDim2.new(0, 80, 0, 35);
        d1e09f.Position = bb3bb9cc81;
        d1e09f.BackgroundColor3 = Color3.fromRGB(14, 18, 23);
        d1e09f.BackgroundTransparency = 0.4;
        d1e09f.BorderSizePixel = 0;
        d1e09f.Font = Enum.Font.GothamSemibold;
        d1e09f.TextSize = 12;
        d1e09f.TextWrapped = true;
        d1e09f.Active = not ae9fbd;
        d1e09f.Draggable = not ae9fbd;
        d1e09f.Selectable = not ae9fbd;
        d1e09f.Parent = d4e921;
        local f2ddcd1 = Instance.new("UICorner");
        f2ddcd1.CornerRadius = UDim.new(0, 8);
        f2ddcd1.Parent = d1e09f;
        local ef5676 = Instance.new("UIStroke");
        ef5676.Name = "RainbowStroke";
        ef5676.Thickness = 1.5;
        ef5676.Parent = d1e09f;
        da02f8546 = b90a1.RenderStepped:Connect(function()
            if ef5676.Parent then
                ef5676.Color = e94a762f(5)
            end
        end);
        a7a5a();
        d1e09f.MouseButton1Click:Connect(function()
            if b1f13ca59b.flyEnabled then
                e06ca13()
            else
                ee7d19986()
            end;
            if bedac3 and type(bedac3.SetState) == "function" then
                bedac3:SetState(b1f13ca59b.flyEnabled)
            end
        end);
        d1e09f:GetPropertyChangedSignal("Position"):Connect(function()
            if not ae9fbd then
                bb3bb9cc81 = d1e09f.Position
            end
        end)
    end;
    local function c1ae56aad()
        for b5503cbf, b596e in pairs(bb3505df1b.collisionCache) do
            if b5503cbf and b5503cbf.Parent then
                pcall(function() b5503cbf.CanCollide = b596e
                end)
            end
        end;
        bb3505df1b.collisionCache = {}
    end;
    local function da243()
        if bb3505df1b.noclipConn then
            bb3505df1b.noclipConn:Disconnect();
            bb3505df1b.noclipConn = nil
        end;
        c1ae56aad()
    end;
    local function cde94() da243();
        if not b1f13ca59b.noclip then
            return
        end;
        bb3505df1b.noclipConn = b90a1.Stepped:Connect(function()
            if not b1f13ca59b.noclip then
                return
            end;
            local c22e0 = bc221db1.Character;
            if not c22e0 then
                return
            end;
            for df48accf, a470c483a3 in ipairs(c22e0:GetDescendants()) do
                if a470c483a3:IsA("BasePart") then
                    if bb3505df1b.collisionCache[a470c483a3] == nil then
                        bb3505df1b.collisionCache[a470c483a3] = a470c483a3.CanCollide
                    end;
                    a470c483a3.CanCollide = false
                end
            end
        end)
    end;
    bc221db1.CharacterAdded:Connect(function() task.wait(0.5);
        bb3505df1b.collisionCache = {};
        if b1f13ca59b.walkEnabled then
            ef4b35ffbc()
        end;
        if b1f13ca59b.jumpEnabled then
            dccc356()
        end;
        if b1f13ca59b.noclip then
            cde94()
        end;
        if b1f13ca59b.flyEnabled then
            local f158fd9 = b1f13ca59b.flyMode;
            b1f13ca59b.flyEnabled = false;
            task.wait(0.2);
            b1f13ca59b.flyMode = f158fd9;
            ee7d19986()
        end
    end);
    local e80bb697e2 = {active = false, speed = 50, bv = nil, bg = nil, conn = nil};
    local b7fa75d;
    local ffe87d7280;
    local c2014970c = false;
    local e84a6 = false;
    local aae464 = UDim2.new(0, 10, 0.5, - 25);
    local a66331b;
    local function d9bc1b62ba()
        if ffe87d7280 then
            ffe87d7280.Text = e80bb697e2.active and "飞车: 开" or "飞车: 关";
            ffe87d7280.TextColor3 = e80bb697e2.active and Color3.fromRGB(23, 232, 155) or Color3.fromRGB(255, 0, 0)
        end
    end;
    local function e9a212eed() e80bb697e2.active = false;
        if e80bb697e2.conn then
            e80bb697e2.conn:Disconnect();
            e80bb697e2.conn = nil
        end;
        if e80bb697e2.bv then
            e80bb697e2.bv:Destroy();
            e80bb697e2.bv = nil
        end;
        if e80bb697e2.bg then
            e80bb697e2.bg:Destroy();
            e80bb697e2.bg = nil
        end;
        d9bc1b62ba()
    end;
    local function d2049ec524()
        local e543f5, a96094c6e7, e1f7c4ae = ec522a(bc221db1);
        if not e1f7c4ae then
            return
        end;
        e9a212eed();
        e80bb697e2.active = true;
        e80bb697e2.bv = Instance.new("BodyVelocity");
        e80bb697e2.bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge);
        e80bb697e2.bv.Parent = e1f7c4ae;
        e80bb697e2.bg = Instance.new("BodyGyro");
        e80bb697e2.bg.MaxTorque = Vector3.new(math.huge, math.huge, math.huge);
        e80bb697e2.bg.Parent = e1f7c4ae;
        e80bb697e2.conn = b90a1.Heartbeat:Connect(function()
            local cc79a2b = dbe952e6.CurrentCamera;
            if e80bb697e2.active and cc79a2b and e80bb697e2.bv and e80bb697e2.bg then
                e80bb697e2.bg.CFrame = cc79a2b.CFrame;
                e80bb697e2.bv.Velocity = cc79a2b.CFrame.LookVector * e80bb697e2.speed
            end
        end);
        d9bc1b62ba()
    end;
    local function c9b38ca0()
        if a66331b then
            a66331b:Disconnect();
            a66331b = nil
        end;
        if b7fa75d then
            b7fa75d:Destroy();
            b7fa75d = nil;
            ffe87d7280 = nil
        end
    end;
    local function fc0ad9() c9b38ca0();
        if not c2014970c then
            return
        end;
        b7fa75d = Instance.new("ScreenGui");
        b7fa75d.Name = "VehicleFlyQuickSwitch";
        b7fa75d.ResetOnSpawn = false;
        b7fa75d.Parent = e15a56 or d4911fb7c();
        ffe87d7280 = Instance.new("TextButton");
        ffe87d7280.Size = UDim2.new(0, 80, 0, 35);
        ffe87d7280.Position = aae464;
        ffe87d7280.BackgroundColor3 = Color3.fromRGB(14, 18, 23);
        ffe87d7280.BackgroundTransparency = 0.4;
        ffe87d7280.BorderSizePixel = 0;
        ffe87d7280.Font = Enum.Font.GothamSemibold;
        ffe87d7280.TextSize = 12;
        ffe87d7280.Parent = b7fa75d;
        ffe87d7280.Active = not e84a6;
        ffe87d7280.Draggable = not e84a6;
        local c3c7ab6 = Instance.new("UICorner", ffe87d7280);
        c3c7ab6.CornerRadius = UDim.new(0, 8);
        local fc7a18de3 = Instance.new("UIStroke", ffe87d7280);
        fc7a18de3.Thickness = 1.5;
        a66331b = b90a1.RenderStepped:Connect(function()
            if fc7a18de3.Parent then
                fc7a18de3.Color = e94a762f(5)
            end
        end);
        d9bc1b62ba();
        ffe87d7280.MouseButton1Click:Connect(function()
            if e80bb697e2.active then
                e9a212eed()
            else
                d2049ec524()
            end
        end);
        ffe87d7280:GetPropertyChangedSignal("Position"):Connect(function()
            if not e84a6 then
                aae464 = ffe87d7280.Position
            end
        end)
    end;
    local da80f08e2c = false;
    local a2bb16;
    pcall(function()
        local baa2411 = require(ab09bbfd.Modules.Algorithms);
        a2bb16 = baa2411.getSpeedLimitAtPos;
        baa2411.getSpeedLimitAtPos = function(...)
            if da80f08e2c then
                return 9999
            end;
            return a2bb16(...)
        end
    end);
    local function b26f29()
        if ba603 then
            pcall(function() ba603:Destroy()
            end);
            ba603 = nil
        end;
        ba603 = fa35c2f36;
        d10e82364 = true;
        pcall(function()
            if getgenv().__NFSCALE_CONN then
                pcall(function() getgenv().__NFSCALE_CONN:Disconnect()
                end);
                getgenv().__NFSCALE_CONN = nil
            end;
            local c198b9bcb = workspace.CurrentCamera;
            local abbf1 = function()
                local e34360d15 = workspace.CurrentCamera;
                if not e34360d15 then
                    return
                end;
                local bb6dd0 = e34360d15.ViewportSize;
                if bb6dd0.X < 1 or bb6dd0.Y < 1 then
                    return
                end;
                local db22afe = math.min(bb6dd0.X / 1330, bb6dd0.Y / 790);
                db22afe = math.clamp(db22afe, 0.48, 1);
                if type(ba603.SetDPIScale) == "function" then
                    ba603:SetDPIScale(db22afe)
                elseif type(a6fda.SetUIScale) == "function" then
                    a6fda:SetUIScale(db22afe)
                elseif a6fda and a6fda.UIScaleObj then
                    a6fda.UIScaleObj.Scale = db22afe
                end
            end;
            abbf1();
            task.delay(1.1, abbf1);
            task.delay(2.6, abbf1);
            if c198b9bcb then
                getgenv().__NFSCALE_CONN = c198b9bcb:GetPropertyChangedSignal("ViewportSize"):Connect(function() task.wait(0.3);
                    abbf1()
                end)
            end
        end);
        local e8bf83 = ba603.Parent;
        if e8bf83 then
            local function df9e0e4(e196bf471a)
                if e196bf471a:IsA("TextLabel") or e196bf471a:IsA("TextButton") then
                    if e196bf471a.Font ~= Enum.Font.Code then
                        e196bf471a.Font = Enum.Font.PermanentMarker
                    end
                end
            end;
            for b535b, b7f9228019 in ipairs(e8bf83:GetDescendants()) do
                df9e0e4(b7f9228019)
            end;
            e8bf83.DescendantAdded:Connect(df9e0e4)
        end;
        local e847b1b34a = ba603:Tag({Title = "当前时间: 00:00:00", Icon = "clock", Color = Color3.fromHex("#FFFFFF"), Border = true});
        local c54d4754fc = 0;
        b90a1.Heartbeat:Connect(function()
            if tick() - c54d4754fc >= 0.1 then
                e847b1b34a:SetTitle("当前时间: " .. os.date("!%H:%M:%S", os.time() + 28800));
                c54d4754fc = tick()
            end
        end);
        ba603:EditOpenButton({Title = c6d246 or(a22e1a0a6 .. "<font color='#00E5FF'>" .. tostring(fb15c7ba4.ver or "1.0") .. "</font>"), Icon = "crown",
            CornerRadius = UDim.new(1, 16), StrokeThickness = 1.5, Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromHex("26D6ED")),
            ColorSequenceKeypoint.new(0.3, Color3.fromHex("74E5F4")), ColorSequenceKeypoint.new(0.6, Color3.fromHex("C6EAEF")), ColorSequenceKeypoint.new(1, Color3.fromHex("CEEDF1")
            )}), Draggable = true});
        local e527b2ab = ba603.UIElements.Main;
        if e527b2ab then
            local c92610 = Instance.new("UIStroke");
            c92610.Name = "MainBorder";
            c92610.Thickness = 3;
            c92610.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
            c92610.LineJoinMode = Enum.LineJoinMode.Round;
            c92610.Enabled = b2c86589.borderEnabled;
            c92610.Parent = e527b2ab;
            local cc70b839 = Instance.new("UIGradient");
            cc70b839.Name = "BorderGradient";
            cc70b839.Parent = c92610;
            d78be655(nil, b2c86589.isBorderRainbow ~= false)
        end;
        local fd21df2 = ba603:Tab({Title = "主页", Icon = "home", Locked = false});
        fd21df2:Paragraph({Title = "NF", Desc = "NF 精简版", Image = "zap", ImageSize = 32});
        fd21df2:Paragraph({Title = "玩家", Desc = "当前服务器ID: " .. game.PlaceId, Image = "users", ImageSize = 32});
        local d398fa2 = ba603:Tab({Title = "UI设置", Icon = "settings", Locked = false});
        d398fa2:Paragraph({Title = "安全提示", Desc = "官方服务器建议用小号，先只开自动化和界面辅助；自瞄、透视、传送这类容易被举报，别一次全开。私人服再放开。", Image = "shield", ImageSize = 32});
        d398fa2:Toggle({Title = "自定义光标", Value = false, Callback = function(a9fb8a7709) pcall(function()
                if type(ba603.ToggleCustomCursor) == "function" then
                    ba603:ToggleCustomCursor(a9fb8a7709)
                end
            end)
        end});
        local e319ba = d398fa2:Toggle({Title = "在线面板", Value = false, Callback = function(c255b76cf) pcall(function()
                local d064bdd01b = e6eae92().__NF_PANEL;
                if typeof(d064bdd01b) == "Instance" then
                    d064bdd01b.Visible = c255b76cf
                end
            end)
        end});
        e6eae92().__NF_PANEL_TG = e319ba;
        d398fa2:Dropdown({Title = "通知位置", Values = {"左", "右"}, Value = "右", Callback = function(ce6d7082) pcall(function()
                if type(a6fda.SetNotifySide) == "function" then
                    a6fda:SetNotifySide(ce6d7082 == "左" and "Left" or "Right")
                elseif type(a6fda.SetNotificationLower) == "function" then
                    a6fda:SetNotificationLower(ce6d7082 == "左")
                end
            end)
        end});
        d398fa2:Dropdown({Title = "DPI缩放", Values = {"50%", "75%", "100%", "125%", "150%", "175%", "200%"}, Value = "100%", Callback = function(f3bb80a)
            local d612c0 = tonumber(f3bb80a:gsub("%%", ""));
            if d612c0 then
                pcall(function()
                    if type(ba603.SetDPIScale) == "function" then
                        ba603:SetDPIScale(d612c0 / 100)
                    elseif type(a6fda.SetUIScale) == "function" then
                        a6fda:SetUIScale(d612c0 / 100)
                    elseif a6fda and a6fda.UIScaleObj then
                        a6fda.UIScaleObj.Scale = d612c0 / 100
                    end
                end)
            end
        end});
        d398fa2:Keybind({Title = "菜单按键", Value = "RightShift", Callback = function(cde88d4) ba603:SetToggleKey(Enum.KeyCode[cde88d4])
        end});
        d398fa2:Divider();
        d398fa2:Toggle({Title = "随机背景图", Value = b2c86589.randomBg, Callback = function(e4ffc6e) b2c86589.randomBg = e4ffc6e;
            bff3a5()
        end});
        d398fa2:Divider();
        d398fa2:Toggle({Title = "启用边框颜色", Value = b2c86589.borderEnabled, Callback = function(e727d74) b2c86589.borderEnabled = e727d74;
            bff3a5();
            local d979d44 = ba603 and ba603.UIElements and ba603.UIElements.Main;
            local e4ab85d = d979d44 and d979d44:FindFirstChild("MainBorder");
            if e4ab85d then
                e4ab85d.Enabled = e727d74
            end
        end});
        d398fa2:Dropdown({Title = "边框颜色", Values = {"旋转彩虹", "默认白色", "红色", "橙色", "黄色", "绿色", "青色", "蓝色", "紫色", "粉色"}, Value = b2c86589.isBorderRainbow and "旋转彩虹" or "默认白色",
            Callback = function(f032c)
            if f032c == "旋转彩虹" then
                d78be655(nil, true)
            elseif f032c == "默认白色" then
                d78be655(Color3.new(1, 1, 1), false)
            else
                d78be655(bd57748(f032c), false)
            end
        end});
        d398fa2:Divider();
        d398fa2:Dropdown({Title = "文字颜色", Values = {"默认", "青色", "粉色", "紫色", "橙色", "红色", "绿色", "蓝色", "黄色", "白色", "彩虹"}, Value = "默认", Callback = function(e97a716c4)
            df7ce9d = e97a716c4
        end});
        d398fa2:Button({Title = "确认应用文字颜色", Icon = "check", Callback = function()
            local e278699e = a6fda.GetThemes();
            if not e278699e or not e278699e.Dark then
                return
            end;
            if c32a2f338 then
                c32a2f338:Disconnect();
                c32a2f338 = nil
            end;
            if df7ce9d == "彩虹" then
                c32a2f338 = b90a1.Heartbeat:Connect(function()
                    local ca38d = e94a762f(5);
                    e278699e.Dark.Text = ca38d;
                    e278699e.Dark.Placeholder = ca38d;
                    e278699e.Dark.Button = ca38d;
                    e278699e.Dark.TabTitle = ca38d;
                    a6fda:SetTheme("Dark")
                end)
            elseif df7ce9d and df7ce9d ~= "默认" then
                local ad51d940e = bd57748(df7ce9d);
                e278699e.Dark.Text = ad51d940e;
                e278699e.Dark.Placeholder = ad51d940e;
                e278699e.Dark.Button = ad51d940e;
                e278699e.Dark.TabTitle = ad51d940e;
                a6fda:SetTheme("Dark")
            else
                a6fda:SetTheme("Dark")
            end
        end});
        local efc82 =(tostring(game.PlaceId) == "104841616983113");
        if not efc82 then
            local ea7d5c, b69ec7e95e = pcall(function()
                return game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name
            end);
            if ea7d5c and b69ec7e95e then
                local bff6bbc = string.lower(tostring(b69ec7e95e));
                if string.find(bff6bbc, "aurelio") or string.find(tostring(b69ec7e95e), "圣奥里") then
                    efc82 = true
                end
            end
        end;
        local b0df6e621 = ba603:Section({Title = "功能", Opened = true});
        local c6ee9343 = b0df6e621:Tab({Title = "主要功能", Icon = "sliders-h"});
        c6ee9343:Toggle({Title = "无限体力", Default = false, Callback = function(e1347) aad89.stamina = e1347
        end});
        c6ee9343:Toggle({Title = "无限饥饿", Default = false, Callback = function(d10db7) aad89.food = d10db7
        end});
        c6ee9343:Toggle({Title = "隐身", Default = false, Callback = c01a3dcb});
        c6ee9343:Toggle({Title = "显示隐身悬浮窗", Default = false, Callback = function(b62ce4d) f26d68e1 = b62ce4d;
            if b62ce4d then
                b1376089f0()
            else
                ddf20bf250()
            end
        end});
        c6ee9343:Toggle({Title = "锁定隐身悬浮窗位置", Default = false, Callback = function(e07aea93e) c26fbb97b4 = e07aea93e;
            if f6f0a4c50 then
                f6f0a4c50.Active = not e07aea93e;
                f6f0a4c50.Draggable = not e07aea93e
            end
        end});
        c6ee9343:Toggle({Title = "自动捡钱", Default = false, Callback = function(e8bd8c) aad89.autoMoney = e8bd8c
        end});
        c6ee9343:Toggle({Title = "无限子弹", Default = false, Callback = function(ce389) aad89.infiniteAmmo = ce389
        end});
        c6ee9343:Toggle({Title = "防摔伤", Default = false, Callback = function(a04c70b7) aad89.noFallDamage = a04c70b7
        end});
        c6ee9343:Toggle({Title = "防布娃娃", Default = false, Callback = function(fc4cdb94) aad89.noRagdoll = fc4cdb94
        end});
        c6ee9343:Toggle({Title = "防越狱拉回", Default = false, Callback = e766768a1a});
        c6ee9343:Toggle({Title = "战斗拦截", Default = false, Callback = eebf0});
        c6ee9343:Toggle({Title = "快速射击", Default = false, Callback = function(dc24a) aad89.rapidFire = dc24a;
            if dc24a then
                cb030()
            end
        end});
        local e815ae4 = b0df6e621:Tab({Title = "战斗", Icon = "crosshairs"});
        e815ae4:Toggle({Title = "杀戮光环", Default = false, Callback = function(d1472137b) a9811eb.auraEnabled = d1472137b
        end});
        e815ae4:Toggle({Title = "只攻击警察", Default = false, Callback = function(f13c5) a9811eb.auraOnlyPolice = f13c5;
            if f13c5 then
                a9811eb.auraOnlyCivilian = false
            end
        end});
        e815ae4:Toggle({Title = "只攻击平民", Default = false, Callback = function(b60bf6) a9811eb.auraOnlyCivilian = b60bf6;
            if b60bf6 then
                a9811eb.auraOnlyPolice = false
            end
        end});
        e815ae4:Toggle({Title = "战斗检测", Default = false, Callback = function(ac07336b8) a9811eb.auraCombatCheck = ac07336b8
        end});
        e815ae4:Slider({Title = "攻击范围", Value = {Min = 10, Max = 500, Default = 50}, Callback = function(aa7d1) a9811eb.auraRange = aa7d1
        end});
        e815ae4:Slider({Title = "伤害倍率", Value = {Min = 1, Max = 100, Default = 5}, Callback = function(d79e213) a9811eb.auraDamage = d79e213
        end});
        local b9f47a554 = b0df6e621:Tab({Title = "自瞄", Icon = "crosshairs"});
        b9f47a554:Toggle({Title = "开启/关闭自瞄", Default = false, Callback = function(f39a15d) bd419.enabled = f39a15d
        end});
        b9f47a554:Toggle({Title = "显示Fov圈", Default = false, Callback = function(bf49002) bd419.showFov = bf49002
        end});
        b9f47a554:Toggle({Title = "显示准心", Default = false, Callback = function(ca7064c) bd419.showCrosshair = ca7064c
        end});
        b9f47a554:Toggle({Title = "显示追踪线", Default = false, Callback = function(e012edf) bd419.showTracer = e012edf
        end});
        b9f47a554:Toggle({Title = "队伍检测", Default = false, Callback = function(de09f350c) bd419.teamCheck = de09f350c
        end});
        b9f47a554:Toggle({Title = "好友检测", Default = false, Callback = function(c1fbec5) bd419.friendCheck = c1fbec5
        end});
        b9f47a554:Toggle({Title = "墙壁检测", Default = false, Callback = function(e629e50a) bd419.wallCheck = e629e50a
        end});
        b9f47a554:Toggle({Title = "预判自瞄", Default = false, Callback = function(f4a6544) bd419.prediction = f4a6544
        end});
        b9f47a554:Toggle({Title = "只自瞄警察", Default = false, Callback = function(b0377) bd419.onlyPolice = b0377;
            if b0377 then
                bd419.onlyCivilian = false
            end
        end});
        b9f47a554:Toggle({Title = "只自瞄平民", Default = false, Callback = function(a162e149f1) bd419.onlyCivilian = a162e149f1;
            if a162e149f1 then
                bd419.onlyPolice = false
            end
        end});
        b9f47a554:Toggle({Title = "战斗检测", Default = false, Callback = function(a12e499ea) bd419.combatCheck = a12e499ea
        end});
        b9f47a554:Dropdown({Title = "优先锁定模式", Values = {"准心最近", "距离最近", "血量最低"}, Value = "准心最近", Callback = function(ee52e63d) bd419.targetMode = ee52e63d
        end});
        b9f47a554:Dropdown({Title = "瞄准身体部位", Values = {"头", "胸", "左手", "右手", "左腿", "右腿"}, Value = "头", Callback = function(b188a975) bd419.targetPart = b188a975
        end});
        b9f47a554:Slider({Title = "Fov圈大小", Value = {Min = 1, Max = 500, Default = 50}, Callback = function(fa76a5b) bd419.fov = fa76a5b
        end});
        b9f47a554:Slider({Title = "自瞄平滑度", Value = {Min = 1, Max = 10, Default = 10}, Callback = function(d626c3) bd419.smoothness = d626c3 / 10
        end});
        b9f47a554:Slider({Title = "Fov圈厚度", Value = {Min = 1, Max = 5, Default = 2}, Callback = function(f4be0fd18f) bd419.fovThickness = f4be0fd18f
        end});
        b9f47a554:Dropdown({Title = "颜色选择", Values = {"红色", "黄色", "绿色", "蓝色", "紫色", "白色", "黑色", "彩虹色"}, Value = "红色", Callback = function(a89be7a) bd419.color = a89be7a
        end});
        local ef1110 = b0df6e621:Tab({Title = "Ragebot", Icon = "bot"});
        ef1110:Toggle({Title = "Ragebot", Default = false, Callback = function(e45a95b) d6a6901864.enabled = e45a95b
        end});
        ef1110:Slider({Title = "攻击距离", Value = {Min = 10, Max = 500, Default = 150}, Step = 1, Callback = function(d5ec95) d6a6901864.range = d5ec95
        end});
        ef1110:Slider({Title = "攻击间隔", Value = {Min = 0.01, Max = 1, Default = 0.05}, Step = 0.01, Callback = function(be713154) d6a6901864.interval = be713154
        end});
        ef1110:Dropdown({Title = "攻击部位", Values = {"头部", "躯干", "左臂", "右臂", "左腿", "右腿"}, Value = "头部", Callback = function(e1706629da) d6a6901864.bodyPart = e2c57[e1706629da] or "Head"
        end});
        ef1110:Toggle({Title = "职业检测", Default = false, Callback = function(d183c) d6a6901864.jobCheck = d183c
        end});
        ef1110:Toggle({Title = "墙壁检测", Default = false, Callback = function(b4d54ac4a) d6a6901864.wallCheck = b4d54ac4a
        end});
        ef1110:Toggle({Title = "活体检测", Default = false, Callback = function(bd7aa) d6a6901864.aliveCheck = bd7aa
        end});
        ef1110:Toggle({Title = "战斗状态检测", Default = false, Callback = function(fd6c9) d6a6901864.combatCheck = fd6c9
        end});
        ef1110:Toggle({Title = "锁定警察", Default = false, Callback = function(ad817c) d6a6901864.policeLock = ad817c;
            if ad817c then
                d6a6901864.civilianLock = false
            end
        end});
        ef1110:Toggle({Title = "锁定平民", Default = false, Callback = function(da5a63745) d6a6901864.civilianLock = da5a63745;
            if da5a63745 then
                d6a6901864.policeLock = false
            end
        end});
        ef1110:Toggle({Title = "弹道显示", Default = false, Callback = function(b481a81) d6a6901864.beam = b481a81
        end});
        local c00c7 = b0df6e621:Tab({Title = "范围", Icon = "bullseye"});
        c00c7:Toggle({Title = "开启/关闭范围", Default = false, Callback = function(afacd94e) b12b8.active = afacd94e;
            if not afacd94e then
                for edacbecc, f01150a in ipairs(e0f37:GetPlayers()) do
                    if f01150a.Character then
                        a6a124(f01150a.Character)
                    end
                end
            end
        end});
        c00c7:Input({Title = "范围大小设置", Value = "10", Callback = function(be681a9cb2)
            local c1c60 = tonumber(be681a9cb2);
            if c1c60 and c1c60 > 0 then
                b12b8.size = c1c60
            end
        end});
        c00c7:Input({Title = "范围透明度设置(0-1)", Value = "0.7", Callback = function(d0f3723)
            local f64d9 = tonumber(d0f3723);
            if f64d9 and f64d9 >= 0 and f64d9 <= 1 then
                b12b8.transparency = f64d9
            end
        end});
        c00c7:Dropdown({Title = "选择范围颜色", Values = {"红色", "蓝色", "黄色", "绿色", "青色", "橙色", "紫色", "白色", "黑色", "彩虹色"}, Value = "红色", Callback = function(f9f1a) b12b8.color = f9f1a;
            b12b8.rainbow =(f9f1a == "彩虹色")
        end});
        c00c7:Dropdown({Title = "选择范围材质", Values = {"Neon", "Plastic", "Wood", "Slate", "Concrete", "Metal", "SmoothPlastic"}, Value = "Neon", Callback = function(bf56a3db)
            b12b8.material = bf56a3db
        end});
        c00c7:Toggle({Title = "NPC范围", Default = false, Callback = function(fd6cd73c) b12b8.affectNPC = fd6cd73c
        end});
        c00c7:Toggle({Title = "队伍检测", Default = false, Callback = function(fad1f31bc) b12b8.teamCheck = fad1f31bc
        end});
        c00c7:Toggle({Title = "活体检测", Default = false, Callback = function(fd2254e259) b12b8.checkCorpses = fd2254e259
        end});
        c00c7:Toggle({Title = "显示轮廓", Default = false, Callback = function(d269a833f) b12b8.outline = d269a833f
        end});
        c00c7:Toggle({Title = "启用/禁用碰撞", Default = false, Callback = function(b2036df) b12b8.collision = b2036df
        end});
        c00c7:Toggle({Title = "发光效果", Default = false, Callback = function(dcc6f643) b12b8.glow = dcc6f643
        end});
        c00c7:Toggle({Title = "脉动效果", Default = false, Callback = function(b9a087b) b12b8.pulse = b9a087b
        end});
        local a1c41315 = b0df6e621:Tab({Title = "玩家", Icon = "user"});
        a1c41315:Toggle({Title = "开启/关闭跳跃", Default = false, Callback = function(b1555d0ce) b1f13ca59b.jumpEnabled = b1555d0ce;
            if b1555d0ce then
                dccc356()
            else
                bf876326f()
            end
        end});
        a1c41315:Slider({Title = "设置跳跃高度", Value = {Min = 50, Max = 400, Default = 50}, Callback = function(fef9cac74) b1f13ca59b.jumpPower = fef9cac74
        end});
        a1c41315:Slider({Title = "设置跳跃倍数", Value = {Min = 1, Max = 10, Default = 1}, Callback = function(e55cc67f79) b1f13ca59b.jumpMultiplier = e55cc67f79
        end});
        a1c41315:Toggle({Title = "无限跳跃", Default = false, Callback = function(fbf4c3331) b1f13ca59b.infiniteJump = fbf4c3331
        end});
        local fb1a3 = a1c41315:Toggle({Title = "飞行", Default = false, Callback = function(c0ed239c91)
            if c0ed239c91 then
                if tostring(game.PlaceId) == "104841616983113" then
                    pcall(function() e1260f("圣奥里有服务端反作弊，飞行属于高风险，建议小号，速度别拉满", 8)
                    end)
                end;
                ee7d19986()
            else
                e06ca13()
            end
        end});
        bedac3 = fb1a3;
        a1c41315:Dropdown({Title = "飞行模式", Values = {"物理", "传送"}, Value = "物理", Callback = function(bf33a0) b1f13ca59b.flyMode = bf33a0;
            if b1f13ca59b.flyEnabled then
                e06ca13();
                task.defer(function() ee7d19986()
                end)
            end
        end});
        a1c41315:Slider({Title = "飞行速度", Value = {Min = 5, Max = 120, Default = 12}, Step = 1, Callback = function(a0f58c5) b1f13ca59b.flySpeed = a0f58c5
        end});
        a1c41315:Toggle({Title = "悬浮飞行按钮", Default = false, Callback = function(eeef77) ab74a6a = eeef77;
            f8641915b()
        end});
        a1c41315:Toggle({Title = "走路加速", Default = false, Callback = function(c6dcb) b1f13ca59b.walkEnabled = c6dcb;
            if c6dcb then
                ef4b35ffbc()
            else
                c9b6d19()
            end
        end});
        a1c41315:Slider({Title = "走路速度", Value = {Min = 16, Max = 500, Default = 200}, Step = 1, Callback = function(a472d) b1f13ca59b.walkSpeed = a472d
        end});
        a1c41315:Toggle({Title = "穿墙", Default = false, Callback = function(a591b04d) b1f13ca59b.noclip = a591b04d;
            if a591b04d then
                cde94()
            else
                da243()
            end
        end});
        a1c41315:Toggle({Title = "载具飞行（飞车）", Default = false, Callback = function(abe9d97a)
            if abe9d97a then
                d2049ec524()
            else
                e9a212eed()
            end
        end});
        a1c41315:Toggle({Title = "悬浮飞车按钮", Default = false, Callback = function(cb9dfb89) c2014970c = cb9dfb89;
            fc0ad9()
        end});
        if efc82 then
            local dc6ea = b0df6e621:Tab({Title = "警察功能", Icon = "handcuffs"});
            dc6ea:Toggle({Title = "自动铐", Default = false, Callback = function(ef5272b3) aad89.autoCuff = ef5272b3;
                if ef5272b3 then
                    f16d33b49()
                end
            end});
            dc6ea:Toggle({Title = "自动传送", Default = false, Callback = function(c7e5c082) c2341af8b.teleport = c7e5c082
            end});
            dc6ea:Toggle({Title = "战斗检测", Default = false, Callback = function(c73a77) c2341af8b.combatCheck = c73a77
            end});
            dc6ea:Slider({Title = "范围", Value = {Min = 10, Max = 500, Default = 200}, Step = 5, Callback = function(f744954) c2341af8b.range = f744954
            end});
            dc6ea:Slider({Title = "间隔", Value = {Min = 0.1, Max = 3, Default = 0.5}, Step = 0.1, Callback = function(b590a884) c2341af8b.delay = b590a884
            end})
        end;
        local af12f = b0df6e621:Tab({Title = "ESP", Icon = "eye"});
        af12f:Toggle({Title = "玩家透视总开关", Default = false, Callback = function(db4966e) ef65f9f91.enabled = db4966e;
            if not db4966e then
                for d1841 in pairs(ef65f9f91.trackers) do
                    f3e8a(d1841)
                end
            else
                d9051da()
            end
        end});
        af12f:Toggle({Title = "显示名字", Default = true, Callback = function(a73cffb) ef65f9f91.name = a73cffb
        end});
        af12f:Toggle({Title = "显示距离", Default = true, Callback = function(ff53319b58) ef65f9f91.distance = ff53319b58
        end});
        af12f:Toggle({Title = "显示血量", Default = true, Callback = function(f60426dd) ef65f9f91.health = f60426dd
        end});
        af12f:Toggle({Title = "显示高亮", Default = true, Callback = function(a764486f) ef65f9f91.highlight = a764486f
        end});
        af12f:Toggle({Title = "显示追踪线", Default = false, Callback = function(c089c7) ef65f9f91.tracer = c089c7
        end});
        af12f:Dropdown({Title = "追踪线起点", Values = {"屏幕底部", "屏幕中心", "屏幕顶部"}, Value = "屏幕底部", Callback = function(fe69d) ef65f9f91.tracerOrigin = fe69d
        end});
        local ed97cf = {"逃犯", "厨师", "平民", "配送员", "农民", "消防员", "警察", "医护人员", "囚犯", "道路服务", "交通"};
        af12f:Dropdown({Title = "选择透视队伍", Values = ed97cf, Value = ed97cf, Multi = true, AllowNone = true, Callback = function(b4f66a4e0)
            for f13253f0 in pairs(ef65f9f91.selectedTeams) do
                ef65f9f91.selectedTeams[f13253f0] = false
            end;
            ef65f9f91.showFugitive = false;
            for a8fadaedc1, dea6396 in ipairs(b4f66a4e0) do
                if dea6396 == "逃犯" then
                    ef65f9f91.showFugitive = true
                else
                    for b964cd3c, fbc481a8 in pairs(a12e4) do
                        if fbc481a8 == dea6396 then
                            ef65f9f91.selectedTeams[b964cd3c] = true
                        end
                    end
                end
            end;
            d9051da()
        end});
        ba603:OnClose(function() d10e82364 = false;
            ba603 = nil
        end);
        ba603:OnDestroy(function() d10e82364 = false;
            ba603 = nil
        end)
    end;
    do
        local c7c7e5 = e6eae92();
        if c7c7e5.__NF_SPLASHED then
            b26f29()
        else
            c7c7e5.__NF_SPLASHED = true;
            local a944f0a049 = nil;
            pcall(function() a944f0a049 = gethui()
            end);
            if not a944f0a049 then
                a944f0a049 = game:GetService("CoreGui")
            end;
            local f42ec4 = Instance.new("ScreenGui");
            f42ec4.Name = "NFSplash";
            f42ec4.IgnoreGuiInset = true;
            f42ec4.ResetOnSpawn = false;
            f42ec4.DisplayOrder = 200;
            pcall(function() f42ec4.Parent = a944f0a049
            end);
            if not f42ec4.Parent then
                pcall(function() f42ec4.Parent = bc221db1:FindFirstChild("PlayerGui")
                end)
            end;
            if not f42ec4.Parent then
                pcall(function() f42ec4:Destroy()
                end);
                b26f29();
                e1260f("界面库加载完成", 4);
                return
            end;
            local af1b75 = Instance.new("Frame");
            af1b75.Size = UDim2.new(0, 660, 0, 480);
            af1b75.Position = UDim2.new(0.5, 0, 0.42, 0);
            af1b75.AnchorPoint = Vector2.new(0.5, 0.5);
            af1b75.BackgroundColor3 = Color3.fromRGB(9, 9, 11);
            af1b75.BackgroundTransparency = 0;
            af1b75.BorderSizePixel = 0;
            af1b75.Parent = f42ec4;
            local fa74ee421 = Instance.new("UICorner");
            fa74ee421.CornerRadius = UDim.new(0, 18);
            fa74ee421.Parent = af1b75;
            local f8c701f2d = Instance.new("UIStroke");
            f8c701f2d.Color = Color3.fromRGB(34, 34, 40);
            f8c701f2d.Thickness = 1;
            f8c701f2d.Parent = af1b75;
            local b039c5 = Instance.new("TextLabel");
            b039c5.Size = UDim2.new(0, 420, 0, 30);
            b039c5.Position = UDim2.new(0, 24, 0, 26);
            b039c5.BackgroundTransparency = 1;
            b039c5.Text = a22e1a0a6;
            b039c5.TextXAlignment = Enum.TextXAlignment.Left;
            b039c5.Font = Enum.Font.GothamBlack;
            b039c5.TextSize = 24;
            b039c5.TextColor3 = Color3.fromRGB(238, 127, 180);
            b039c5.Parent = af1b75;
            local ddf124 = Instance.new("TextLabel");
            ddf124.Size = UDim2.new(0, 420, 0, 20);
            ddf124.Position = UDim2.new(0, 24, 0, 58);
            ddf124.BackgroundTransparency = 1;
            ddf124.Text = "脚本加载器 · 冰蓝版";
            ddf124.TextXAlignment = Enum.TextXAlignment.Left;
            ddf124.Font = Enum.Font.GothamMedium;
            ddf124.TextSize = 13;
            ddf124.TextColor3 = Color3.fromRGB(138, 140, 148);
            ddf124.Parent = af1b75;
            local f52054 = Instance.new("TextLabel");
            f52054.Size = UDim2.new(0, 612, 0, 150);
            f52054.Position = UDim2.new(0, 24, 0, 112);
            f52054.BackgroundTransparency = 1;
            f52054.RichText = true;
            f52054.TextXAlignment = Enum.TextXAlignment.Left;
            f52054.TextYAlignment = Enum.TextYAlignment.Top;
            f52054.Font = Enum.Font.GothamMedium;
            f52054.TextSize = 17;
            f52054.TextWrapped = true;
            f52054.TextColor3 = Color3.fromRGB(236, 238, 243);
            local af25d2 = tostring(NFB_USER or(bc221db1 and bc221db1.DisplayName) or "玩家");
            local dfbf2c63 = tostring(fb15c7ba4.ver or "2026.11.29df");
            f52054.Text = "尊敬的用户 <font color='#9ED8F5'>" .. af25d2 .. "</font>\n您使用的 " .. a22e1a0a6 .. " 当前版本号是: <font color='#9ED8F5'>" .. dfbf2c63 .. "</font>\n<font color='#8B8F98'>脚本已就绪！</font>";
            f52054.Parent = af1b75;
            local fbfe99 = Instance.new("TextButton");
            fbfe99.Size = UDim2.new(0, 96, 0, 40);
            fbfe99.Position = UDim2.new(0, 416, 0, 416);
            fbfe99.BackgroundColor3 = Color3.fromRGB(30, 30, 34);
            fbfe99.BorderSizePixel = 0;
            fbfe99.Text = "取消";
            fbfe99.Font = Enum.Font.GothamMedium;
            fbfe99.TextSize = 14;
            fbfe99.TextColor3 = Color3.fromRGB(228, 230, 236);
            fbfe99.AutoButtonColor = true;
            fbfe99.Parent = af1b75;
            local d63395e6 = Instance.new("UICorner");
            d63395e6.CornerRadius = UDim.new(0, 10);
            d63395e6.Parent = fbfe99;
            local ffa443 = Instance.new("TextButton");
            ffa443.Size = UDim2.new(0, 112, 0, 40);
            ffa443.Position = UDim2.new(0, 524, 0, 416);
            ffa443.BackgroundColor3 = Color3.fromRGB(62, 62, 68);
            ffa443.BorderSizePixel = 0;
            ffa443.Text = "→  执行";
            ffa443.Font = Enum.Font.GothamMedium;
            ffa443.TextSize = 14;
            ffa443.TextColor3 = Color3.fromRGB(244, 246, 250);
            ffa443.AutoButtonColor = true;
            ffa443.Parent = af1b75;
            local e7fa09 = Instance.new("UICorner");
            e7fa09.CornerRadius = UDim.new(0, 10);
            e7fa09.Parent = ffa443;
            task.delay(9, function()
                if f42ec4.Parent then
                    pcall(function() f42ec4:Destroy()
                    end);
                    pcall(function() b26f29()
                    end);
                    e1260f("脚本已就绪", 5)
                end
            end);
            ffa443.MouseButton1Click:Connect(function() pcall(function() f42ec4:Destroy()
                end);
                b26f29();
                e1260f("欢迎 " .. af25d2 .. "，脚本已就绪", 6)
            end);
            fbfe99.MouseButton1Click:Connect(function() pcall(function() f42ec4:Destroy()
                end);
                pcall(function() ba603 = nil;
                    fa35c2f36:Destroy()
                end)
            end)
        end
    end
end;
function d811a421(f65813, f98b797a)
    local eb5d16a = e0fabd6db;
    local a44fd19 = {minutes = "∞", role = "创作者", color = "青色", animate = true, roleH = 27, minSize = 24};
    local e4efcfbf = {purple = {a = Color3.fromRGB(18, 75, 140), b = Color3.fromRGB(103, 167, 240), c = Color3.fromRGB(210, 229, 250), stroke = Color3.fromRGB(128,
        181, 242), shine = Color3.fromRGB(223, 237, 252)}, gold = {a = Color3.fromRGB(117, 79, 13), b = Color3.fromRGB(251, 190, 84), c = Color3.fromRGB(253, 231,
        192), stroke = Color3.fromRGB(250, 182, 65), shine = Color3.fromRGB(254, 242, 221)}, red = {a = Color3.fromRGB(120, 10, 20), b = Color3.fromRGB(255, 70, 90)
        , c = Color3.fromRGB(212, 239, 243), stroke = Color3.fromRGB(255, 90, 110), shine = Color3.fromRGB(232, 246, 248)}, cyan = {a = Color3.fromRGB(0, 90, 120),
        b = Color3.fromRGB(60, 220, 255), c = Color3.fromRGB(200, 250, 255), stroke = Color3.fromRGB(90, 230, 255), shine = Color3.fromRGB(220, 252, 255)}, white = {
        a = Color3.fromRGB(141, 148, 159), b = Color3.fromRGB(255, 255, 255), c = Color3.fromRGB(255, 255, 255), stroke = Color3.fromRGB(217, 219, 223), shine = Color3.fromRGB(255,
        255, 255)}};
    local function a86be35e8()
        return e4efcfbf[a44fd19.color] or e4efcfbf.purple
    end;
    local function af9372(ec2c57b)
        return ColorSequence.new({ColorSequenceKeypoint.new(0, ec2c57b.a), ColorSequenceKeypoint.new(0.25, ec2c57b.b), ColorSequenceKeypoint.new(0.5, ec2c57b.c)
            , ColorSequenceKeypoint.new(0.75, ec2c57b.b), ColorSequenceKeypoint.new(1, ec2c57b.a)})
    end;
    local function caf54e422()
        local c82413c2c3 = eb5d16a.Character;
        local b7b08 = c82413c2c3 and c82413c2c3:FindFirstChild("Head");
        local db4307 = b7b08 and b7b08:FindFirstChild("CustomOverheadTag");
        return db4307 and db4307:FindFirstChild("Container")
    end;
    local function e24a6a5e()
        for b3e1e, ad23a90678 in ipairs(b5ec5fdc50:GetPlayers()) do
            if ad23a90678 ~= eb5d16a and ad23a90678.Character and ad23a90678.Character:FindFirstChild("Head") then
                local c56ec50a77 = ad23a90678.Character.Head:FindFirstChild("CustomOverheadTag");
                local b7dbc = c56ec50a77 and c56ec50a77:FindFirstChild("Container");
                local a8752d = b7dbc and b7dbc:FindFirstChild("Role");
                if a8752d and a8752d:FindFirstChild("StyleFx") and a8752d.StyleFx:FindFirstChild("Glow") then
                    return a8752d
                end
            end
        end
    end;
    local function c36274(b3f9947b1, b150d99e82, ec40b)
        if b3f9947b1:IsA("UIGradient") then
            b3f9947b1.Color = ec40b
        end;
        if b3f9947b1:IsA("UIStroke") then
            b3f9947b1.Color = b150d99e82.stroke
        end;
        if b3f9947b1:IsA("ImageLabel") and b3f9947b1.Image ~= "" then
            b3f9947b1.ImageColor3 = b150d99e82.b
        end;
        for e2861c87, fcdd1f38ec in ipairs(b3f9947b1:GetChildren()) do
            c36274(fcdd1f38ec, b150d99e82, ec40b)
        end
    end;
    local function af3c017a99(dc8424)
        local b91d771ff = dc8424:FindFirstChild("Role");
        if b91d771ff and not(b91d771ff:FindFirstChild("StyleFx") and b91d771ff.StyleFx:FindFirstChild("Glow")) then
            local d0bdfe6 = e24a6a5e();
            if d0bdfe6 then
                b91d771ff:Destroy();
                b91d771ff = nil
            end
        end;
        if not b91d771ff then
            local d2728 = e24a6a5e();
            if d2728 then
                b91d771ff = d2728:Clone();
                b91d771ff.Parent = dc8424
            else
                b91d771ff = Instance.new("TextLabel");
                b91d771ff.Name = "Role";
                b91d771ff.BackgroundTransparency = 1;
                b91d771ff.BorderSizePixel = 0;
                b91d771ff.Font = Enum.Font.FredokaOne;
                b91d771ff.TextScaled = true;
                b91d771ff.TextColor3 = Color3.new(1, 1, 1);
                b91d771ff.ZIndex = 2;
                b91d771ff.Parent = dc8424;
                local df7f6 = Instance.new("Frame");
                df7f6.Name = "StyleFx";
                df7f6.BackgroundTransparency = 1;
                df7f6.Size = UDim2.fromScale(1, 1);
                df7f6.Position = UDim2.fromScale(0.5, 0.5);
                df7f6.AnchorPoint = Vector2.new(0.5, 0.5);
                df7f6.Parent = b91d771ff;
                for f13344, e96ddc75 in ipairs({"Outer", "Main", "Shine"}) do
                    local e591f7 = Instance.new("TextLabel");
                    e591f7.Name = e96ddc75;
                    e591f7.BackgroundTransparency = 1;
                    e591f7.BorderSizePixel = 0;
                    e591f7.Font = Enum.Font.FredokaOne;
                    e591f7.TextScaled = true;
                    e591f7.Size = UDim2.fromScale(1, 1);
                    e591f7.Position = UDim2.fromScale(0.5, 0.5);
                    e591f7.AnchorPoint = Vector2.new(0.5, 0.5);
                    e591f7.ZIndex = 4 + f13344;
                    e591f7.Parent = df7f6;
                    local ab0e8fea = Instance.new("UIStroke");
                    ab0e8fea.Parent = e591f7;
                    ab0e8fea.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
                end
            end
        end;
        b91d771ff.LayoutOrder = - 5;
        local cb0aa878d9 = tonumber(a44fd19.roleH) or 27;
        b91d771ff.Size = UDim2.fromOffset(math.floor(cb0aa878d9 * 11.1 + 0.5), cb0aa878d9);
        b91d771ff.Position = UDim2.fromScale(0.5, 0);
        b91d771ff.AnchorPoint = Vector2.new(0.5, 0);
        return b91d771ff
    end;
    local function e2b99(ec840)
        local e7e5d8d = a86be35e8();
        local da8c38f24f = af9372(e7e5d8d);
        ec840.Text = a44fd19.role;
        local b93aa21988 = ec840:FindFirstChild("UIGradient");
        if not b93aa21988 then
            b93aa21988 = Instance.new("UIGradient");
            b93aa21988.Parent = ec840
        end;
        b93aa21988.Color = da8c38f24f;
        local ac0b29dc3 = ec840:FindFirstChild("StyleFx");
        if ac0b29dc3 then
            pcall(c36274, ec840, e7e5d8d, da8c38f24f);
            for fc0f3a, dde5b5 in ipairs({"Outer", "Main", "Shine"}) do
                local a0746258c4 = ac0b29dc3:FindFirstChild(dde5b5);
                if a0746258c4 then
                    a0746258c4.Text = a44fd19.role;
                    a0746258c4.TextColor3 =(dde5b5 == "Outer") and e7e5d8d.stroke or Color3.new(1, 1, 1)
                end
            end
        end
    end;
    local function c42f698c0()
        if type(getgenv) == "function" then
            return getgenv()
        end;
        return _G
    end;
    local f749125 =((c42f698c0().__NF_HEADTAG or 0) + 1);
    c42f698c0().__NF_HEADTAG = f749125;
    task.spawn(function()
        local a3705f4c96 = os.clock();
        local e92a16;
        while c42f698c0().__NF_HEADTAG == f749125 do
            local dd0e9aff1 = caf54e422();
            if dd0e9aff1 then
                local bca1b0fc75 = dd0e9aff1:FindFirstChild("Minutes");
                if bca1b0fc75 and bca1b0fc75:IsA("TextLabel") then
                    local f1896 =(a44fd19.minutes == "∞" or a44fd19.minutes == "") and "∞ MINUTES" or(tostring(a44fd19.minutes) .. " MINUTES");
                    if bca1b0fc75.Text ~= f1896 then
                        bca1b0fc75.Text = f1896
                    end;
                    if bca1b0fc75.TextScaled then
                        bca1b0fc75.TextScaled = false
                    end;
                    if bca1b0fc75.TextSize ~= a44fd19.minSize then
                        bca1b0fc75.TextSize = a44fd19.minSize
                    end;
                    if bca1b0fc75.AutomaticSize ~= Enum.AutomaticSize.X then
                        bca1b0fc75.AutomaticSize = Enum.AutomaticSize.X
                    end;
                    if bca1b0fc75.TextXAlignment ~= Enum.TextXAlignment.Center then
                        bca1b0fc75.TextXAlignment = Enum.TextXAlignment.Center
                    end;
                    local f4d31d96 = bca1b0fc75:FindFirstChildOfClass("UITextSizeConstraint");
                    if f4d31d96 and f4d31d96.MaxTextSize < a44fd19.minSize then
                        f4d31d96.MaxTextSize = a44fd19.minSize + 4
                    end
                end;
                local f68c15e5 = af3c017a99(dd0e9aff1);
                local de0e1d90ac = a44fd19.role .. "|" .. a44fd19.color .. "|" .. tostring(a44fd19.roleH) .. "|" .. tostring(a44fd19.minSize);
                if f68c15e5 and de0e1d90ac ~= e92a16 then
                    e92a16 = de0e1d90ac;
                    pcall(e2b99, f68c15e5)
                end;
                if f68c15e5 and a44fd19.animate then
                    local e9dc58 = os.clock() - a3705f4c96;
                    local cc6e25eae = f68c15e5:FindFirstChild("UIGradient");
                    if cc6e25eae then
                        cc6e25eae.Rotation =(e9dc58 * 70) % 360
                    end;
                    local aa4564a0 = f68c15e5:FindFirstChild("StyleFx");
                    if aa4564a0 then
                        local c6fab, e7ebb0, e06924f4 = aa4564a0:FindFirstChild("Main"), aa4564a0:FindFirstChild("Shine"), aa4564a0:FindFirstChild("Outer");
                        local a2da7 = a86be35e8();
                        if c6fab then
                            local e9f1bf352e = c6fab:FindFirstChild("UIGradient");
                            if e9f1bf352e then
                                e9f1bf352e.Rotation =(- e9dc58 * 55) % 360
                            end;
                            local d931b = c6fab:FindFirstChild("UIStroke");
                            if d931b then
                                d931b.Transparency = 0.05 + 0.25 *(0.5 + 0.5 * math.sin(e9dc58 * 2.4))
                            end
                        end;
                        if e7ebb0 then
                            local afab8fc96 = e7ebb0:FindFirstChild("UIGradient");
                            if afab8fc96 then
                                afab8fc96.Offset = Vector2.new(math.sin(e9dc58 * 1.8) * 0.7, 0)
                            end;
                            e7ebb0.TextTransparency = 0.15 + 0.35 *(0.5 + 0.5 * math.sin(e9dc58 * 3.2))
                        end;
                        if e06924f4 then
                            local c7d8a61b44 = e06924f4:FindFirstChild("UIStroke");
                            if c7d8a61b44 then
                                c7d8a61b44.Thickness = 2 + math.sin(e9dc58 * 2.6) * 0.6
                            end
                        end
                    end
                end
            end;
            b96b2ecd.RenderStepped:Wait()
        end
    end);
    local aa0c2daad = {["紫色"] = "purple",["红色"] = "red",["金色"] = "gold",["青色"] = "cyan",["白色"] = "white"};
    local b6b9e = f65813:Tab({Title = "头顶标签", Icon = "tag", Locked = false});
    b6b9e:Paragraph({Title = "头顶称号", Desc = "改完即时生效，游戏里自带称号的服才生效", Image = "tag", ImageSize = 28});
    b6b9e:Input({Title = "称号文字", Value = "创作者", PlaceholderText = "输入称号文字", Callback = function(be2229a4)
        if type(be2229a4) == "string" and be2229a4 ~= "" then
            a44fd19.role = be2229a4
        end
    end});
    b6b9e:Input({Title = "显示时长", Value = "∞", PlaceholderText = "∞ 或数字", Callback = function(f8c69) a44fd19.minutes =(type(f8c69) == "string" and f8c69 ~= "")
        and f8c69 or "∞"
    end});
    b6b9e:Slider({Title = "称号字号", Value = {Min = 12, Max = 60, Default = 27}, Callback = function(ae788e) a44fd19.roleH = math.floor(ae788e + 0.5)
    end});
    b6b9e:Slider({Title = "时长字号", Value = {Min = 10, Max = 48, Default = 24}, Callback = function(af2be8) a44fd19.minSize = math.floor(af2be8 + 0.5)
    end});
    b6b9e:Dropdown({Title = "配色", Values = {"紫色", "金色", "红色", "青色", "白色"}, Value = "紫色", Callback = function(b3fb59967) a44fd19.color = aa0c2daad[b3fb59967] or "purple"
    end});
    b6b9e:Toggle({Title = "流光动画", Default = true, Callback = function(dcd48cb) a44fd19.animate = dcd48cb
    end});
    b6b9e:Button({Title = "恢复默认称号", Icon = "clock", Callback = function() a44fd19.role = "创作者";
        a44fd19.minutes = "∞";
        a44fd19.color = "青色";
        a44fd19.roleH = 27;
        a44fd19.minSize = 24;
        e1260f("头顶标签已恢复默认")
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
function cf4f7(bf41c2ded1, e01ee69e)
    local f77aa00 =(type(getgenv) == "function" and getgenv()) or _G;
    local function b3f4bb()
        if f77aa00.__NF_XA_RUNNING then
            e1260f("NF 面板已经启动过了");
            return
        end;
        f77aa00.__NF_XA_RUNNING = true;
        if type(setfenv) == "function" then
            pcall(setfenv, NFXa, f77aa00)
        end;
        local fa7edd1, ea3d9c8 = pcall(NFXa);
        if not fa7edd1 then
            f77aa00.__NF_XA_RUNNING = false;
            e1260f("NF 模块报错: " .. tostring(ea3d9c8), 8)
        end
    end;
    f77aa00.__NF_XA_LAUNCH = b3f4bb;
    local a339332201 = bf41c2ded1:Tab({Title = "NF 模块", Icon = "sparkles", Locked = false});
    a339332201:Paragraph({Title = "NF", Desc = "NF 定制版，独立面板，按需启动", Image = "sparkles", ImageSize = 30});
    a339332201:Toggle({Title = "开机自动启动 NF 面板", Default = false, Callback = function(d2606dbfa) f77aa00.__NF_XA_AUTO = d2606dbfa;
        if d2606dbfa and not f77aa00.__NF_XA_RUNNING then
            task.defer(b3f4bb)
        end
    end});
    a339332201:Button({Title = "启动 NF 面板", Icon = "play", Callback = b3f4bb});
    a339332201:Divider();
    a339332201:Paragraph({Title = "说明", Desc = "NF 面板会另开一个窗口，自带开关和快捷键", Image = "sparkles", ImageSize = 26})
end;
function InstallSATab(e40be97a7, bd6b103)
    local f08758c =(type(getgenv) == "function" and getgenv()) or _G;
    local f6adf48357 = game:GetService("Players");
    local d6013 = game:GetService("HttpService");
    local a031f4f51 = "https://xiaodaili.top/pycard/api/v1";
    local c009f03f = "";
    pcall(function() c009f03f = tostring(game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name)
    end);
    local function e009f(dc8d9504, da9022ff2a)
        local a924d042c1 = d6013:JSONEncode(da9022ff2a);
        local a382569, b3031f81 = pcall(function()
            if type(syn) == "table" and syn.request then
                return syn.request({Url = dc8d9504, Method = "POST", Headers = {["Content-Type"] = "application/json"}, Body = a924d042c1}).Body
            end;
            if type(http) == "table" and http.request then
                return http.request({Url = dc8d9504, Method = "POST", Headers = {["Content-Type"] = "application/json"}, Body = a924d042c1}).Body
            end;
            if type(request) == "function" then
                return request({Url = dc8d9504, Method = "POST", Headers = {["Content-Type"] = "application/json"}, Body = a924d042c1}).Body
            end;
            return nil
        end);
        if a382569 then
            return b3031f81
        end;
        return nil
    end;
    local dea002 = e40be97a7:Tab({Title = "服务器", Icon = "shield", Locked = false});
    dea002:Paragraph({Title = "当前游戏", Desc = tostring(c009f03f ~= "" and c009f03f or "未知") .. "  |  PlaceId " .. tostring(game.PlaceId), Image = "gamepad-2",
        ImageSize = 30});
    local c7ed6 = dea002:Paragraph({Title = "服务器", Desc = "读取中...", Image = "users", ImageSize = 28});
    local e32adc = dea002:Paragraph({Title = "同脚本在线", Desc = "点下面刷新", Image = "radar", ImageSize = 28});
    local a3372ea36 = dea002:Paragraph({Title = "最新公告", Desc = "暂无", Image = "megaphone", ImageSize = 28});
    local function bf4ae96(c2bfc577b, c674598) pcall(function()
            if type(c2bfc577b.SetDesc) == "function" then
                c2bfc577b:SetDesc(c674598);
                return
            end;
            if type(c2bfc577b.Set) == "function" then
                c2bfc577b:Set({Desc = c674598})
            end
        end)
    end;
    local function b9c3f028()
        local ade5d756 = 0;
        for ab587c, b35bafca in ipairs(f6adf48357:GetPlayers()) do
            ade5d756 = ade5d756 + 1
        end;
        local bb783dc59a = f6adf48357.LocalPlayer;
        local ae8e08d118 = bb783dc59a and tostring(bb783dc59a.Name) or "?";
        bf4ae96(c7ed6, "玩家 " .. tostring(ade5d756) .. " 人 | 我是 " .. ae8e08d118);
        local a0503a78 = e009f(a031f4f51 .. "/game/hb", {uid = tostring(bb783dc59a and bb783dc59a.UserId or 0), name = ae8e08d118, place = tostring(game.PlaceId)
            , place_name = c009f03f, ver = "nf"});
        if type(a0503a78) ~= "string" then
            bf4ae96(e32adc, "上报失败，检查网络");
            return
        end;
        local e8639f1914, b0d742f = pcall(function()
            return d6013:JSONDecode(a0503a78)
        end);
        if not e8639f1914 or type(b0d742f) ~= "table" then
            bf4ae96(e32adc, "数据解析失败");
            return
        end;
        local ed9669a9b = {};
        for af5be, a41164e in ipairs(b0d742f.peers or {}) do
            table.insert(ed9669a9b, tostring(a41164e.name))
        end;
        bf4ae96(e32adc, # ed9669a9b > 0 and("共 " .. tostring(# ed9669a9b) .. " 人：" .. table.concat(ed9669a9b, "、")) or "当前只有你");
        local ce1ea5154 = "";
        for f1633bca1d, b36a7 in ipairs(b0d742f.ann or {}) do
            ce1ea5154 = tostring(b36a7.text or "")
        end;
        bf4ae96(a3372ea36, ce1ea5154 ~= "" and ce1ea5154 or "暂无")
    end;
    dea002:Button({Title = "刷新服务器信息", Icon = "refresh-cw", Callback = function() b9c3f028();
        e1260f("已刷新")
    end});
    dea002:Toggle({Title = "每 60 秒自动刷新", Default = false, Callback = function(a3e449b7c8) f08758c.__NF_SA_AUTO = a3e449b7c8;
        if not a3e449b7c8 then
            f08758c.__NF_SA_LOOP_S = false;
            return
        end;
        if f08758c.__NF_SA_LOOP_S then
            return
        end;
        f08758c.__NF_SA_LOOP_S = true;
        task.spawn(function()
            while f08758c.__NF_SA_AUTO and f08758c.__NF_SA_LOOP_S do
                pcall(b9c3f028);
                task.wait(60)
            end;
            f08758c.__NF_SA_LOOP_S = false
        end)
    end});
    dea002:Button({Title = "复制服务器链接", Icon = "link", Callback = function()
        local f19b751 = pcall(function() setclipboard("https://www.roblox.com/games/" .. tostring(game.PlaceId))
        end);
        e1260f(f19b751 and "链接已复制" or "复制失败")
    end});
    dea002:Divider();
    dea002:Button({Title = "性能优化", Icon = "zap", Callback = function() pcall(function()
            local cccb81b = game:GetService("Lighting");
            cccb81b.GlobalShadows = false;
            local bfd92 = settings();
            bfd92.Rendering.QualityLevel = Enum.QualityLevel.Level01;
            bfd92.Rendering.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Level01
        end);
        e1260f("已切低画质，帧数会好点")
    end});
    dea002:Button({Title = "恢复默认画质", Icon = "rotate-ccw", Callback = function() pcall(function()
            local f076e3 = game:GetService("Lighting");
            f076e3.GlobalShadows = true;
            local a8672 = settings();
            a8672.Rendering.QualityLevel = Enum.QualityLevel.Level07
        end);
        e1260f("已恢复")
    end});
    dea002:Paragraph({Title = "说明", Desc = "这里显示当前服务器人数、同脚本在线和后台公告，任意游戏都能用；脚本进服会按 PlaceId 自动切对应版本", Image = "info", ImageSize = 26});
    f08758c.__NF_SA_AUTO = true;
    f08758c.__NF_SA_LOOP_S = true;
    task.spawn(function()
        while f08758c.__NF_SA_AUTO and f08758c.__NF_SA_LOOP_S do
            pcall(b9c3f028);
            task.wait(30)
        end;
        f08758c.__NF_SA_LOOP_S = false
    end);
    local b7f39f3f7f = e40be97a7:Tab({Title = "圣奥里特色", Icon = "star", Locked = false});
    b7f39f3f7f:Paragraph({Title = "说明", Desc = "从旧版圣奥里脚本里挑出来的特色，界面还是 NF 原来的；传送、换队、躲警察都算高风险，主号别开", Image = "triangle-exclamation", ImageSize = 26});
    local eb20b5c58c = f6adf48357.LocalPlayer;
    local b5d178 = game:GetService("ReplicatedStorage");
    local function fc069()
        local f43f2a88 = eb20b5c58c.Character;
        return f43f2a88 and f43f2a88:FindFirstChild("HumanoidRootPart")
    end;
    local function bd773c(c96569c)
        local c86c58db = fc069();
        if not c86c58db or not c96569c then
            return
        end;
        pcall(function() eb20b5c58c:RequestStreamAroundAsync(c96569c, 4)
        end);
        c86c58db.CFrame = CFrame.new(c96569c);
        c86c58db.AssemblyLinearVelocity = Vector3.zero;
        c86c58db.AssemblyAngularVelocity = Vector3.zero
    end;
    local a7232 = {["警察局"] = Vector3.new(3376.82, - 337.46, - 485.25),["医院"] = Vector3.new(3915.84, - 337.12, - 140.36),["消防局"] = Vector3.new(3582.2, - 314.66,
        609.29),["转运中心"] = Vector3.new(4163.8, - 337.5, 906.93),["配送中心"] = Vector3.new(4398.52, 3.04, 1608.58),["道路服务"] = Vector3.new(4257.18, - 337.44, 1189.34)};
    local cc14c03 = "警察局";
    b7f39f3f7f:Divider({Text = "地图导航"});
    b7f39f3f7f:Dropdown({Title = "选择地点", Values = {"警察局", "医院", "消防局", "转运中心", "配送中心", "道路服务"}, Value = "警察局", Callback = function(d0f41) cc14c03 = d0f41
    end});
    b7f39f3f7f:Button({Title = "传送到选择地点", Icon = "location-arrow", Callback = function()
        local ed291b91 = a7232[cc14c03];
        if ed291b91 then
            bd773c(ed291b91);
            e1260f("已传送到" .. cc14c03, 4)
        end
    end});
    b7f39f3f7f:Divider({Text = "自动躲警察"});
    local a5bff = false;
    local cb43abf27 = 25;
    local b2b74120 = 40;
    local f604c5227 = false;
    b7f39f3f7f:Toggle({Title = "自动躲警察", Default = false, Callback = function(b4946f) a5bff = b4946f
    end});
    b7f39f3f7f:Slider({Title = "触发距离", Value = {Min = 5, Max = 120, Default = 25}, Step = 1, Callback = function(f0f89287a) cb43abf27 = f0f89287a
    end});
    b7f39f3f7f:Slider({Title = "弹开距离", Value = {Min = 10, Max = 200, Default = 40}, Step = 1, Callback = function(dda41ac7) b2b74120 = dda41ac7
    end});
    b7f39f3f7f:Toggle({Title = "墙体检测", Default = false, Callback = function(f2e784b68) f604c5227 = f2e784b68
    end});
    local function d298b75a(c9221eb1e, ddb070)
        local e85fde = RaycastParams.new();
        e85fde.FilterType = Enum.RaycastFilterType.Exclude;
        e85fde.FilterDescendantsInstances = {eb20b5c58c.Character};
        local be6cd = workspace:Raycast(c9221eb1e, ddb070 - c9221eb1e, e85fde);
        return be6cd and be6cd.Instance
    end;
    task.spawn(function()
        while true do
            task.wait(0.2);
            if not a5bff then
                continue
            end;
            local adc5af277 = fc069();
            if not adc5af277 then
                continue
            end;
            local c047cc164, a2487f4966 = nil, nil;
            for e3987b5ce9, e7fb81 in ipairs(f6adf48357:GetPlayers()) do
                if e7fb81 ~= eb20b5c58c and e7fb81.Team and(e7fb81.Team.Name == "Police" or e7fb81.Team.Name == "Police Department") and e7fb81.Character then
                    local b5612ac = e7fb81.Character:FindFirstChildOfClass("Humanoid");
                    local d3de96 = e7fb81.Character:FindFirstChild("HumanoidRootPart");
                    if b5612ac and b5612ac.Health > 0 and d3de96 then
                        local e94ea5f =(d3de96.Position - adc5af277.Position).Magnitude;
                        if e94ea5f <= cb43abf27 and(not f604c5227 or not d298b75a(adc5af277.Position, d3de96.Position)) then
                            if not a2487f4966 or e94ea5f < a2487f4966 then
                                c047cc164 = d3de96;
                                a2487f4966 = e94ea5f
                            end
                        end
                    end
                end
            end;
            if c047cc164 then
                local ff724edb = adc5af277.Position - c047cc164.Position;
                ff724edb = Vector3.new(ff724edb.X, 0, ff724edb.Z);
                if ff724edb.Magnitude < 0.01 then
                    ff724edb = Vector3.new(1, 0, 0)
                end;
                ff724edb = ff724edb.Unit;
                local b3a668ee0 = adc5af277.Position + ff724edb * b2b74120;
                local a4b4f6b0a = RaycastParams.new();
                a4b4f6b0a.FilterType = Enum.RaycastFilterType.Exclude;
                a4b4f6b0a.FilterDescendantsInstances = {eb20b5c58c.Character};
                local c4affe5d7 = workspace:Raycast(b3a668ee0 + Vector3.new(0, 8, 0), Vector3.new(0, - 80, 0), a4b4f6b0a);
                if c4affe5d7 then
                    b3a668ee0 = Vector3.new(b3a668ee0.X, c4affe5d7.Position.Y + 3, b3a668ee0.Z)
                end;
                adc5af277.CFrame = CFrame.new(b3a668ee0) *(adc5af277.CFrame - adc5af277.CFrame.Position);
                adc5af277.AssemblyLinearVelocity = Vector3.zero;
                adc5af277.AssemblyAngularVelocity = Vector3.zero
            end
        end
    end);
    b7f39f3f7f:Divider({Text = "远程换队"});
    local b5b14 = {["警察"] = {pos = Vector3.new(3376.82, - 337.46, - 485.25), root = "Gameplay", name = "Police Department"},["医生"] = {pos = Vector3.new(3915.84,
        - 337.12, - 140.36), root = "Gameplay", name = "Hospital"},["消防"] = {pos = Vector3.new(3582.2, - 314.66, 609.29), root = "Gameplay", name = "Fire Department"}
        ,["转运"] = {pos = Vector3.new(4163.8, - 337.5, 906.93), root = "Gameplay", name = "Transit Center"},["配送"] = {pos = Vector3.new(4398.52, 3.04, 1608.58), root = "World",
        name = "Delivery Center", nested = "ScriptedPersistent"},["道路服务"] = {pos = Vector3.new(4257.18, - 337.44, 1189.34), root = "Gameplay", name = "Road Service"}
        };
    local c58145ef = "警察";
    b7f39f3f7f:Dropdown({Title = "选择队伍", Values = {"警察", "医生", "消防", "转运", "配送", "道路服务"}, Value = "警察", Callback = function(ac64997d) c58145ef = ac64997d
    end});
    local function cbe51ad0(d69b8)
        local b061a3fbce;
        if d69b8.root == "World" then
            b061a3fbce = workspace:FindFirstChild("World");
            b061a3fbce = b061a3fbce and b061a3fbce:FindFirstChild("Important")
        else
            b061a3fbce = workspace:FindFirstChild("Gameplay")
        end;
        local ac3db = b061a3fbce and b061a3fbce:FindFirstChild(d69b8.name);
        if ac3db and d69b8.nested then
            ac3db = ac3db:FindFirstChild(d69b8.nested)
        end;
        return ac3db
    end;
    b7f39f3f7f:Button({Title = "更换指定队伍", Icon = "users", Callback = function()
        local a149c9edf = b5b14[c58145ef];
        if not a149c9edf then
            return
        end;
        local a16f1abea5 = fc069();
        if not a16f1abea5 then
            return
        end;
        local bbcb5 = a16f1abea5.CFrame;
        a16f1abea5.CFrame = CFrame.new(a149c9edf.pos);
        task.wait(0.2);
        pcall(function()
            local bc0c1;
            for aa1864ec = 1, 20 do
                bc0c1 = cbe51ad0(a149c9edf);
                if bc0c1 and bc0c1:FindFirstChild("_TeamChangeWithEntrance") then
                    break
                end;
                task.wait(0.03)
            end;
            if bc0c1 and bc0c1:FindFirstChild("_TeamChangeWithEntrance") then
                b5d178.Remote.PlayerFunc:InvokeServer("selectTeam", bc0c1._TeamChangeWithEntrance._Interaction.TeamChange)
            end
        end);
        task.wait(0.9);
        local c38d21 = fc069();
        if c38d21 then
            c38d21.CFrame = bbcb5
        end;
        e1260f("已尝试换到" .. c58145ef .. "，没成功就再点一次", 5)
    end});
    b7f39f3f7f:Button({Title = "退出当前队伍", Icon = "sign-out-alt", Callback = function()
        local f90304fa = pcall(function() b5d178.Remote.PlayerFunc:InvokeServer("selectTeam", "LeaveTeam")
        end);
        e1260f(f90304fa and "已请求退出队伍" or "退出失败，检查 Remote", 4)
    end});
    b7f39f3f7f:Divider({Text = "车辆"});
    b7f39f3f7f:Button({Title = "生成林肯 LS 2002", Icon = "car", Callback = function()
        local dfd50c08 = b5d178:FindFirstChild("Stuff");
        dfd50c08 = dfd50c08 and dfd50c08:FindFirstChild("Vehicles");
        dfd50c08 = dfd50c08 and dfd50c08:FindFirstChild("Civilian");
        dfd50c08 = dfd50c08 and dfd50c08:FindFirstChild("1");
        dfd50c08 = dfd50c08 and dfd50c08:FindFirstChild("Lincoln LS 2002");
        local bde768cca = workspace:FindFirstChild("World");
        bde768cca = bde768cca and bde768cca:FindFirstChild("Interactive");
        bde768cca = bde768cca and bde768cca:FindFirstChild("Main Civilian Spawn");
        bde768cca = bde768cca and bde768cca:FindFirstChild("VehicleSpawns");
        local c79cf = bde768cca and bde768cca:GetChildren()[1];
        if not dfd50c08 or not c79cf then
            e1260f("没找到车辆模型或出生点，这个服可能改结构了", 5);
            return
        end;
        local b0d9039416 = workspace:FindFirstChild("Gameplay");
        b0d9039416 = b0d9039416 and b0d9039416:FindFirstChild("Vehicles");
        local ffcf0bcc34 = {};
        if b0d9039416 then
            for b249c488, b63b34f50c in ipairs(b0d9039416:GetChildren()) do
                ffcf0bcc34[b63b34f50c] = true
            end
        end;
        local a4beb0 = pcall(function() b5d178.Remote.PlayerFunc:InvokeServer("spawnVehicle", dfd50c08, c79cf)
        end);
        if not a4beb0 then
            e1260f("生成车辆请求失败", 4);
            return
        end;
        task.spawn(function()
            local b2854d = os.clock() + 3;
            local ffeac = nil;
            while os.clock() < b2854d do
                b0d9039416 = workspace:FindFirstChild("Gameplay");
                b0d9039416 = b0d9039416 and b0d9039416:FindFirstChild("Vehicles");
                if b0d9039416 then
                    for d800d87564, b5409c in ipairs(b0d9039416:GetChildren()) do
                        if b5409c:IsA("Model") and b5409c.Name == "Lincoln LS 2002" and not ffcf0bcc34[b5409c] then
                            ffeac = b5409c;
                            break
                        end
                    end
                end;
                if ffeac then
                    break
                end;
                task.wait(0.03)
            end;
            if not ffeac then
                e1260f("车生成了但没找到，去出生点看看", 4);
                return
            end;
            local d8a32 = fc069();
            if not d8a32 then
                return
            end;
            local d29ce38d = workspace.CurrentCamera;
            local bc536 = d29ce38d and Vector3.new(d29ce38d.CFrame.LookVector.X, 0, d29ce38d.CFrame.LookVector.Z) or Vector3.new(0, 0, - 1);
            if bc536.Magnitude < 0.001 then
                bc536 = Vector3.new(0, 0, - 1)
            end;
            local bedcc54 = RaycastParams.new();
            bedcc54.FilterType = Enum.RaycastFilterType.Exclude;
            bedcc54.FilterDescendantsInstances = {eb20b5c58c.Character, ffeac};
            local a50f5cb2 = workspace:Raycast(d8a32.Position + Vector3.new(0, 6, 0), Vector3.new(0, - 80, 0), bedcc54);
            local f2e1023e = a50f5cb2 and a50f5cb2.Position.Y + 3 or d8a32.Position.Y;
            local a87ccf = Vector3.new(d8a32.Position.X, f2e1023e, d8a32.Position.Z);
            pcall(function()
                if ffeac:IsA("Model") then
                    ffeac:PivotTo(CFrame.lookAt(a87ccf, a87ccf + bc536.Unit))
                else
                    ffeac.CFrame = CFrame.lookAt(a87ccf, a87ccf + bc536.Unit)
                end;
                for c2616e6, ab7ad6647 in ipairs(ffeac:GetDescendants()) do
                    if ab7ad6647:IsA("BasePart") then
                        ab7ad6647.AssemblyLinearVelocity = Vector3.zero;
                        ab7ad6647.AssemblyAngularVelocity = Vector3.zero
                    end
                end
            end);
            e1260f("车已经拉到你面前", 4)
        end)
    end});
    b7f39f3f7f:Divider({Text = "医生"});
    b7f39f3f7f:Button({Title = "修复 MT 急救包", Icon = "medkit", Callback = function()
        local ead2a = pcall(function() b5d178.Remote.PlayerFunc:InvokeServer("repairReplenishItem", "MT First Aid Kit")
        end);
        e1260f(ead2a and "修复成功" or "修复失败，确认自己是医生", 4)
    end});
    b9c3f028()
end;
function InstallGameKit(f3a7a, c682d7) pcall(function()
        if not f3a7a or type(f3a7a.Tab) ~= "function" then
            return
        end;
        local b3b61bf = tostring((ce408912f5 and ce408912f5.SCRIPT_NAME) or "nf_merged");
        local df1e34afd = tostring(game.PlaceId);
        local fbc10b8ef2 = b5ec5fdc50.LocalPlayer;
        local f957b = workspace.CurrentCamera;
        local a79c725 = nil;
        pcall(function() a79c725 = game:GetService("VirtualInputManager")
        end);
        local ba933 = {nf = {"全量包", "box", {{"spd", "移动速度"}, {"jmp", "跳跃高度"}, {"vis", "玩家描边"}, {"nm", "玩家名字"}, {"mon", "怪物描边"}, {"itm", "物品描边", {"coin", "cash",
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
        local d85c2 = ba933[b3b61bf];
        if d85c2 and(b3b61bf == "nf" or b3b61bf == "nf_gen") then
            local ad9f36cc2 = nil;
            for f75474d, bcb793c in pairs(f012a0) do
                for edf4726, a2ffc in ipairs(bcb793c.ids or {}) do
                    if df1e34afd == tostring(a2ffc) then
                        ad9f36cc2 = f75474d;
                        break
                    end
                end;
                if ad9f36cc2 then
                    break
                end
            end;
            if ad9f36cc2 and ba933[ad9f36cc2] then
                d85c2 = ba933[ad9f36cc2]
            end
        end;
        if not d85c2 then
            if df1e34afd == "301549746" or df1e34afd == "114234929420007" then
                d85c2 = ba933.nf_cs
            elseif df1e34afd == "104841616983113" then
                d85c2 = ba933.nf_sa
            elseif df1e34afd == "136020512003847" then
                d85c2 = ba933.nf_sd
            else
                d85c2 = ba933.nf_gen
            end
        end;
        local bedece90 = d85c2[3];
        local a75763ada = f3a7a:Tab({Title = d85c2[1], Icon = d85c2[2], Locked = false});
        local ec685d7 = {a75763ada};
        if b3b61bf == "nf_ink" then
            pcall(function() a75763ada:Paragraph({Title = "先看这条", Desc = "这个服公告写明作弊永久封，传送、飞行、无敌都属于高风险，建议只开描边和自动 QTE，别在主号试", Image = "triangle-exclamation",
                ImageSize = 26})
            end)
        end;
        if b3b61bf == "nf_wt" then
            pcall(function() a75763ada:Paragraph({Title = "通缉提示", Desc = "这个服直接瞬移会秒封，固定点已经改成自动寻路走过去，路上卡住就点一下跳跃", Image = "triangle-exclamation", ImageSize = 26}
                )
            end)
        end;
        local bfbe906 = math.ceil(# d85c2[3] / 20);
        for cf653bc = 2, bfbe906 do
            pcall(function() ec685d7[cf653bc] = f3a7a:Tab({Title = d85c2[1] .. " · " .. tostring(cf653bc), Icon =(cf653bc == bfbe906) and "cog" or "star",
                Locked = false})
            end)
        end;
        local function a70ab74(b419adbf)
            local d85b84 = math.floor((b419adbf - 1) / 20) + 1;
            return ec685d7[d85b84] or ec685d7[# ec685d7] or a75763ada
        end;
        local d346b398 = {};
        local fb230 = true;
        local e260dcb8 = 3;
        local d6c414e3a7 = 0;
        local eeae394d90 = true;
        local e854332f9 = true;
        local f796b0f02 = {};
        local bca8bddd = 0;
        local e87c7de1 = true;
        local b65b4 = 140;
        local e1c33d = {t = 0, list = {}};
        local aa16f23e72 = {t = 0, list = {}};
        local b23e99b02e = "";
        local e97da7afb = 0;
        local b98f1c3 = 0;
        local f1836f13f = 0;
        local df5293 = 0;
        local cd0f01 = 60;
        local a6fe9158bf = false;
        local cfbc1b = {};
        local f6a7a7ae9 = false;
        local eef8c = nil;
        local cf39c01c = nil;
        local a40e14 = true;
        local fc05af = 420;
        local c6f3ae2a = true;
        local function fbeb774fa(ba7d5426, a97d2)
            for a209213 = 1, ba7d5426 do
                local e071c492c = pcall(a97d2);
                if e071c492c then
                    return true
                end;
                task.wait(0.25)
            end;
            return false
        end;
        local d8b19 = true;
        local fa9a73 = 0;
        local function ab176b1(b8cb70ca) task.wait(b8cb70ca +(fb230 and math.random() * 0.22 or 0))
        end;
        local function bafbd6db()
            if e260dcb8 > 0 and(os.clock() - d6c414e3a7) < e260dcb8 then
                return false
            end;
            d6c414e3a7 = os.clock();
            return true
        end;
        local function a139b()
            return "NF/resume_" .. tostring(game.PlaceId) .. ".txt"
        end;
        local function d21a1fa86() pcall(function()
                if not e854332f9 then
                    return
                end;
                if not isfolder("NF") then
                    makefolder("NF")
                end;
                local cc5668987 = {};
                for d738b465f, e1e9a16 in pairs(d346b398) do
                    if type(d738b465f) == "number" then
                        if e1e9a16 == true or e1e9a16 == false then
                            cc5668987[# cc5668987 + 1] = "#" .. tostring(d738b465f) .. "|" ..(e1e9a16 and "1" or "0")
                        end
                    elseif d738b465f ~= "spdVal" and d738b465f ~= "followKws" then
                        if e1e9a16 == true or e1e9a16 == false then
                            cc5668987[# cc5668987 + 1] = tostring(d738b465f) .. "|" ..(e1e9a16 and "1" or "0")
                        end
                    end
                end;
                writefile(a139b(), table.concat(cc5668987, "\n"))
            end)
        end;
        local function c92f2e() pcall(function()
                if not isfile(a139b()) then
                    return
                end;
                local b57f0645fc = readfile(a139b());
                for a4a90 in string.gmatch(b57f0645fc, "[^\n]+") do
                    local e206367, bd061 = string.match(a4a90, "^([^|]+)|(.+)$");
                    if e206367 and bd061 then
                        f796b0f02[e206367] =(bd061 == "1")
                    end
                end
            end)
        end;
        pcall(c92f2e);
        local function cd50a04e79() pcall(function()
                local e71c69038 = workspace.CurrentCamera;
                if e71c69038 then
                    e71c69038.CFrame = e71c69038.CFrame * CFrame.Angles(0, math.rad(math.random(- 14, 14)), 0)
                end
            end);
            pcall(function()
                local bc2ed = charParts();
                if bc2ed then
                    bc2ed:Move(Vector3.new(math.random(- 1, 1), 0, math.random(- 1, 1)), false);
                    task.wait(0.26);
                    bc2ed:Move(Vector3.zero, false)
                end
            end)
        end;
        local function aea20d3166() pcall(function()
                local e54fc = game:GetService("Players").LocalPlayer;
                local ab1f9fb74 = e54fc.Character;
                if not ab1f9fb74 then
                    return
                end;
                for b7361b2, fa3affc in ipairs(ab1f9fb74:GetDescendants()) do
                    if fa3affc:IsA("BillboardGui") or fa3affc:IsA("TextLabel") and fa3affc.Parent and fa3affc.Parent:IsA("BillboardGui") then
                        pcall(function() fa3affc.Enabled = false
                        end)
                    end
                end
            end)
        end;
        local b128239a0 = nil;
        local dc6b20a26c = nil;
        local c802302d49 = nil;
        local d18e577000 = nil;
        local e72f4 = nil;
        local c7b7c20bc = nil;
        local f79d6b7c6f = 0;
        local c419eee2b5 = 0;
        local c5e21 = 0;
        local a5ba677bbc = nil;
        local e675ec16c = 0;
        local f7cebd2 = nil;
        local abac7e3e = nil;
        local bb959047 = false;
        local b4d8763aa = false;
        local e407d455d = nil;
        local e5023b8 = nil;
        local function d5185cd()
            local c52921070 = fbc10b8ef2.Character;
            if not c52921070 then
                return nil
            end;
            local fac97a = c52921070:FindFirstChildOfClass("Humanoid");
            local fec13d4 = c52921070:FindFirstChild("HumanoidRootPart");
            if fac97a and fec13d4 then
                return fac97a, fec13d4
            end;
            return nil
        end;
        local cb3fc = setmetatable({}, {__mode = "k"});
        local dcb962d9b = {};
        local abadc7fa03 = 0;
        local function e58e1(db5db8d077, fb8ae74)
            if not fb8ae74 or # fb8ae74 == 0 then
                return true
            end;
            local cc4989223b = dcb962d9b[db5db8d077];
            if not cc4989223b then
                cc4989223b = string.lower(tostring(db5db8d077));
                if abadc7fa03 > 900 then
                    dcb962d9b = {};
                    abadc7fa03 = 0
                end;
                dcb962d9b[db5db8d077] = cc4989223b;
                abadc7fa03 = abadc7fa03 + 1
            end;
            local f7526247 = cb3fc[fb8ae74];
            if not f7526247 then
                f7526247 = {};
                for fd58a57c6 = 1, # fb8ae74 do
                    f7526247[fd58a57c6] = string.lower(fb8ae74[fd58a57c6])
                end;
                cb3fc[fb8ae74] = f7526247
            end;
            for f4374d = 1, # f7526247 do
                if string.find(cc4989223b, f7526247[f4374d], 1, true) then
                    return true
                end
            end;
            return false
        end;
        local function cfbbbd6ed(f65c634c34)
            return "NFK_" .. tostring(f65c634c34)
        end;
        local fcda1d = {};
        local function f55b87f5(c5b67e27a7)
            if fcda1d[c5b67e27a7] then
                pcall(function() fcda1d[c5b67e27a7]:Destroy()
                end);
                fcda1d[c5b67e27a7] = nil
            end
        end;
        local function d96cd5f78() pcall(function()
                local dc30eff = fbc10b8ef2.Character;
                local ac00eb5c51 = dc30eff and dc30eff:FindFirstChild("HumanoidRootPart");
                local b88118 = dc30eff and dc30eff:FindFirstChild("Head");
                if not dc30eff or not ac00eb5c51 then
                    return
                end;
                if d346b398.cosHat and b88118 then
                    if fcda1d.hat and fcda1d.hat.Parent ~= dc30eff then
                        f55b87f5("hat")
                    end;
                    if not fcda1d.hat then
                        local d66ce54d6 = Instance.new("Part");
                        d66ce54d6.Name = "NFHat";
                        d66ce54d6.Size = Vector3.new(2.2, 0.4, 2.2);
                        d66ce54d6.Color = Color3.fromHSV(math.random(), 0.7, 1);
                        d66ce54d6.Material = Enum.Material.Neon;
                        d66ce54d6.CanCollide = false;
                        d66ce54d6.Massless = true;
                        d66ce54d6.TopSurface = Enum.SurfaceType.Smooth;
                        d66ce54d6.BottomSurface = Enum.SurfaceType.Smooth;
                        d66ce54d6.Parent = dc30eff;
                        d66ce54d6.CFrame = b88118.CFrame * CFrame.new(0, 1.1, 0);
                        local e5940d = Instance.new("WeldConstraint");
                        e5940d.Part0 = d66ce54d6;
                        e5940d.Part1 = b88118;
                        e5940d.Parent = d66ce54d6;
                        fcda1d.hat = d66ce54d6
                    end
                else
                    f55b87f5("hat")
                end;
                if d346b398.cosRing then
                    if fcda1d.ring and fcda1d.ring.Parent ~= dc30eff then
                        f55b87f5("ring")
                    end;
                    if not fcda1d.ring then
                        local da781bb9 = Instance.new("Part");
                        da781bb9.Name = "NFRing";
                        da781bb9.Shape = Enum.PartType.Cylinder;
                        da781bb9.Size = Vector3.new(0.12, 7, 7);
                        da781bb9.Color = Color3.fromRGB(120, 210, 255);
                        da781bb9.Material = Enum.Material.Neon;
                        da781bb9.Transparency = 0.35;
                        da781bb9.CanCollide = false;
                        da781bb9.Massless = true;
                        da781bb9.Parent = dc30eff;
                        da781bb9.CFrame = ac00eb5c51.CFrame * CFrame.new(0, - 3, 0) * CFrame.Angles(0, 0, math.rad(90));
                        local a089fc0 = Instance.new("WeldConstraint");
                        a089fc0.Part0 = da781bb9;
                        a089fc0.Part1 = ac00eb5c51;
                        a089fc0.Parent = da781bb9;
                        fcda1d.ring = da781bb9
                    end
                else
                    f55b87f5("ring")
                end;
                if d346b398.cosGlow then
                    if fcda1d.glow and fcda1d.glow.Parent ~= ac00eb5c51 then
                        f55b87f5("glow")
                    end;
                    if not fcda1d.glow then
                        local a4dffec24b = Instance.new("PointLight");
                        a4dffec24b.Name = "NFGlow";
                        a4dffec24b.Color = Color3.fromRGB(120, 210, 255);
                        a4dffec24b.Range = 14;
                        a4dffec24b.Brightness = 1.6;
                        a4dffec24b.Parent = ac00eb5c51;
                        fcda1d.glow = a4dffec24b
                    end
                else
                    f55b87f5("glow")
                end;
                if d346b398.cosTrail then
                    if fcda1d.trail and fcda1d.trail.Parent ~= ac00eb5c51 then
                        f55b87f5("trail");
                        f55b87f5("tr1");
                        f55b87f5("tr2")
                    end;
                    if not fcda1d.trail then
                        local a22fb11af = Instance.new("Attachment");
                        a22fb11af.Name = "NFTr0";
                        a22fb11af.Position = Vector3.new(0, 0.9, 0);
                        a22fb11af.Parent = ac00eb5c51;
                        local c78e51 = Instance.new("Attachment");
                        c78e51.Name = "NFTr1";
                        c78e51.Position = Vector3.new(0, - 0.9, 0);
                        c78e51.Parent = ac00eb5c51;
                        local aa840d2f = Instance.new("Trail");
                        aa840d2f.Name = "NFTrail";
                        aa840d2f.Attachment0 = a22fb11af;
                        aa840d2f.Attachment1 = c78e51;
                        aa840d2f.Lifetime = 0.55;
                        aa840d2f.MinLength = 0.1;
                        aa840d2f.LightEmission = 0.6;
                        aa840d2f.Color = ColorSequence.new(Color3.fromRGB(120, 210, 255), Color3.fromRGB(210, 120, 255));
                        aa840d2f.Parent = ac00eb5c51;
                        fcda1d.trail = aa840d2f;
                        fcda1d.tr1 = a22fb11af;
                        fcda1d.tr2 = c78e51
                    end
                else
                    f55b87f5("trail");
                    f55b87f5("tr1");
                    f55b87f5("tr2")
                end
            end)
        end;
        local e72c96b78 = setmetatable({}, {__mode = "k"});
        local function abba38e3(bb9d3)
            local c7f86b8 = fbc10b8ef2.Character;
            local a480961fb = c7f86b8 and c7f86b8:FindFirstChild("HumanoidRootPart");
            if not a480961fb or not bb9d3.Parent then
                return false
            end;
            local d28cd, c878cba2f = pcall(function()
                return bb9d3.Position
            end);
            if not d28cd or not c878cba2f then
                return false
            end;
            return(c878cba2f - a480961fb.Position).Magnitude > fc05af
        end;
        local function f45696c84e(ed56b6d, dee6c95, c442596948)
            if abba38e3(ed56b6d) then
                local c463b58d = ed56b6d:FindFirstChild(c442596948);
                if c463b58d then
                    c463b58d:Destroy()
                end;
                return
            end;
            if ed56b6d:FindFirstChild(c442596948) then
                return
            end;
            local d8bdebed = Instance.new("Highlight");
            d8bdebed.Name = c442596948;
            d8bdebed.FillColor = dee6c95;
            d8bdebed.FillTransparency = 0.5;
            d8bdebed.OutlineColor = dee6c95;
            d8bdebed.Parent = ed56b6d;
            e72c96b78[ed56b6d] = c442596948
        end;
        local function d9d61e()
            for f4d77ea, c39963 in pairs(e72c96b78) do
                if not f4d77ea.Parent then
                    e72c96b78[f4d77ea] = nil
                elseif abba38e3(f4d77ea) then
                    local d83b0c = f4d77ea:FindFirstChild(c39963);
                    if d83b0c then
                        d83b0c:Destroy()
                    end;
                    e72c96b78[f4d77ea] = nil
                end
            end
        end;
        local function ae4592(ed0a367, eb1c0d)
            local aa9dcc0 = ed0a367:FindFirstChild(eb1c0d);
            if aa9dcc0 then
                aa9dcc0:Destroy()
            end
        end;
        local function d58c8(aadc36)
            return aadc36.Character
        end;
        local b2b3822a8 = {};
        local function e26c628c(df757072, ecc2f979)
            local d0730a6d3f = b2b3822a8[df757072];
            if d0730a6d3f then
                pcall(function() d0730a6d3f:Disconnect()
                end);
                b2b3822a8[df757072] = nil
            end;
            local function c22c16()
                for dee67, b4ca5123c in ipairs(b5ec5fdc50:GetPlayers()) do
                    pcall(function()
                        local df3c35b30 = b4ca5123c.Character;
                        local f5d7804fc5 = df3c35b30 and(df3c35b30:FindFirstChild("Head") or df3c35b30:FindFirstChild("HumanoidRootPart"));
                        if f5d7804fc5 then
                            local c567f = f5d7804fc5:FindFirstChild(df757072);
                            if c567f then
                                c567f:Destroy()
                            end
                        end
                    end)
                end
            end;
            if not ecc2f979 then
                c22c16();
                return
            end;
            local e661e90a = 0;
            local function c36c2fdec()
                for d00e3e38, bdec2c7c75 in ipairs(b5ec5fdc50:GetPlayers()) do
                    if bdec2c7c75 ~= fbc10b8ef2 then
                        pcall(function()
                            local dc0f1a51 = bdec2c7c75.Character;
                            if not dc0f1a51 then
                                return
                            end;
                            local a0ea3 = dc0f1a51:FindFirstChild("Head") or dc0f1a51:FindFirstChild("HumanoidRootPart");
                            if not a0ea3 then
                                return
                            end;
                            local f049a = a0ea3:FindFirstChild(df757072);
                            if not f049a then
                                f049a = Instance.new("BillboardGui");
                                f049a.Name = df757072;
                                f049a.Size = UDim2.new(0, 170, 0, 34);
                                f049a.StudsOffset = Vector3.new(0, 2.2, 0);
                                f049a.AlwaysOnTop = true;
                                f049a.Parent = a0ea3;
                                local b9b3ccabb8 = Instance.new("TextLabel");
                                b9b3ccabb8.Size = UDim2.new(1, 0, 1, 0);
                                b9b3ccabb8.BackgroundTransparency = 1;
                                b9b3ccabb8.TextColor3 = Color3.fromRGB(140, 230, 255);
                                b9b3ccabb8.TextStrokeTransparency = 0.55;
                                b9b3ccabb8.TextScaled = true;
                                b9b3ccabb8.Font = Enum.Font.GothamBold;
                                b9b3ccabb8.Parent = f049a
                            end;
                            local d2289b775 = f049a:FindFirstChildOfClass("TextLabel");
                            if not d2289b775 then
                                return
                            end;
                            local e53ad33 = dc0f1a51:FindFirstChildOfClass("Humanoid");
                            local f6c90 = bdec2c7c75.Team and bdec2c7c75.Team.Name or "无队伍";
                            local cb603e = e53ad33 and math.floor(e53ad33.Health) or 0;
                            local c2b7fd6c = fbc10b8ef2.Character and fbc10b8ef2.Character:FindFirstChild("HumanoidRootPart");
                            local de0fab7 = c2b7fd6c and math.floor((c2b7fd6c.Position - a0ea3.Position).Magnitude) or 0;
                            d2289b775.Text = f6c90 .. " | " .. cb603e .. "% | " .. de0fab7 .. "m"
                        end)
                    end
                end
            end;
            c36c2fdec();
            b2b3822a8[df757072] = b96b2ecd.Heartbeat:Connect(function()
                if os.clock() - e661e90a < 0.5 then
                    return
                end;
                e661e90a = os.clock();
                c36c2fdec()
            end)
        end;
        local function c02c6()
            if os.clock() - e1c33d.t > 3 or # e1c33d.list == 0 then
                e1c33d.t = os.clock();
                local f608f = {};
                local de486f2303 = 0;
                for dd5a8f8455, e47ff in ipairs(workspace:GetDescendants()) do
                    de486f2303 = de486f2303 + 1;
                    if de486f2303 > 2200 then
                        break
                    end;
                    f608f[# f608f + 1] = e47ff
                end;
                e1c33d.list = f608f
            end;
            return e1c33d.list
        end;
        local function e39358()
            if e87c7de1 then
                local f76165f27 = # bedece90;
                if f76165f27 == 0 then
                    return
                end;
                local ee7a1e86 = 0;
                while ee7a1e86 < 2 do
                    b98f1c3 =(b98f1c3 % f76165f27) + 1;
                    ee7a1e86 = ee7a1e86 + 1;
                    local d5fbaa6e = bedece90[b98f1c3];
                    local aed2af1 = b98f1c3;
                    local db61359188 = d5fbaa6e[1];
                    if db61359188 ~= "vis" and db61359188 ~= "nm" and db61359188 ~= "mon" and db61359188 ~= "itm" and db61359188 ~= "itm2" and db61359188 ~= "itm3" and db61359188 ~= "itm4" and db61359188 ~= "itm5" then
                        local fc68b5e = false;
                        for d0386 = 1, f76165f27 do
                            if d0386 ~= aed2af1 then
                                local a382cb4ec9 = bedece90[d0386][1];
                                if a382cb4ec9 == "vis" or a382cb4ec9 == "nm" or a382cb4ec9 == "mon" or a382cb4ec9 == "itm" or a382cb4ec9 == "itm2" or a382cb4ec9 == "itm3" or a382cb4ec9 == "itm4" or a382cb4ec9 == "itm5" then
                                    fc68b5e = true;
                                    break
                                end
                            end
                        end;
                        if not fc68b5e then
                            return
                        end
                    else
                        local a61dad20da = d5fbaa6e[3];
                        local c168e83b = cfbbbd6ed(aed2af1);
                        local b39a729 = d346b398[aed2af1];
                        local e95921378 = 0;
                        if db61359188 == "vis" or db61359188 == "nm" then
                            for bc32e1dde, a7a26 in ipairs(b5ec5fdc50:GetPlayers()) do
                                if a7a26 ~= fbc10b8ef2 and e95921378 < b65b4 then
                                    e95921378 = e95921378 + 1;
                                    pcall(function()
                                        local aa0ce5 = d58c8(a7a26);
                                        if not aa0ce5 then
                                            return
                                        end;
                                        if db61359188 == "vis" then
                                            if b39a729 then
                                                f45696c84e(aa0ce5, Color3.fromRGB(255, 70, 90), c168e83b)
                                            else
                                                ae4592(aa0ce5, c168e83b)
                                            end
                                        else
                                            local b1f8c843b = aa0ce5:FindFirstChild("Head") or aa0ce5:FindFirstChild("HumanoidRootPart");
                                            if b1f8c843b then
                                                local e4c96 = b1f8c843b:FindFirstChild(c168e83b);
                                                if b39a729 and not e4c96 then
                                                    local a658b0 = Instance.new("BillboardGui");
                                                    a658b0.Name = c168e83b;
                                                    a658b0.Size = UDim2.new(0, 120, 0, 28);
                                                    a658b0.StudsOffset = Vector3.new(0, 2, 0);
                                                    a658b0.AlwaysOnTop = true;
                                                    a658b0.Parent = b1f8c843b;
                                                    local b55149f5ed = Instance.new("TextLabel");
                                                    b55149f5ed.Size = UDim2.new(1, 0, 1, 0);
                                                    b55149f5ed.BackgroundTransparency = 1;
                                                    b55149f5ed.Text = a7a26.Name;
                                                    b55149f5ed.TextColor3 = Color3.fromRGB(120, 230, 255);
                                                    b55149f5ed.TextStrokeTransparency = 0.6;
                                                    b55149f5ed.TextScaled = true;
                                                    b55149f5ed.Font = Enum.Font.GothamBold;
                                                    b55149f5ed.Parent = a658b0
                                                elseif not b39a729 and e4c96 then
                                                    e4c96:Destroy()
                                                end
                                            end
                                        end
                                    end)
                                end
                            end
                        else
                            pcall(function()
                                for f77f5a5a, e8384 in ipairs(c02c6()) do
                                    if e95921378 >= b65b4 then
                                        break
                                    end;
                                    if db61359188 == "mon" then
                                        if e8384:IsA("Model") and e8384:FindFirstChildOfClass("Humanoid") then
                                            if b5ec5fdc50:GetPlayerFromCharacter(e8384) == nil then
                                                e95921378 = e95921378 + 1;
                                                if b39a729 then
                                                    f45696c84e(e8384, Color3.fromRGB(120, 220, 255), c168e83b)
                                                else
                                                    ae4592(e8384, c168e83b)
                                                end
                                            end
                                        end
                                    elseif e8384:IsA("BasePart") and e58e1(e8384.Name, a61dad20da) then
                                        e95921378 = e95921378 + 1;
                                        if b39a729 then
                                            f45696c84e(e8384, Color3.fromRGB(255, 215, 90), c168e83b)
                                        else
                                            ae4592(e8384, c168e83b)
                                        end
                                    end
                                end
                            end)
                        end
                    end
                end;
                return
            end;
            for ca2dcd, ea8fcc in ipairs(bedece90) do
                local a7311 = ea8fcc[1];
                local bbb41328f6 = ea8fcc[3];
                local f3db8f76 = cfbbbd6ed(ca2dcd);
                local eecbc580 = d346b398[ca2dcd];
                if a7311 == "vis" or a7311 == "nm" then
                    for d5616, ea602a03ef in ipairs(b5ec5fdc50:GetPlayers()) do
                        if ea602a03ef ~= fbc10b8ef2 then
                            pcall(function()
                                local d80200 = d58c8(ea602a03ef);
                                if not d80200 then
                                    return
                                end;
                                if a7311 == "vis" then
                                    if eecbc580 then
                                        f45696c84e(d80200, Color3.fromRGB(255, 70, 90), f3db8f76)
                                    else
                                        ae4592(d80200, f3db8f76)
                                    end
                                else
                                    local f55ae2 = d80200:FindFirstChild("Head") or d80200:FindFirstChild("HumanoidRootPart");
                                    if f55ae2 then
                                        local b2ae13 = f55ae2:FindFirstChild(f3db8f76);
                                        if eecbc580 and not b2ae13 then
                                            local f91089 = Instance.new("BillboardGui");
                                            f91089.Name = f3db8f76;
                                            f91089.Size = UDim2.new(0, 120, 0, 28);
                                            f91089.StudsOffset = Vector3.new(0, 2, 0);
                                            f91089.AlwaysOnTop = true;
                                            f91089.Parent = f55ae2;
                                            local d64a022f = Instance.new("TextLabel");
                                            d64a022f.Size = UDim2.new(1, 0, 1, 0);
                                            d64a022f.BackgroundTransparency = 1;
                                            d64a022f.Text = ea602a03ef.Name;
                                            d64a022f.TextColor3 = Color3.fromRGB(120, 230, 255);
                                            d64a022f.TextStrokeTransparency = 0.6;
                                            d64a022f.TextScaled = true;
                                            d64a022f.Font = Enum.Font.GothamBold;
                                            d64a022f.Parent = f91089
                                        elseif not eecbc580 and b2ae13 then
                                            b2ae13:Destroy()
                                        end
                                    end
                                end
                            end)
                        end
                    end
                elseif a7311 == "mon" or a7311 == "itm" or a7311 == "itm2" or a7311 == "itm3" or a7311 == "itm4" or a7311 == "itm5" then
                    pcall(function()
                        local a139b95b7 = 0;
                        for fd04661, e85093bb in ipairs(c02c6()) do
                            a139b95b7 = a139b95b7 + 1;
                            if a139b95b7 > 2600 then
                                break
                            end;
                            if a7311 == "mon" then
                                if e85093bb:IsA("Model") and e85093bb:FindFirstChildOfClass("Humanoid") then
                                    if b5ec5fdc50:GetPlayerFromCharacter(e85093bb) == nil then
                                        if eecbc580 then
                                            f45696c84e(e85093bb, Color3.fromRGB(120, 220, 255), f3db8f76)
                                        else
                                            ae4592(e85093bb, f3db8f76)
                                        end
                                    end
                                end
                            elseif a7311 == "itm" or a7311 == "itm2" or a7311 == "itm3" or a7311 == "itm4" or a7311 == "itm5" then
                                if e85093bb:IsA("BasePart") and e58e1(e85093bb.Name, bbb41328f6) then
                                    if eecbc580 then
                                        f45696c84e(e85093bb, Color3.fromRGB(255, 215, 90), f3db8f76)
                                    else
                                        ae4592(e85093bb, f3db8f76)
                                    end
                                end
                            end
                        end
                    end)
                end
            end
        end;
        local function a8dd0()
            for bcddb5, e31b8095a in pairs(e72c96b78) do
                pcall(function()
                    local d4ef15a38 = bcddb5:FindFirstChild(e31b8095a);
                    if d4ef15a38 then
                        d4ef15a38:Destroy()
                    end
                end);
                e72c96b78[bcddb5] = nil
            end
        end;
        local function bb5be9f() pcall(function()
                for bac235cd5, f7038a0a0c in ipairs(workspace:GetDescendants()) do
                    for eff1b19b08 = 1, # bedece90 do
                        ae4592(f7038a0a0c, cfbbbd6ed(eff1b19b08))
                    end
                end
            end);
            for d83256a, e1af2 in ipairs(b5ec5fdc50:GetPlayers()) do
                pcall(function()
                    local b925482bf = e1af2.Character;
                    if b925482bf then
                        for ddcd65d = 1, # bedece90 do
                            ae4592(b925482bf, cfbbbd6ed(ddcd65d))
                        end;
                        local a628fc9ef6 = b925482bf:FindFirstChild("Head") or b925482bf:FindFirstChild("HumanoidRootPart");
                        if a628fc9ef6 then
                            for e352648416 = 1, # bedece90 do
                                local a007925d = a628fc9ef6:FindFirstChild(cfbbbd6ed(e352648416));
                                if a007925d and a007925d:IsA("BillboardGui") then
                                    a007925d:Destroy()
                                end
                            end
                        end
                    end
                end)
            end
        end;
        local function d74da10(ede093d89)
            local e627e, b9505b96 = d5185cd();
            if not b9505b96 then
                return nil
            end;
            local f028d1d335, d7563ce9 = nil, 9999;
            local c7804e = 0;
            for b5344, c3b15 in ipairs(workspace:GetDescendants()) do
                c7804e = c7804e + 1;
                if c7804e > 2600 then
                    break
                end;
                if c3b15:IsA("BasePart") and e58e1(c3b15.Name, ede093d89) then
                    local e135fb7 =(c3b15.Position - b9505b96.Position).Magnitude;
                    if e135fb7 < d7563ce9 then
                        f028d1d335, d7563ce9 = c3b15, e135fb7
                    end
                end
            end;
            return f028d1d335
        end;
        local function d68001(f34e81)
            if not f34e81 then
                return
            end;
            local a38697 = false;
            pcall(function()
                if type(firesignal) == "function" and f34e81.MouseButton1Click then
                    firesignal(f34e81.MouseButton1Click);
                    a38697 = true
                end
            end);
            if a38697 then
                return
            end;
            if not a79c725 then
                return
            end;
            local a5b08 = f34e81.AbsolutePosition + f34e81.AbsoluteSize * 0.5;
            pcall(function() a79c725:SendMouseButtonEvent(math.floor(a5b08.X), math.floor(a5b08.Y), 0, true, game, 1);
                task.wait(0.03);
                a79c725:SendMouseButtonEvent(math.floor(a5b08.X), math.floor(a5b08.Y), 0, false, game, 1)
            end)
        end;
        local function e7f2d(fec9138)
            local c2fb1 = fec9138.Parent;
            while c2fb1 do
                if c2fb1:IsA("GuiObject") and not c2fb1.Visible then
                    return false
                end;
                c2fb1 = c2fb1.Parent
            end;
            return true
        end;
        local function f0c2f9b()
            if not cfbc1b.btn then
                return
            end;
            local fef0d018 = {};
            for c7696, e0af303 in ipairs(bedece90) do
                if string.sub(e0af303[1], 1, 3) == "btn" and d346b398[c7696] then
                    fef0d018[# fef0d018 + 1] = e0af303[3]
                end
            end;
            if # fef0d018 == 0 then
                return
            end;
            local f092d = fbc10b8ef2:FindFirstChildOfClass("PlayerGui");
            if not f092d then
                return
            end;
            if os.clock() - aa16f23e72.t > 1.2 or # aa16f23e72.list == 0 then
                aa16f23e72.t = os.clock();
                local bc914576 = {};
                local f31ebde55f = 0;
                for d9d27, b47c86d83 in ipairs(f092d:GetDescendants()) do
                    f31ebde55f = f31ebde55f + 1;
                    if f31ebde55f > 1600 then
                        break
                    end;
                    bc914576[# bc914576 + 1] = b47c86d83
                end;
                aa16f23e72.list = bc914576
            end;
            for ed1575, e1284aecf9 in ipairs(aa16f23e72.list) do
                if(e1284aecf9:IsA("TextButton") or e1284aecf9:IsA("ImageButton")) and e7f2d(e1284aecf9) then
                    local ac86f = e1284aecf9.Text or e1284aecf9.Name or "";
                    for beca4518 = 1, # fef0d018 do
                        if e58e1(ac86f, fef0d018[beca4518]) then
                            d68001(e1284aecf9);
                            break
                        end
                    end
                end
            end
        end;
        local c9fb4 = {};
        local function c4512(fa6350)
            local a60524a = fa6350.Parent;
            if a60524a and a60524a:IsA("BasePart") then
                return a60524a
            end;
            if a60524a and a60524a:IsA("Attachment") and a60524a.Parent and a60524a.Parent:IsA("BasePart") then
                return a60524a.Parent
            end;
            if a60524a and a60524a:IsA("Model") then
                return a60524a.PrimaryPart or a60524a:FindFirstChildWhichIsA("BasePart")
            end;
            return nil
        end;
        local function d71f8f7(b2c71)
            local c322cfcdbd = c4512(b2c71);
            if c322cfcdbd then
                return c322cfcdbd.Position
            end;
            local ec5c242858 = b2c71.Parent;
            if ec5c242858 and ec5c242858:IsA("Attachment") then
                return ec5c242858.WorldPosition
            end;
            return nil
        end;
        local function ac3037(d90e384)
            local d5834ae56 = c4512(d90e384);
            local a4274 = d5834ae56 and d5834ae56.Name or "";
            local e91c3db9a = d90e384.Parent;
            if e91c3db9a and e91c3db9a:IsA("Model") then
                a4274 = a4274 .. " " .. e91c3db9a.Name
            end;
            if e91c3db9a and e91c3db9a:IsA("Attachment") and e91c3db9a.Parent then
                a4274 = a4274 .. " " .. e91c3db9a.Parent.Name
            end;
            if a4274 == "" then
                a4274 = d90e384.Name
            end;
            return a4274
        end;
        local function e32a302cd()
            if not cfbc1b.prm then
                return
            end;
            local ffba0b13 = false;
            for e876e3a, ea1932358 in ipairs(bedece90) do
                if string.sub(ea1932358[1], 1, 3) == "prm" and d346b398[e876e3a] then
                    ffba0b13 = true;
                    break
                end
            end;
            if not ffba0b13 then
                return
            end;
            pcall(function()
                local b01f74, feafd367ee = d5185cd();
                if not feafd367ee then
                    return
                end;
                local dbc3d8046, a082ee = nil, 80;
                for aaa0cab0, c1ca6 in ipairs(c02c6()) do
                    if c1ca6:IsA("ProximityPrompt") and c1ca6.Enabled then
                        local e49083b54 = d71f8f7(c1ca6);
                        if e49083b54 and not(c9fb4[c1ca6] and os.clock() - c9fb4[c1ca6] < 0.6) then
                            local c7dedb69 =(e49083b54 - feafd367ee.Position).Magnitude;
                            if c7dedb69 < a082ee then
                                local f54ce = ac3037(c1ca6);
                                for c563419afc, d64177cbc8 in ipairs(bedece90) do
                                    if string.sub(d64177cbc8[1], 1, 3) == "prm" and d346b398[c563419afc] and e58e1(f54ce, d64177cbc8[3]) then
                                        dbc3d8046, a082ee = c1ca6, c7dedb69;
                                        break
                                    end
                                end
                            end
                        end
                    end
                end;
                if dbc3d8046 then
                    c9fb4[dbc3d8046] = os.clock();
                    local f70eb1641 = tonumber(dbc3d8046.HoldDuration) or 0;
                    dbc3d8046:InputHoldBegin();
                    task.delay(math.max(0.12, f70eb1641 + 0.08), function() pcall(function() dbc3d8046:InputHoldEnd()
                        end)
                    end)
                end
            end)
        end;
        local function bd2eda3808()
            if not cfbc1b.clk then
                return
            end;
            local a847e7917 = false;
            for b49a82c, cb544e92a in ipairs(bedece90) do
                if cb544e92a[1] == "clk" and d346b398[b49a82c] then
                    a847e7917 = true;
                    break
                end
            end;
            if not a847e7917 then
                return
            end;
            pcall(function()
                local adb8f, bc5dfe175c = d5185cd();
                if not bc5dfe175c then
                    return
                end;
                for e4ea6032fe, feacb6 in ipairs(c02c6()) do
                    if feacb6:IsA("ClickDetector") then
                        local cf6687e0 = feacb6.Parent;
                        if cf6687e0 and cf6687e0:IsA("BasePart") then
                            for b5c05cfd, c10a770c in ipairs(bedece90) do
                                if c10a770c[1] == "clk" and d346b398[b5c05cfd] then
                                    if e58e1(cf6687e0.Name, c10a770c[3]) then
                                        pcall(function()
                                            if type(fireclickdetector) == "function" then
                                                fireclickdetector(feacb6)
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
        local function da474c2fb() pcall(function()
                local cc4ccb = fbc10b8ef2:FindFirstChildOfClass("PlayerGui");
                if not cc4ccb then
                    return
                end;
                for d4f000f4e, b9018 in ipairs(cc4ccb:GetDescendants()) do
                    if b9018.Name == "Arrow" then
                        local d00fd0 = b9018.Parent;
                        local c87bb7a1f1 = d00fd0 and d00fd0:FindFirstChild("Medium");
                        if c87bb7a1f1 then
                            local c2a20c = d00fd0:FindFirstChild("TextButton") or d00fd0:FindFirstChildWhichIsA("TextButton");
                            local d97d06f76 = math.abs((c87bb7a1f1.Rotation - b9018.Rotation + 180) % 360 - 180);
                            if c2a20c and d97d06f76 <= 26 then
                                d68001(c2a20c)
                            end
                        end
                    end
                end
            end)
        end;
        local function c7bf77ef23(e5e41) fbeb774fa(3, function() fbc10b8ef2:RequestStreamAroundAsync(e5e41, 5)
            end)
        end;
        local function aa3ec909(b4ae2) task.spawn(function()
                local edc87, ecc9e, ef58e71b50 = d5185cd();
                if not ecc9e or not ef58e71b50 then
                    return
                end;
                local ba109b, c185faafe = pcall(function()
                    local e70f2b6 = game:GetService("PathfindingService");
                    local ec90243c4 = e70f2b6:CreatePath({AgentRadius = 2, AgentHeight = 5, AgentCanJump = true, AgentJumpHeight = 7, AgentMaxSlope = 45});
                    ec90243c4:ComputeAsync(ef58e71b50.Position, b4ae2);
                    return ec90243c4
                end);
                if ba109b and c185faafe and c185faafe.Status == Enum.PathStatus.Success then
                    for a6127, d432e9 in ipairs(c185faafe:GetWaypoints()) do
                        if not ef58e71b50.Parent or not ecc9e.Parent then
                            break
                        end;
                        ecc9e:MoveTo(d432e9.Position);
                        if d432e9.Action == Enum.PathWaypointAction.Jump then
                            ecc9e.Jump = true
                        end;
                        local b10800ed = os.clock();
                        while os.clock() - b10800ed < 1.2 do
                            if not ef58e71b50.Parent or(ef58e71b50.Position - d432e9.Position).Magnitude < 4 then
                                break
                            end;
                            task.wait(0.1)
                        end
                    end;
                    if ef58e71b50.Parent then
                        ecc9e:MoveTo(b4ae2)
                    end
                else
                    ecc9e:MoveTo(b4ae2)
                end
            end)
        end;
        local function ca1375(b834514252) a40e14 = b834514252;
            if eef8c then
                eef8c.Enabled = b834514252
            end
        end;
        local function c111b0() pcall(function() eef8c = Instance.new("ScreenGui");
                eef8c.Name = "NFKitHud";
                eef8c.ResetOnSpawn = false;
                eef8c.IgnoreGuiInset = true;
                eef8c.Parent =(type(gethui) == "function" and gethui()) or game:GetService("CoreGui");
                cf39c01c = Instance.new("TextLabel");
                cf39c01c.Size = UDim2.new(0, 240, 0, 22);
                cf39c01c.Position = UDim2.new(0, 10, 1, - 32);
                cf39c01c.BackgroundColor3 = Color3.fromRGB(10, 16, 26);
                cf39c01c.BackgroundTransparency = 0.35;
                cf39c01c.BorderSizePixel = 0;
                cf39c01c.Font = Enum.Font.Code;
                cf39c01c.TextSize = 13;
                cf39c01c.TextColor3 = Color3.fromRGB(120, 210, 255);
                cf39c01c.TextXAlignment = Enum.TextXAlignment.Left;
                cf39c01c.Text = "NF | FPS -- | 内存 -- | 报错 0";
                cf39c01c.Parent = eef8c;
                eef8c.Enabled = a40e14
            end)
        end;
        local function b7a65c() cfbc1b.prm =(type(fireproximityprompt) == "function") or(type(getconnections) == "function");
            cfbc1b.clk =(type(getconnections) == "function");
            cfbc1b.btn =(type(firesignal) == "function") or(type(getconnections) == "function");
            if not f6a7a7ae9 then
                f6a7a7ae9 = true;
                local ff50a5cd = {};
                if not cfbc1b.clk then
                    table.insert(ff50a5cd, "自动点按钮")
                end;
                if not cfbc1b.prm then
                    table.insert(ff50a5cd, "自动对话抓取")
                end;
                if not cfbc1b.btn then
                    table.insert(ff50a5cd, "自动按界面键")
                end;
                if # ff50a5cd > 0 then
                    e1260f("当前执行器缺能力，已自动跳过：" .. table.concat(ff50a5cd, "、"), 8)
                end
            end
        end;
        local function ae4535() e87c7de1 = true;
            b65b4 = 70;
            fc05af = 220;
            pcall(a8dd0)
        end;
        local function caea16b95() b65b4 = 140;
            fc05af = 420
        end;
        local function a160dd1()
            local b4b48, d2cb3a1f = pcall(function()
                return game:HttpGet("https://games.roblox.com/v1/games/" .. tostring(game.PlaceId) .. "/servers/Public?sortOrder=Asc&limit=100")
            end);
            local ad21ff98c = {};
            if b4b48 and type(d2cb3a1f) == "string" then
                local b80029328e, d46b6 = pcall(function()
                    return game:GetService("HttpService"):JSONDecode(d2cb3a1f)
                end);
                if b80029328e and type(d46b6) == "table" and type(d46b6.data) == "table" then
                    for b8477c1, f903aae in ipairs(d46b6.data) do
                        if type(f903aae) == "table" and f903aae.id and f903aae.playing and f903aae.maxPlayers and f903aae.playing < f903aae.maxPlayers - 2 then
                            table.insert(ad21ff98c, f903aae)
                        end
                    end
                end
            end;
            if # ad21ff98c > 0 then
                table.sort(ad21ff98c, function(c289c1, ad2615)
                    return(c289c1.playing or 0) <(ad2615.playing or 0)
                end);
                pcall(function() game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, ad21ff98c[1].id, fbc10b8ef2)
                end);
                return
            end;
            pcall(function() game:GetService("TeleportService"):Teleport(game.PlaceId, fbc10b8ef2)
            end)
        end;
        local function cf779ea4e(ac681f3)
            local dfee96 = game:GetService("ReplicatedStorage");
            local a44f5e900 = string.split(tostring(ac681f3), ".");
            for a9404c8437, ddc20702e in ipairs(a44f5e900) do
                if not dfee96 then
                    return nil
                end;
                dfee96 = dfee96:FindFirstChild(ddc20702e)
            end;
            return dfee96
        end;
        local function bea2c9cfc6()
            local cf47d431e, c5839e = d5185cd();
            if not c5839e then
                return
            end;
            local a5757d, a767d1 = nil, 400;
            local ad6acc = 0;
            for d41adff, d8785bd in ipairs(workspace:GetDescendants()) do
                ad6acc = ad6acc + 1;
                if ad6acc > 2600 then
                    break
                end;
                if d8785bd:IsA("Model") and(d8785bd:FindFirstChildOfClass("VehicleSeat") or e58e1(d8785bd.Name, {"car", "vehicle", "truck", "bike", "boat"}))
                    then
                    local fbe63f6cd = d8785bd.PrimaryPart or d8785bd:FindFirstChildWhichIsA("BasePart");
                    if fbe63f6cd then
                        local e68852942 =(fbe63f6cd.Position - c5839e.Position).Magnitude;
                        if e68852942 < a767d1 then
                            a5757d, a767d1 = d8785bd, e68852942
                        end
                    end
                end
            end;
            if a5757d then
                local e9541fe3 = c5839e.CFrame * CFrame.new(0, 1, - 14);
                pcall(function() a5757d:PivotTo(e9541fe3)
                end)
            end
        end;
        local function f2e5dbd110(f8ecc8dd)
            local e78812cf48 = {fbc10b8ef2.Character, fbc10b8ef2:FindFirstChildOfClass("Backpack")};
            for e45bb43, ce041380 in ipairs(e78812cf48) do
                if ce041380 then
                    for fda64a, cb1e13d in ipairs(ce041380:GetChildren()) do
                        if cb1e13d:IsA("Tool") then
                            for e67a34b9c, fe41d6febb in ipairs(cb1e13d:GetDescendants()) do
                                pcall(function()
                                    if fe41d6febb:IsA("NumberValue") then
                                        local bedab8928c = string.lower(fe41d6febb.Name);
                                        if f8ecc8dd == "dmg" then
                                            if string.find(bedab8928c, "damage", 1, true) or string.find(bedab8928c, "dmg", 1, true) then
                                                fe41d6febb.Value = 9999
                                            end
                                        elseif string.find(bedab8928c, "firerate", 1, true) or string.find(bedab8928c, "cooldown", 1, true) or string.find(bedab8928c,
                                            "rate", 1, true) or string.find(bedab8928c, "reload", 1, true) then
                                            fe41d6febb.Value = 0.01
                                        end
                                    end
                                end)
                            end
                        end
                    end
                end
            end
        end;
        local function fe0f7f()
            local d9411e7 = fbc10b8ef2.Character;
            local b44ebb1 = d9411e7 and d9411e7:FindFirstChildOfClass("Tool");
            if b44ebb1 then
                pcall(function() b44ebb1:Activate()
                end)
            end
        end;
        local function e4ff5844(b1541)
            local b5a25a9b1b, df65dd218 = d5185cd();
            if not df65dd218 then
                return nil
            end;
            local c1d54520a, b1b3e917 = nil, b1541;
            for c302fd0cc1, b5d656 in ipairs(b5ec5fdc50:GetPlayers()) do
                if b5d656 ~= fbc10b8ef2 then
                    local baa8b0f8ad = b5d656.Character;
                    local fd6abfcba = baa8b0f8ad and baa8b0f8ad:FindFirstChildOfClass("Humanoid");
                    local fe428e8b2 = baa8b0f8ad and baa8b0f8ad:FindFirstChild("HumanoidRootPart");
                    if fd6abfcba and fe428e8b2 and fd6abfcba.Health > 0 then
                        local be7bb8 =(fe428e8b2.Position - df65dd218.Position).Magnitude;
                        if be7bb8 < b1b3e917 then
                            c1d54520a, b1b3e917 = fe428e8b2, be7bb8
                        end
                    end
                end
            end;
            return c1d54520a
        end;
        local function b5b10671()
            local bc8cdad1, eb3afe60a = d5185cd();
            if not eb3afe60a then
                return
            end;
            local d977ee297 = e4ff5844(32);
            if not d977ee297 then
                return
            end;
            pcall(function() eb3afe60a.CFrame = CFrame.new(eb3afe60a.Position, Vector3.new(d977ee297.Position.X, eb3afe60a.Position.Y, d977ee297.Position.Z))
            end);
            pcall(fe0f7f);
            if a79c725 then
                pcall(function() a79c725:SendMouseButtonEvent(0, 0, 0, true, game, 1);
                    a79c725:SendMouseButtonEvent(0, 0, 0, false, game, 1)
                end)
            end
        end;
        local function f2867b()
            local a0e6c, dada0e728 = d5185cd();
            if not dada0e728 then
                return
            end;
            local d986c7f39 = e4ff5844(26);
            if not d986c7f39 then
                return
            end;
            pcall(function()
                if b128239a0 then
                    dada0e728.CFrame = b128239a0
                else
                    dada0e728.CFrame = dada0e728.CFrame + Vector3.new(math.random(- 80, 80), 6, math.random(- 80, 80))
                end;
                dada0e728.AssemblyLinearVelocity = Vector3.zero
            end)
        end;
        local function fc3a2e7() pcall(function()
                local b3ddbd = fbc10b8ef2:FindFirstChildOfClass("PlayerGui");
                if not b3ddbd then
                    return
                end;
                if os.clock() - aa16f23e72.t > 1.2 or # aa16f23e72.list == 0 then
                    aa16f23e72.t = os.clock();
                    local af4f9dc = {};
                    local af171f4809 = 0;
                    for c29a408, d8e578c618 in ipairs(b3ddbd:GetDescendants()) do
                        af171f4809 = af171f4809 + 1;
                        if af171f4809 > 1600 then
                            break
                        end;
                        af4f9dc[# af4f9dc + 1] = d8e578c618
                    end;
                    aa16f23e72.list = af4f9dc
                end;
                for bf8d5, c077771c79 in ipairs(aa16f23e72.list) do
                    if(c077771c79:IsA("TextLabel") or c077771c79:IsA("TextButton")) and e7f2d(c077771c79) then
                        local bb95f, b5bcd0 = pcall(function()
                            return c077771c79.Text
                        end);
                        if bb95f and type(b5bcd0) == "string" and string.find(b5bcd0, "+20", 1, true) then
                            d68001(c077771c79);
                            return
                        end
                    end
                end
            end)
        end;
        local function d5beee2c5() pcall(function()
                local a46156 = fbc10b8ef2:FindFirstChildOfClass("Backpack");
                local cbe6c5d2, ada43 = nil, - 1;
                if a46156 then
                    for a66d014123, a313e in ipairs(a46156:GetChildren()) do
                        if a313e:IsA("Tool") then
                            local a57e865 = tonumber(string.match(a313e.Name, "%d+")) or 0;
                            if a57e865 > ada43 then
                                cbe6c5d2, ada43 = a313e, a57e865
                            end
                        end
                    end
                end;
                local b3ddfc9cdd = d5185cd();
                if cbe6c5d2 and b3ddfc9cdd then
                    b3ddfc9cdd:EquipTool(cbe6c5d2)
                end
            end)
        end;
        local function aa4b6fa7()
            if not bafbd6db() then
                return
            end;
            pcall(function()
                local d34068f7, fe8c40d8 = d5185cd();
                if not fe8c40d8 then
                    return
                end;
                local fc20b, ea39e720 = nil, 90;
                local ad151936a = 0;
                for d1a1f6, c4c698aba5 in ipairs(workspace:GetDescendants()) do
                    ad151936a = ad151936a + 1;
                    if ad151936a > 2600 then
                        break
                    end;
                    if c4c698aba5:IsA("Model") and e58e1(c4c698aba5.Name, {"animal", "pet"}) then
                        local e129ce = c4c698aba5.PrimaryPart or c4c698aba5:FindFirstChildWhichIsA("BasePart");
                        if e129ce then
                            local d5891423a =(e129ce.Position - fe8c40d8.Position).Magnitude;
                            if d5891423a < ea39e720 then
                                fc20b, ea39e720 = e129ce, d5891423a
                            end
                        end
                    end
                end;
                if fc20b then
                    fe8c40d8.CFrame = CFrame.new(fc20b.Position + Vector3.new(0, 3, 5))
                end
            end);
            pcall(fe0f7f)
        end;
        local function d612f()
            if not bafbd6db() then
                return
            end;
            pcall(function()
                local bd7c3f990a = {"rainbow", "ruby", "emerald", "diamond", "gold"};
                local ea436, c8791f3a9b = d5185cd();
                if not c8791f3a9b then
                    return
                end;
                local c5313166fb, b607fc2af = nil, 99;
                local be240 = 0;
                for ce88cf2e, c01703cbe9 in ipairs(workspace:GetDescendants()) do
                    be240 = be240 + 1;
                    if be240 > 2600 then
                        break
                    end;
                    if c01703cbe9:IsA("Model") then
                        local fb030 = string.lower(c01703cbe9.Name);
                        for c29ccd, ff9baf5 in ipairs(bd7c3f990a) do
                            if string.find(fb030, ff9baf5, 1, true) then
                                local d265f2ef1 = c01703cbe9.PrimaryPart or c01703cbe9:FindFirstChildWhichIsA("BasePart");
                                if d265f2ef1 and c29ccd < b607fc2af then
                                    c5313166fb, b607fc2af = d265f2ef1, c29ccd
                                end;
                                break
                            end
                        end
                    end
                end;
                if c5313166fb then
                    c7bf77ef23(c5313166fb.Position);
                    c8791f3a9b.CFrame = CFrame.new(c5313166fb.Position + Vector3.new(0, 3, 3))
                end
            end)
        end;
        local function ffa17e27() pcall(function()
                local d18a5c = {"rainbow", "ruby", "emerald", "diamond", "gold"};
                local cceb920, bd554 = d5185cd();
                if not bd554 then
                    return
                end;
                local a35a96c57 = {};
                local e8f8a76bc = 0;
                for be60f7abb7, c3cc2b0ab1 in ipairs(workspace:GetDescendants()) do
                    e8f8a76bc = e8f8a76bc + 1;
                    if e8f8a76bc > 2600 then
                        break
                    end;
                    if c3cc2b0ab1:IsA("Model") then
                        local fe98b = string.lower(c3cc2b0ab1.Name);
                        for ac9ecb124, e3dcde in ipairs(d18a5c) do
                            if string.find(fe98b, e3dcde, 1, true) then
                                local d9dd18 = c3cc2b0ab1.PrimaryPart or c3cc2b0ab1:FindFirstChildWhichIsA("BasePart");
                                if d9dd18 then
                                    local defaf68f1a =(d9dd18.Position - bd554.Position).Magnitude;
                                    table.insert(a35a96c57, string.format("%s %dm", string.sub(c3cc2b0ab1.Name, 1, 14), math.floor(defaf68f1a)))
                                end;
                                break
                            end
                        end
                    end
                end;
                if # a35a96c57 == 0 then
                    e1260f("附近没扫到稀有动物", 4)
                else
                    e1260f(table.concat(a35a96c57, " | ", 1, math.min(# a35a96c57, 4)), 6)
                end
            end)
        end;
        local function f58c1488b3() pcall(function()
                local c077127 = 0;
                local e2014ce132 = 0;
                for b4cdb, f8e9fc65 in ipairs(workspace:GetDescendants()) do
                    e2014ce132 = e2014ce132 + 1;
                    if e2014ce132 > 2600 then
                        break
                    end;
                    if f8e9fc65:IsA("Model") and e58e1(f8e9fc65.Name, {"animal", "pet"}) then
                        c077127 = c077127 + 1
                    end
                end;
                e1260f("当前地图动物模型：" .. c077127 .. " 个", 4)
            end)
        end;
        local function dd89b() pcall(function()
                local e7d014 = {};
                local d6c01 = fbc10b8ef2:FindFirstChild("leaderstats");
                if d6c01 then
                    for cf239c8e, d4efd0 in ipairs(d6c01:GetChildren()) do
                        if d4efd0:IsA("ValueBase") then
                            table.insert(e7d014, d4efd0.Name .. "=" .. tostring(d4efd0.Value))
                        end
                    end
                end;
                for bc19eeb46, d538232 in ipairs(fbc10b8ef2:GetChildren()) do
                    if d538232:IsA("ValueBase") and # e7d014 < 8 then
                        table.insert(e7d014, d538232.Name .. "=" .. tostring(d538232.Value))
                    end
                end;
                e1260f(# e7d014 > 0 and table.concat(e7d014, "  ") or "没读到数据（这游戏可能没有 leaderstats）", 6)
            end)
        end;
        local function be74de63c8() pcall(function()
                local ed9114, efee65979 = 0, 0;
                local a4455be = 0;
                for b9266, ff4a9f in ipairs(workspace:GetDescendants()) do
                    a4455be = a4455be + 1;
                    if a4455be > 2600 then
                        break
                    end;
                    if ff4a9f:IsA("Model") and e58e1(ff4a9f.Name, {"zone", "area", "portal", "gate"}) then
                        ed9114 = ed9114 + 1;
                        local c7849e26f2 = ff4a9f.PrimaryPart or ff4a9f:FindFirstChildWhichIsA("BasePart");
                        if c7849e26f2 then
                            efee65979 = math.max(efee65979, math.floor(c7849e26f2.Position.Z))
                        end
                    end
                end;
                e1260f("区域物件 " .. ed9114 .. " 个，最远 Z=" .. efee65979, 5)
            end)
        end;
        local function e6718d507(ba9c77eab2) pcall(function()
                for ab151067, fb93d5a5fe in ipairs(workspace:GetDescendants()) do
                    if fb93d5a5fe:IsA("Model") and e58e1(fb93d5a5fe.Name, {"animal", "pet"}) then
                        local e1cb177 = fb93d5a5fe:FindFirstChild("NFKA");
                        if ba9c77eab2 and not e1cb177 then
                            local b89fc8 = Instance.new("BillboardGui");
                            b89fc8.Name = "NFKA";
                            b89fc8.Size = UDim2.new(0, 130, 0, 26);
                            b89fc8.StudsOffset = Vector3.new(0, 4, 0);
                            b89fc8.AlwaysOnTop = true;
                            b89fc8.Parent = fb93d5a5fe;
                            local d48a9 = Instance.new("TextLabel");
                            d48a9.Size = UDim2.new(1, 0, 1, 0);
                            d48a9.BackgroundTransparency = 1;
                            d48a9.Text = fb93d5a5fe.Name;
                            d48a9.TextColor3 = Color3.fromRGB(255, 215, 90);
                            d48a9.TextStrokeTransparency = 0.6;
                            d48a9.TextScaled = true;
                            d48a9.Font = Enum.Font.GothamBold;
                            d48a9.Parent = b89fc8
                        elseif not ba9c77eab2 and e1cb177 then
                            e1cb177:Destroy()
                        end
                    end
                end
            end)
        end;
        local c3aa45c9d = "NF/cfg_" .. b3b61bf .. ".txt";
        local function d801f54() pcall(function()
                if type(writefile) ~= "function" then
                    return
                end;
                local be4d74e = {};
                for d7ff0 = 1, # bedece90 do
                    if d346b398[d7ff0] then
                        be4d74e[# be4d74e + 1] = tostring(d7ff0)
                    end
                end;
                writefile(c3aa45c9d, table.concat(be4d74e, ","));
                e1260f("已保存 " .. # be4d74e .. " 个已开启的功能", 4)
            end)
        end;
        local function fddaf1() pcall(function()
                if type(isfile) ~= "function" or type(readfile) ~= "function" then
                    return
                end;
                if not isfile(c3aa45c9d) then
                    e1260f("还没保存过配置", 4);
                    return
                end;
                local c84fb3ce4 = tostring(readfile(c3aa45c9d));
                local be751188d = 0;
                for f3fb4 in string.gmatch(c84fb3ce4, "%d+") do
                    local d6300600e = tonumber(f3fb4);
                    if d6300600e and bedece90[d6300600e] then
                        d346b398[d6300600e] = true;
                        be751188d = be751188d + 1
                    end
                end;
                e1260f("已载入 " .. be751188d .. " 项（功能已生效，界面勾选可能不同步）", 5)
            end)
        end;
        local function dd71f6cc5() pcall(function()
                if type(isfile) ~= "function" then
                    return
                end;
                local f26fc = "NF/dex_" .. b3b61bf .. ".txt";
                local c35de, d114be = {}, {};
                if isfile(f26fc) then
                    for b0ba2d in string.gmatch(tostring(readfile(f26fc)), "[^\r\n]+") do
                        if b0ba2d ~= "" and not d114be[b0ba2d] then
                            d114be[b0ba2d] = true;
                            c35de[# c35de + 1] = b0ba2d
                        end
                    end
                end;
                local a9e6a0, b527d = 0, 0;
                for a683ff0, ce0f2 in ipairs(workspace:GetDescendants()) do
                    b527d = b527d + 1;
                    if b527d > 2600 then
                        break
                    end;
                    if ce0f2:IsA("Model") and e58e1(ce0f2.Name, {"animal", "pet", "egg"}) and not d114be[ce0f2.Name] then
                        d114be[ce0f2.Name] = true;
                        c35de[# c35de + 1] = ce0f2.Name;
                        a9e6a0 = a9e6a0 + 1
                    end
                end;
                if a9e6a0 > 0 and type(writefile) == "function" then
                    pcall(function() writefile(f26fc, table.concat(c35de, string.char(10)))
                    end)
                end;
                e1260f("图鉴已记录 " .. # c35de .. " 种（本次新增 " .. a9e6a0 .. "）", 5)
            end)
        end;
        local function b0605d2063() pcall(function()
                local edccda75 = nfnGet("https://xiaodaili.top/nfapi/api/v1/update");
                local cdb8ddb = game:GetService("HttpService"):JSONDecode(edccda75);
                if not(cdb8ddb and cdb8ddb.items) then
                    return
                end;
                local c9f0d5e6 = {};
                for e53ba54c05 = 1, math.min(# cdb8ddb.items, 10) do
                    c9f0d5e6[e53ba54c05] = e53ba54c05 .. ". " .. tostring(cdb8ddb.items[e53ba54c05])
                end;
                e1260f("更新内容（" .. tostring(cdb8ddb.ver) .. "）：" .. table.concat(c9f0d5e6, "   "), 14)
            end)
        end;
        local function ffe61675f() pcall(function()
                local c45f89f9, f2cb0e67cd = d5185cd();
                if not f2cb0e67cd then
                    return
                end;
                for c88c87, d9f77bff58 in ipairs(b5ec5fdc50:GetPlayers()) do
                    if d9f77bff58 ~= fbc10b8ef2 then
                        local df8440c = d9f77bff58.Character and d9f77bff58.Character:FindFirstChild("HumanoidRootPart");
                        if df8440c and(df8440c.Position - f2cb0e67cd.Position).Magnitude < 22 then
                            e1260f("有人靠近：" .. tostring(d9f77bff58.Name), 3);
                            return
                        end
                    end
                end
            end)
        end;
        local function c4958fdedd() pcall(function()
                local a688350e = game:GetService("TextChatService");
                local e16afe9f6 = a688350e:FindFirstChild("TextChannels");
                local c441ad94 = e16afe9f6 and e16afe9f6:FindFirstChild("RBXGeneral");
                if c441ad94 then
                    c441ad94:SendAsync("Selling rare pets, dm me")
                end
            end)
        end;
        local function bd01ac2(a8c162b8)
            if a8c162b8 and not e72f4 then
                pcall(function() e72f4 = Instance.new("ScreenGui");
                    e72f4.Name = "NFKitFps";
                    e72f4.ResetOnSpawn = false;
                    e72f4.Parent =(type(gethui) == "function" and gethui()) or game:GetService("CoreGui");
                    c7b7c20bc = Instance.new("TextLabel");
                    c7b7c20bc.Size = UDim2.new(0, 150, 0, 24);
                    c7b7c20bc.Position = UDim2.new(0, 8, 0, 8);
                    c7b7c20bc.BackgroundColor3 = Color3.fromRGB(11, 20, 33);
                    c7b7c20bc.BackgroundTransparency = 0.3;
                    c7b7c20bc.TextColor3 = Color3.fromRGB(140, 230, 255);
                    c7b7c20bc.TextSize = 12;
                    c7b7c20bc.Font = Enum.Font.Code;
                    c7b7c20bc.Text = "FPS --";
                    c7b7c20bc.Parent = e72f4;
                    local ef008b2 = Instance.new("UICorner");
                    ef008b2.CornerRadius = UDim.new(0, 6);
                    ef008b2.Parent = c7b7c20bc;
                    a5ba677bbc = game:GetService("RunService").Heartbeat:Connect(function(bac8055770) f79d6b7c6f = f79d6b7c6f + 1;
                        c419eee2b5 = c419eee2b5 + bac8055770;
                        if c419eee2b5 >= 0.5 then
                            c5e21 = math.floor(f79d6b7c6f / c419eee2b5);
                            f79d6b7c6f, c419eee2b5 = 0, 0
                        end
                    end)
                end);
                task.spawn(function()
                    while e72f4 and c7b7c20bc do
                        task.wait(0.5);
                        pcall(function()
                            local b3a1e = game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValueString();
                            c7b7c20bc.Text = string.format("FPS %d   %s", c5e21, tostring(b3a1e))
                        end)
                    end
                end)
            elseif not a8c162b8 and e72f4 then
                pcall(function()
                    if a5ba677bbc then
                        a5ba677bbc:Disconnect();
                        a5ba677bbc = nil
                    end
                end);
                e72f4:Destroy();
                e72f4 = nil;
                c7b7c20bc = nil
            end
        end;
        local function b93a6e() pcall(function()
                if d18e577000 then
                    return
                end;
                d18e577000 = Instance.new("ScreenGui");
                d18e577000.Name = "NFKitBall";
                d18e577000.ResetOnSpawn = false;
                d18e577000.Parent =(type(gethui) == "function" and gethui()) or game:GetService("CoreGui");
                local b0aaa493d5 = Instance.new("TextButton");
                b0aaa493d5.Size = UDim2.new(0, 44, 0, 44);
                b0aaa493d5.Position = UDim2.new(1, - 56, 0.5, 0);
                b0aaa493d5.BackgroundColor3 = Color3.fromRGB(25, 60, 95);
                b0aaa493d5.Text = "NF";
                b0aaa493d5.TextColor3 = Color3.fromRGB(150, 230, 255);
                b0aaa493d5.TextSize = 14;
                b0aaa493d5.Font = Enum.Font.GothamBold;
                b0aaa493d5.Parent = d18e577000;
                local f8236 = Instance.new("UICorner");
                f8236.CornerRadius = UDim.new(1, 0);
                f8236.Parent = b0aaa493d5;
                local d62ca792a = Instance.new("Frame");
                d62ca792a.Size = UDim2.new(0, 112, 0, 164);
                d62ca792a.Position = UDim2.new(1, - 124, 0.5, - 82);
                d62ca792a.BackgroundColor3 = Color3.fromRGB(11, 20, 33);
                d62ca792a.BackgroundTransparency = 0.2;
                d62ca792a.Visible = false;
                d62ca792a.Parent = d18e577000;
                local b51e2e5e = Instance.new("UICorner");
                b51e2e5e.CornerRadius = UDim.new(0, 10);
                b51e2e5e.Parent = d62ca792a;
                local df9513e6 = Instance.new("UIListLayout");
                df9513e6.Padding = UDim.new(0, 4);
                df9513e6.Parent = d62ca792a;
                local acd42a83 = {{"加速", function()
                    local ba948 = d5185cd();
                    if ba948 then
                        ba948.WalkSpeed = 60
                    end
                end}, {"跳高", function()
                    local a8d10 = d5185cd();
                    if a8d10 then
                        a8d10.UseJumpPower = true;
                        a8d10.JumpPower = 120
                    end
                end}, {"回满", function()
                    local e8178 = d5185cd();
                    if e8178 then
                        e8178.Health = e8178.MaxHealth
                    end
                end}, {"还原", function()
                    local db3be = d5185cd();
                    if db3be then
                        db3be.WalkSpeed = 16;
                        db3be.JumpPower = 50
                    end
                end}};
                for b9528f4, d0ed2 in ipairs(acd42a83) do
                    local d052d31c = Instance.new("TextButton");
                    d052d31c.Size = UDim2.new(1, 0, 0, 30);
                    d052d31c.BackgroundColor3 = Color3.fromRGB(22, 40, 62);
                    d052d31c.Text = d0ed2[1];
                    d052d31c.TextColor3 = Color3.fromRGB(180, 225, 250);
                    d052d31c.TextSize = 12;
                    d052d31c.Font = Enum.Font.Gotham;
                    d052d31c.Parent = d62ca792a;
                    local c9b01d2d = Instance.new("UICorner");
                    c9b01d2d.CornerRadius = UDim.new(0, 6);
                    c9b01d2d.Parent = d052d31c;
                    d052d31c.MouseButton1Click:Connect(function() pcall(d0ed2[2])
                    end)
                end;
                b0aaa493d5.MouseButton1Click:Connect(function() d62ca792a.Visible = not d62ca792a.Visible
                end)
            end)
        end;
        local function d3b2f7b() pcall(function()
                if os.time() - e675ec16c < 60 then
                    return
                end;
                e675ec16c = os.time();
                local f0e4e1824d = game:GetService("Lighting");
                local c979a3718 = tonumber(f0e4e1824d.ClockTime) or 12;
                if c979a3718 >= 18 or c979a3718 < 6 then
                    e1260f("现在是游戏内夜晚，稀有蛋容易在这个时段刷", 5)
                end
            end)
        end;
        local function e782c8174()
            if not b4d8763aa or not e5023b8 then
                return
            end;
            pcall(function()
                local a6350b66b, d5cecc16 = d5185cd();
                if not d5cecc16 then
                    return
                end;
                local dad9fc2 = {};
                for e5bbbda65, e7a9cd2fe in ipairs(b5ec5fdc50:GetPlayers()) do
                    if e7a9cd2fe ~= fbc10b8ef2 then
                        local e66461ef7 = e7a9cd2fe.Character and e7a9cd2fe.Character:FindFirstChild("HumanoidRootPart");
                        if e66461ef7 then
                            local dd7e55 = e66461ef7.Position - d5cecc16.Position;
                            table.insert(dad9fc2, {name = e7a9cd2fe.Name, d = dd7e55.Magnitude, v = dd7e55})
                        end
                    end
                end;
                table.sort(dad9fc2, function(a0224a9b1, b6eee0d)
                    return a0224a9b1.d < b6eee0d.d
                end);
                local c952a = {};
                for d3af36d421 = 1, math.min(6, # dad9fc2) do
                    local c97a874bf = dad9fc2[d3af36d421];
                    local c88380f = 0;
                    pcall(function() c88380f = math.deg(math.atan2(c97a874bf.v.X, c97a874bf.v.Z))
                    end);
                    table.insert(c952a, string.format("%s  %dm  %d°", string.sub(c97a874bf.name, 1, 9), math.floor(c97a874bf.d), math.floor(c88380f)))
                end;
                e5023b8.Text = "附近玩家\n" ..(# c952a > 0 and table.concat(c952a, "\n") or "没人")
            end)
        end;
        local function c7e43e39()
            if not bb959047 then
                return
            end;
            pcall(function()
                local c5e2187f2d, d8a23a0237 = nil, 9999;
                for a3e7b45a, b6057b in ipairs(b5ec5fdc50:GetPlayers()) do
                    if b6057b ~= fbc10b8ef2 then
                        local bb4cd6eb = b6057b.Character;
                        local cc6208447d = bb4cd6eb and(bb4cd6eb:FindFirstChild("Head") or bb4cd6eb:FindFirstChild("HumanoidRootPart"));
                        if cc6208447d then
                            local c7797ab822 =(cc6208447d.Position - f957b.CFrame.Position).Magnitude;
                            if c7797ab822 < d8a23a0237 then
                                c5e2187f2d, d8a23a0237 = cc6208447d, c7797ab822
                            end
                        end
                    end
                end;
                if c5e2187f2d then
                    f957b.CFrame = CFrame.new(f957b.CFrame.Position, c5e2187f2d.Position)
                end
            end)
        end;
        task.spawn(function()
            while true do
                ab176b1(d346b398.padapt and 0.05 or 0.22);
                if d346b398.power then
                    pcall(fc3a2e7)
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(0.1);
                if d346b398.scan then
                    pcall(function() f957b.CFrame = f957b.CFrame * CFrame.Angles(0, math.rad(5), 0)
                    end)
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(0.5);
                if d346b398.invis then
                    pcall(function()
                        local edd006fd21 = fbc10b8ef2.Character;
                        if edd006fd21 then
                            for f97cb, bd98b in ipairs(edd006fd21:GetDescendants()) do
                                if bd98b:IsA("BasePart") and bd98b.Name ~= "HumanoidRootPart" then
                                    bd98b.Transparency = 1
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
                if d346b398.afk then
                    pcall(function()
                        local abd904 = d5185cd();
                        if abd904 then
                            abd904:ChangeState(Enum.HumanoidStateType.Jumping)
                        end
                    end)
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(2.5);
                if d346b398.anm then
                    pcall(e6718d507, true)
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(1.2);
                if d346b398.alert then
                    pcall(ffe61675f)
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(25);
                if d346b398.chat then
                    pcall(c4958fdedd)
                end;
                if d346b398.shout and not d346b398.chat then
                    pcall(c4958fdedd)
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(30);
                if d346b398.nomad then
                    pcall(d3b2f7b)
                end
            end
        end);
        local a4d78 = - 1;
        task.spawn(function()
            while true do
                task.wait(30);
                if d346b398.follow and d346b398.followKws then
                    pcall(function()
                        local d21f0, b085f41 = d5185cd();
                        if d21f0 and b085f41 then
                            local d272d8e44 = d74da10(d346b398.followKws);
                            if d272d8e44 then
                                d21f0:MoveTo(d272d8e44.Position)
                            end
                        end
                    end)
                end;
                if d346b398.luck then
                    local d94fcea = math.floor(os.time() / 900);
                    if d94fcea ~= a4d78 then
                        a4d78 = d94fcea;
                        pcall(function() e1260f("幸运小时窗口：接下来约 3 分钟双倍运气", 5)
                        end)
                    end
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(0.08);
                if d346b398.atk then
                    pcall(fe0f7f)
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(0.6);
                if d346b398.dmg then
                    pcall(f2e5dbd110, "dmg")
                end;
                if d346b398.rate then
                    pcall(f2e5dbd110, "rate")
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(0.25);
                local a9266c, d1e61fd9a0 = d5185cd();
                if d346b398.noc and a9266c and d1e61fd9a0 then
                    pcall(function()
                        for f8a4f, b0321dd79 in ipairs(fbc10b8ef2.Character:GetDescendants()) do
                            if b0321dd79:IsA("BasePart") then
                                b0321dd79.CanCollide = false
                            end
                        end
                    end)
                end;
                if d346b398.god and a9266c then
                    pcall(function() a9266c.Health = a9266c.MaxHealth
                    end)
                end;
                if e854332f9 and os.clock() - bca8bddd > 20 then
                    bca8bddd = os.clock();
                    d21a1fa86()
                end;
                if d8b19 and os.clock() >= fa9a73 then
                    fa9a73 = os.clock() + math.random(180, 360);
                    task.spawn(cd50a04e79)
                end;
                if d346b398.slow and a9266c then
                    pcall(function() a9266c.WalkSpeed = d346b398.spdVal or 16
                    end)
                end;
                if d346b398.anti and d1e61fd9a0 then
                    if dc6b20a26c == nil then
                        dc6b20a26c = d1e61fd9a0.Position.Y;
                        c802302d49 = d1e61fd9a0.CFrame
                    elseif d1e61fd9a0.Position.Y < dc6b20a26c - 30 then
                        pcall(function() d1e61fd9a0.CFrame = c802302d49;
                            d1e61fd9a0.AssemblyLinearVelocity = Vector3.zero
                        end)
                    else
                        dc6b20a26c = d1e61fd9a0.Position.Y;
                        c802302d49 = d1e61fd9a0.CFrame
                    end
                end;
                if d346b398.heal and a9266c and a9266c.Health < a9266c.MaxHealth * 0.6 then
                    pcall(function() a9266c.Health = a9266c.MaxHealth
                    end)
                end;
                if d346b398.inf and a9266c then
                    pcall(function() a9266c.UseJumpPower = true;
                        a9266c.JumpPower = 999
                    end)
                end;
                if d346b398.fly and f7cebd2 and f7cebd2.Parent then
                    pcall(function() f7cebd2.Velocity = f957b.CFrame.LookVector * 25
                    end)
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(e87c7de1 and 0.2 or 0.12);
                pcall(c7e43e39)
            end
        end);
        task.spawn(function()
            while true do
                task.wait(e87c7de1 and 0.2 or 0.1);
                if d346b398.aura then
                    pcall(b5b10671)
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(1.2);
                if d346b398.dodge then
                    pcall(f2867b)
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(e87c7de1 and 0.9 or 0.6);
                pcall(e782c8174)
            end
        end);
        task.spawn(function()
            while true do
                task.wait(e87c7de1 and 1 or 2.2);
                local be4b95558, bf12f88b4 = pcall(e39358);
                if not be4b95558 then
                    f1836f13f = f1836f13f + 1;
                    df5293 = os.clock();
                    if f1836f13f >= 3 and not e87c7de1 then
                        e87c7de1 = true;
                        pcall(ae4535);
                        pcall(function() e1260f("连续报错，已自动切低配稳住", 4)
                        end)
                    end
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(2.5);
                pcall(d9d61e)
            end
        end);
        task.spawn(function()
            while true do
                task.wait(0.6);
                if d346b398.cosHat or d346b398.cosTrail or d346b398.cosGlow or d346b398.cosRing then
                    pcall(d96cd5f78)
                end
            end
        end);
        task.spawn(function()
            while true do
                ab176b1(e87c7de1 and 2.4 or 1.4);
                pcall(e32a302cd)
            end
        end);
        task.spawn(function()
            while true do
                ab176b1(e87c7de1 and 2.6 or 1.6);
                pcall(bd2eda3808)
            end
        end);
        task.spawn(function()
            while true do
                ab176b1(e87c7de1 and 2.8 or 1.8);
                pcall(f0c2f9b)
            end
        end);
        task.spawn(function()
            while true do
                ab176b1(d346b398.qte and 0.06 or 0.18);
                if d346b398.qte then
                    da474c2fb()
                end
            end
        end);
        local function ab0f0805()
            if not bafbd6db() then
                return
            end;
            local e98af, dfa779b4c1 = d5185cd();
            if not dfa779b4c1 then
                return
            end;
            local e91b64f5 = {};
            for e6dc8d73e, bdd01 in ipairs(b5ec5fdc50:GetPlayers()) do
                if bdd01 ~= fbc10b8ef2 then
                    local c8f99aa34e = bdd01.Character and bdd01.Character:FindFirstChild("HumanoidRootPart");
                    if c8f99aa34e then
                        table.insert(e91b64f5, c8f99aa34e)
                    end
                end
            end;
            if # e91b64f5 == 0 then
                dfa779b4c1.CFrame = CFrame.new(0, 90, 0);
                return
            end;
            local c36097d3d = e91b64f5[math.random(1, # e91b64f5)];
            c7bf77ef23(c36097d3d.Position);
            dfa779b4c1.CFrame = c36097d3d.CFrame * CFrame.new(0, 3, 5)
        end;
        local function ed467() pcall(function() game:GetService("TeleportService"):Teleport(game.PlaceId, fbc10b8ef2)
            end)
        end;
        local function c3092(abee136fa) b4d8763aa = abee136fa;
            if abee136fa and not e407d455d then
                e407d455d = Instance.new("ScreenGui");
                e407d455d.Name = "NFKitRadar";
                e407d455d.ResetOnSpawn = false;
                pcall(function() e407d455d.Parent =(type(gethui) == "function" and gethui()) or game:GetService("CoreGui")
                end);
                e5023b8 = Instance.new("TextLabel");
                e5023b8.Size = UDim2.new(0, 200, 0, 140);
                e5023b8.Position = UDim2.new(1, - 212, 0, 96);
                e5023b8.BackgroundColor3 = Color3.fromRGB(11, 20, 33);
                e5023b8.BackgroundTransparency = 0.22;
                e5023b8.TextColor3 = Color3.fromRGB(140, 230, 255);
                e5023b8.TextSize = 12;
                e5023b8.TextXAlignment = Enum.TextXAlignment.Left;
                e5023b8.TextYAlignment = Enum.TextYAlignment.Top;
                e5023b8.Font = Enum.Font.Code;
                e5023b8.Text = "附近玩家";
                e5023b8.Parent = e407d455d;
                local fe2f8 = Instance.new("UICorner");
                fe2f8.CornerRadius = UDim.new(0, 8);
                fe2f8.Parent = e5023b8
            elseif not abee136fa and e407d455d then
                e407d455d:Destroy();
                e407d455d = nil;
                e5023b8 = nil
            end
        end;
        local function a053c2b(f634f17, faad3, a9bb2a9f04) d346b398[faad3] = a9bb2a9f04;
            d346b398[f634f17[1]] = a9bb2a9f04;
            if f634f17[1] == "follow" then
                d346b398.followKws = f634f17[3]
            end;
            if f634f17[1] == "rad" then
                pcall(c3092, a9bb2a9f04)
            end;
            if f634f17[1] == "fps" then
                pcall(bd01ac2, a9bb2a9f04)
            end;
            if f634f17[1] == "aim" then
                bb959047 = a9bb2a9f04
            end;
            if f634f17[1] == "pinfo" then
                pcall(e26c628c, cfbbbd6ed(faad3), a9bb2a9f04)
            end;
            if f634f17[1] == "vis" or f634f17[1] == "nm" or f634f17[1] == "mon" or f634f17[1] == "itm" or f634f17[1] == "itm2" or f634f17[1] == "itm3" or f634f17[1] == "itm4" or f634f17[1] == "itm5" then
                pcall(e39358)
            end;
            if f634f17[1] == "fly" and a9bb2a9f04 then
                pcall(function()
                    local d82d4f10, ece7e44 = d5185cd();
                    if ece7e44 then
                        f7cebd2 = Instance.new("BodyVelocity");
                        f7cebd2.MaxForce = Vector3.new(1000000000, 1000000000, 1000000000);
                        f7cebd2.Velocity = Vector3.zero;
                        f7cebd2.Parent = ece7e44
                    end
                end)
            end
        end;
        local function fc43dc(d09a3, fc96227808)
            local de1b22954 =(f796b0f02[d09a3[1]] == true) or(f796b0f02["#" .. tostring(fc96227808)] == true);
            if d09a3[1] == "anti" then
                de1b22954 = true
            end;
            pcall(function() a70ab74(fc96227808):Toggle({Title = d09a3[2], Value = de1b22954, Callback = function(c6b3c03a) d346b398[fc96227808] = c6b3c03a;
                    if d09a3[1] == "dmg" or d09a3[1] == "rate" or d09a3[1] == "atk" or d09a3[1] == "anti" or d09a3[1] == "slow" or d09a3[1] == "follow" or d09a3[1] == "luck" or d09a3[1] == "power" or d09a3[1] == "afk" or d09a3[1] == "scan" or d09a3[1] == "anm" or d09a3[1] == "invis" or d09a3[1] == "infjump" or d09a3[1] == "alert" or d09a3[1] == "chat" or d09a3[1] == "fps" or d09a3[1] == "nomad" or d09a3[1] == "aura" or d09a3[1] == "dodge" or d09a3[1] == "noc" or d09a3[1] == "god" or d09a3[1] == "heal" or d09a3[1] == "qte" or d09a3[1] == "fly" then
                        d346b398[d09a3[1]] = c6b3c03a
                    end;
                    if d09a3[1] == "infjump" then
                        d346b398.inf = c6b3c03a
                    end;
                    if d09a3[1] == "hitter" or d09a3[1] == "hitinfo" then
                        d346b398[d09a3[1]] = c6b3c03a
                    end;
                    if d09a3[1] == "follow" then
                        d346b398.followKws = d09a3[3]
                    end;
                    if d09a3[1] == "fps" then
                        pcall(bd01ac2, c6b3c03a)
                    end;
                    if d09a3[1] == "rad" then
                        c3092(c6b3c03a)
                    end;
                    if d09a3[1] == "aim" then
                        bb959047 = c6b3c03a
                    end;
                    if d09a3[1] == "noc" and not c6b3c03a then
                        pcall(function()
                            local c5e1a = fbc10b8ef2.Character;
                            if c5e1a then
                                for f149f11d, a50b8359 in ipairs(c5e1a:GetDescendants()) do
                                    if a50b8359:IsA("BasePart") then
                                        a50b8359.CanCollide = true
                                    end
                                end
                            end
                        end)
                    end;
                    if d09a3[1] == "night" then
                        local c8d07d = game:GetService("Lighting");
                        if c6b3c03a then
                            abac7e3e = {B = c8d07d.Brightness, C = c8d07d.ClockTime, A = c8d07d.Ambient};
                            c8d07d.Brightness = 3;
                            c8d07d.ClockTime = 14;
                            c8d07d.Ambient = Color3.fromRGB(150, 150, 150)
                        elseif abac7e3e then
                            c8d07d.Brightness = abac7e3e.B;
                            c8d07d.ClockTime = abac7e3e.C;
                            c8d07d.Ambient = abac7e3e.A;
                            abac7e3e = nil
                        end
                    end;
                    if d09a3[1] == "fly" then
                        local f2bd5cf31b, a5711 = d5185cd();
                        if c6b3c03a and a5711 then
                            if f7cebd2 then
                                f7cebd2:Destroy()
                            end;
                            f7cebd2 = Instance.new("BodyVelocity");
                            f7cebd2.MaxForce = Vector3.new(1000000000, 1000000000, 1000000000);
                            f7cebd2.Velocity = Vector3.zero;
                            f7cebd2.Parent = a5711
                        elseif f7cebd2 then
                            f7cebd2:Destroy();
                            f7cebd2 = nil
                        end
                    end;
                    if d09a3[1] == "vis" or d09a3[1] == "nm" or d09a3[1] == "mon" or d09a3[1] == "itm" or d09a3[1] == "itm2" or d09a3[1] == "itm3" or d09a3[1] == "itm4" or d09a3[1] == "itm5" then
                        e39358()
                    end
                end})
            end);
            if de1b22954 then
                pcall(a053c2b, d09a3, fc96227808, true)
            end
        end;
        for a473551, cfb307 in ipairs(bedece90) do
            local a0c6dc0 = cfb307[1];
            if a0c6dc0 == "spd" then
                pcall(function() a70ab74(a473551):Slider({Title = cfb307[2], Value = 16, Min = 16, Max = 160, Callback = function(a8d7ff7) d346b398.spdVal = a8d7ff7;
                        local e2c3ce4cb8 = d5185cd();
                        if e2c3ce4cb8 then
                            e2c3ce4cb8.WalkSpeed = a8d7ff7
                        end
                    end})
                end)
            elseif a0c6dc0 == "jmp" then
                pcall(function() a70ab74(a473551):Slider({Title = cfb307[2], Value = 50, Min = 30, Max = 200, Callback = function(b7504)
                        local a1b087 = d5185cd();
                        if a1b087 then
                            a1b087.UseJumpPower = true;
                            a1b087.JumpPower = b7504
                        end
                    end})
                end)
            elseif a0c6dc0 == "tpp" then
                pcall(function() a70ab74(a473551):Button({Title = cfb307[2], Callback = ab0f0805})
                end)
            elseif a0c6dc0 == "tps" then
                pcall(function() a70ab74(a473551):Button({Title = cfb307[2], Callback = function()
                        local c71e6c1, f1567b2c = d5185cd();
                        if f1567b2c then
                            f1567b2c.CFrame = f1567b2c.CFrame + Vector3.new(0, 130, 0)
                        end
                    end})
                end)
            elseif a0c6dc0 == "tpo" or a0c6dc0 == "tpo2" or a0c6dc0 == "tpo3" or a0c6dc0 == "tpo4" or a0c6dc0 == "tpo5" or a0c6dc0 == "tpo6" or a0c6dc0 == "tpo7" then
                pcall(function() a70ab74(a473551):Button({Title = cfb307[2], Callback = function()
                        if not bafbd6db() then
                            return
                        end;
                        local d977b26 = d74da10(cfb307[3]);
                        local cb1b07226, fe44606cb = d5185cd();
                        if d977b26 and fe44606cb then
                            c7bf77ef23(d977b26.Position);
                            fe44606cb.CFrame = CFrame.new(d977b26.Position + Vector3.new(0, 4, 0))
                        end
                    end})
                end)
            elseif a0c6dc0 == "save" then
                pcall(function() a70ab74(a473551):Button({Title = "记住当前位置", Callback = function()
                        local c0e0d122a, a443f = d5185cd();
                        if a443f then
                            b128239a0 = a443f.CFrame
                        end
                    end});
                    a70ab74(a473551):Button({Title = "回到记住的点", Callback = function()
                        local b7f50c, e2bfb0db = d5185cd();
                        if e2bfb0db and b128239a0 then
                            e2bfb0db.CFrame = b128239a0
                        end
                    end})
                end)
            elseif a0c6dc0 == "stand" then
                pcall(function() a70ab74(a473551):Button({Title = cfb307[2], Callback = function()
                        local a60cb = fbc10b8ef2.Character;
                        local d2060a32cc = a60cb and a60cb:FindFirstChildOfClass("Humanoid");
                        if not d2060a32cc then
                            e1260f("没找到角色", 3);
                            return
                        end;
                        d2060a32cc.PlatformStand = false;
                        pcall(function() d2060a32cc:ChangeState(Enum.HumanoidStateType.GettingUp)
                        end);
                        pcall(function() d2060a32cc:SetStateEnabled(Enum.HumanoidStateType.Freefall, true);
                            d2060a32cc:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false);
                            d2060a32cc:SetStateEnabled(Enum.HumanoidStateType.Jumping, true);
                            d2060a32cc:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false);
                            d2060a32cc:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
                        end);
                        local c2c6c = a60cb:FindFirstChild("HumanoidRootPart");
                        if c2c6c then
                            for e5d5b, ff10d32d in ipairs(c2c6c:GetChildren()) do
                                if ff10d32d:IsA("BallSocketConstraint") or string.find(ff10d32d.Name, "CacheAttachment") then
                                    pcall(function() ff10d32d:Destroy()
                                    end)
                                end
                            end
                        end;
                        for ae8fcd2b96, f2d0ef7b2 in ipairs({"Ragdoll", "Stun", "RotateDisabled", "RagdollWakeupImmunity", "Injured", "Crawling"}) do
                            local b975d3b6 = a60cb:FindFirstChild(f2d0ef7b2);
                            if b975d3b6 then
                                pcall(function() b975d3b6:Destroy()
                                end)
                            end
                        end;
                        pcall(function()
                            if a60cb:GetAttribute("Injured") then
                                a60cb:SetAttribute("Injured", false)
                            end
                        end);
                        e1260f("已经站起来了", 3)
                    end})
                end)
            elseif a0c6dc0 == "nocrawl" then
                pcall(function()
                    local c87a40a = false;
                    a70ab74(a473551):Toggle({Title = cfb307[2], Value = false, Callback = function(c674f6a) c87a40a = c674f6a;
                        if not c674f6a then
                            return
                        end;
                        task.spawn(function()
                            while c87a40a do
                                pcall(function()
                                    local f469bbf2 = fbc10b8ef2.Character;
                                    local d512e95f18 = f469bbf2 and f469bbf2:FindFirstChild("Crawling");
                                    if d512e95f18 then
                                        d512e95f18:Destroy()
                                    end
                                end);
                                task.wait(0.4)
                            end
                        end)
                    end})
                end)
            elseif a0c6dc0 == "redstop" then
                pcall(function()
                    local dbe8bb9 = false;
                    local b40b2d56 = "rbxassetid://88400194373338";
                    a70ab74(a473551):Toggle({Title = cfb307[2], Value = false, Callback = function(e4305dc25) dbe8bb9 = e4305dc25;
                        if not e4305dc25 then
                            return
                        end;
                        task.spawn(function()
                            local c1df56a = nil;
                            while dbe8bb9 do
                                local c5a6a = false;
                                pcall(function()
                                    local a0f7e = fbc10b8ef2:FindFirstChild("PlayerGui");
                                    local b70edaeda = a0f7e and a0f7e:FindFirstChild("ImpactFrames");
                                    local a66cbce5de = b70edaeda and b70edaeda:FindFirstChild("TrafficLightEmpty");
                                    c5a6a = a66cbce5de ~= nil and string.find(tostring(a66cbce5de.Image), "88400194373338", 1, true) ~= nil
                                end);
                                local bbf3f2c = fbc10b8ef2.Character;
                                local e4f477307 = bbf3f2c and bbf3f2c:FindFirstChildOfClass("Humanoid");
                                local d38bc9 = bbf3f2c and bbf3f2c:FindFirstChild("HumanoidRootPart");
                                if c5a6a and e4f477307 and d38bc9 then
                                    if not c1df56a then
                                        c1df56a = {ws = e4f477307.WalkSpeed, jp = e4f477307.JumpPower}
                                    end;
                                    e4f477307.WalkSpeed = 0;
                                    pcall(function() e4f477307.JumpPower = 0
                                    end);
                                    pcall(function() d38bc9.AssemblyLinearVelocity = Vector3.zero
                                    end);
                                    pcall(function() d38bc9.Velocity = Vector3.zero
                                    end)
                                elseif c1df56a and e4f477307 then
                                    e4f477307.WalkSpeed = c1df56a.ws;
                                    pcall(function() e4f477307.JumpPower = c1df56a.jp
                                    end);
                                    c1df56a = nil
                                end;
                                task.wait(0.08)
                            end;
                            if c1df56a then
                                local db28cd = fbc10b8ef2.Character;
                                local ab0cc1f48 = db28cd and db28cd:FindFirstChildOfClass("Humanoid");
                                if ab0cc1f48 then
                                    ab0cc1f48.WalkSpeed = c1df56a.ws;
                                    pcall(function() ab0cc1f48.JumpPower = c1df56a.jp
                                    end)
                                end
                            end
                        end)
                    end})
                end)
            elseif a0c6dc0 == "glass" then
                pcall(function()
                    local f019acefe = false;
                    local c6077f63 = {};
                    a70ab74(a473551):Toggle({Title = cfb307[2], Value = false, Callback = function(d039b8edee) f019acefe = d039b8edee;
                        if not d039b8edee then
                            for d6cc91, fea84d420 in pairs(c6077f63) do
                                pcall(function()
                                    if d6cc91.Parent then
                                        d6cc91.Color = fea84d420
                                    end
                                end)
                            end;
                            c6077f63 = {};
                            return
                        end;
                        task.spawn(function()
                            while f019acefe do
                                pcall(function()
                                    local f56408b12d = workspace:FindFirstChild("GlassBridge");
                                    local c247401 = f56408b12d and f56408b12d:FindFirstChild("GlassHolder");
                                    if c247401 then
                                        for a7d4973, e18e7db2 in ipairs(c247401:GetChildren()) do
                                            for d35452, c720275 in ipairs(e18e7db2:GetChildren()) do
                                                if c720275:IsA("Model") and c720275.PrimaryPart then
                                                    local ae4b5739ee = c720275.PrimaryPart:GetAttribute("exploitingisevil") == true;
                                                    local f2778275a = ae4b5739ee and Color3.fromRGB(255, 60, 60) or Color3.fromRGB(60, 255, 120);
                                                    for eaac9, a7183c1 in ipairs(c720275:GetDescendants()) do
                                                        if a7183c1:IsA("BasePart") then
                                                            if not c6077f63[a7183c1] then
                                                                c6077f63[a7183c1] = a7183c1.Color
                                                            end;
                                                            a7183c1.Color = f2778275a;
                                                            a7183c1.Transparency = 0.25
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
            elseif a0c6dc0 == "bank" then
                pcall(function() a70ab74(a473551):Button({Title = cfb307[2], Callback = function() task.spawn(function()
                            local d95cc = workspace:FindFirstChild("Local");
                            d95cc = d95cc and d95cc:FindFirstChild("Gizmos");
                            d95cc = d95cc and d95cc:FindFirstChild("White");
                            local c8cd1 = d95cc and d95cc:FindFirstChild("MainBankCash");
                            local e4aae24d9 = c8cd1 and(c8cd1.PrimaryPart or c8cd1:FindFirstChildWhichIsA("BasePart", true));
                            if not e4aae24d9 then
                                e1260f("没找到银行钱堆，可能已经被人拿走了", 4);
                                return
                            end;
                            aa3ec909(e4aae24d9.Position);
                            local bd82099bdf = os.clock();
                            while os.clock() - bd82099bdf < 20 do
                                local c3510d27, f5f0211a6, f6daa231 = d5185cd();
                                if not f6daa231 or not e4aae24d9.Parent then
                                    break
                                end;
                                if(f6daa231.Position - e4aae24d9.Position).Magnitude < 10 and a79c725 then
                                    pcall(function() a79c725:SendKeyEvent(true, Enum.KeyCode.E, false, game);
                                        task.wait(0.06);
                                        a79c725:SendKeyEvent(false, Enum.KeyCode.E, false, game)
                                    end)
                                end;
                                task.wait(0.5)
                            end
                        end)
                    end})
                end)
            elseif a0c6dc0 == "reg" then
                pcall(function() a70ab74(a473551):Button({Title = cfb307[2], Callback = function() task.spawn(function()
                            local ba2a61d = workspace:FindFirstChild("Local");
                            ba2a61d = ba2a61d and ba2a61d:FindFirstChild("Gizmos");
                            ba2a61d = ba2a61d and ba2a61d:FindFirstChild("White");
                            if not ba2a61d then
                                e1260f("没找到收银机目录", 4);
                                return
                            end;
                            local function b8c8d3cd(b9eee)
                                if b9eee:IsA("BasePart") then
                                    return b9eee
                                end;
                                return b9eee:FindFirstChildWhichIsA("BasePart", true)
                            end;
                            for f003208953 = 1, 12 do
                                local f0ec7f918, d5e1089a, d2d0d2d = d5185cd();
                                if not d2d0d2d then
                                    break
                                end;
                                local d2dadd4, c640f71ef = nil, math.huge;
                                for ca3e2323, e509663 in ipairs(ba2a61d:GetChildren()) do
                                    if e509663:GetAttribute("gizmoType") == "Register" then
                                        local f0900859b5 = b8c8d3cd(e509663);
                                        if f0900859b5 then
                                            local de66ab =(d2d0d2d.Position - f0900859b5.Position).Magnitude;
                                            if de66ab < c640f71ef then
                                                d2dadd4, c640f71ef = f0900859b5, de66ab
                                            end
                                        end
                                    end
                                end;
                                if not d2dadd4 then
                                    break
                                end;
                                aa3ec909(d2dadd4.Position);
                                local d3285 = os.clock();
                                while os.clock() - d3285 < 6 do
                                    local b066e3, fd26e0200, a708c = d5185cd();
                                    if not a708c or not d2dadd4.Parent then
                                        break
                                    end;
                                    if(a708c.Position - d2dadd4.Position).Magnitude < 10 and a79c725 then
                                        pcall(function() a79c725:SendKeyEvent(true, Enum.KeyCode.E, false, game);
                                            task.wait(0.06);
                                            a79c725:SendKeyEvent(false, Enum.KeyCode.E, false, game)
                                        end)
                                    end;
                                    if d2dadd4:GetAttribute("gizmoType") ~= "Register" then
                                        break
                                    end;
                                    task.wait(0.5)
                                end
                            end
                        end)
                    end})
                end)
            elseif a0c6dc0 == "sit" then
                pcall(function()
                    local e0a53b64 = cfb307[3] and cfb307[3].p;
                    a70ab74(a473551):Button({Title = cfb307[2], Callback = function()
                        if not bafbd6db() then
                            return
                        end;
                        local fdbdd2e7, c0f32d9a0 = d5185cd();
                        if c0f32d9a0 and e0a53b64 then
                            aa3ec909(Vector3.new(e0a53b64[1], e0a53b64[2], e0a53b64[3]))
                        end
                    end})
                end)
            elseif a0c6dc0 == "qte" or a0c6dc0 == "hop" then
                pcall(function() a70ab74(a473551):Toggle({Title = cfb307[2], Value = false, Callback = function(bfbadc2e) d346b398[a473551] = bfbadc2e;
                        if cfb307[1] == "hop" and bfbadc2e then
                            a160dd1();
                            d346b398[a473551] = false
                        end
                    end})
                end)
            elseif a0c6dc0 == "loc" then
                pcall(function()
                    local fc74f = cf779ea4e("Stuff.Locations");
                    local f33d35 = {};
                    if fc74f then
                        for cbfe3299ff, d8c043 in ipairs(fc74f:GetChildren()) do
                            table.insert(f33d35, d8c043.Name)
                        end
                    end;
                    if # f33d35 == 0 then
                        f33d35 = {"没找到地点表"}
                    end;
                    local d9d9013f2 = nil;
                    a70ab74(a473551):Dropdown({Title = "地点列表", Values = f33d35, Callback = function(a2bbb6) d9d9013f2 = a2bbb6
                    end});
                    a70ab74(a473551):Button({Title = cfb307[2], Callback = function()
                        if not d9d9013f2 then
                            return
                        end;
                        local ea0cc = cf779ea4e("Stuff.Locations");
                        local b843cee7 = ea0cc and ea0cc:FindFirstChild(d9d9013f2);
                        if not b843cee7 then
                            return
                        end;
                        local cd803bb672 = b843cee7:IsA("BasePart") and b843cee7 or b843cee7:FindFirstChild("SpawnLocation", true);
                        if not cd803bb672 then
                            return
                        end;
                        local db5c3, b2518f = d5185cd();
                        if not b2518f then
                            return
                        end;
                        c7bf77ef23(cd803bb672.Position);
                        b2518f.CFrame = CFrame.new(cd803bb672.Position + Vector3.new(0, 3, 0))
                    end})
                end)
            elseif a0c6dc0 == "equip" then
                pcall(function() a70ab74(a473551):Button({Title = cfb307[2], Callback = d5beee2c5})
                end)
            elseif a0c6dc0 == "feed" then
                pcall(function() a70ab74(a473551):Button({Title = cfb307[2], Callback = aa4b6fa7})
                end)
            elseif a0c6dc0 == "rare" then
                pcall(function() a70ab74(a473551):Button({Title = cfb307[2], Callback = d612f})
                end)
            elseif a0c6dc0 == "rada" then
                pcall(function() a70ab74(a473551):Button({Title = cfb307[2], Callback = ffa17e27})
                end)
            elseif a0c6dc0 == "rfilter" then
                pcall(function() a70ab74(a473551):Button({Title = cfb307[2], Callback = function()
                        if not bafbd6db() then
                            return
                        end;
                        local d368a24919 = cfb307[3];
                        if not d368a24919 or # d368a24919 == 0 then
                            d368a24919 = {"mythic", "divine", "eternal", "secret", "legend", "gold", "diamond", "rainbow"}
                        end;
                        e97da7afb =(e97da7afb % # d368a24919) + 1;
                        local c8a6f2 = d368a24919[e97da7afb];
                        local fa7ded124, b11ca737 = d5185cd();
                        if not b11ca737 then
                            return
                        end;
                        local da55356, c8e53 = nil, 9999;
                        for d565eac, f0c23a4a28 in ipairs(c02c6()) do
                            if f0c23a4a28:IsA("BasePart") and e58e1(f0c23a4a28.Name, {c8a6f2}) then
                                local c191f73e9 =(f0c23a4a28.Position - b11ca737.Position).Magnitude;
                                if c191f73e9 < c8e53 then
                                    da55356, c8e53 = f0c23a4a28, c191f73e9
                                end
                            end
                        end;
                        if da55356 then
                            c7bf77ef23(da55356.Position);
                            b11ca737.CFrame = CFrame.new(da55356.Position + Vector3.new(0, 4, 0));
                            e1260f("筛选：" .. tostring(c8a6f2) .. " 已传送", 4)
                        else
                            e1260f("这轮没找到 " .. tostring(c8a6f2) .. "，再点换下一个", 4)
                        end
                    end})
                end)
            elseif a0c6dc0 == "hoprare" then
                pcall(function() a70ab74(a473551):Button({Title = cfb307[2], Callback = function() e1260f("正在找活人少的服，进去再刷稀有", 4);
                        pcall(a160dd1)
                    end})
                end)
            elseif a0c6dc0 == "shout" then
                pcall(function() a70ab74(a473551):Toggle({Title = cfb307[2], Value = false, Callback = function(eba528272b) d346b398.shout = eba528272b;
                        d346b398[a473551] = eba528272b
                    end})
                end)
            elseif a0c6dc0 == "padapt" then
                pcall(function() a70ab74(a473551):Toggle({Title = cfb307[2], Value = false, Callback = function(d0778233) d346b398.padapt = d0778233;
                        d346b398[a473551] = d0778233
                    end})
                end)
            elseif a0c6dc0 == "cosHat" or a0c6dc0 == "cosTrail" or a0c6dc0 == "cosGlow" or a0c6dc0 == "cosRing" then
                pcall(function() a70ab74(a473551):Toggle({Title = cfb307[2], Value = false, Callback = function(de8dd3910) d346b398[cfb307[1]] = de8dd3910;
                        d346b398[a473551] = de8dd3910;
                        d96cd5f78()
                    end})
                end)
            elseif a0c6dc0 == "env" then
                pcall(function() a70ab74(a473551):Button({Title = cfb307[2], Callback = function()
                        local ff379c = "未知";
                        pcall(function()
                            if type(identifyexecutor) == "function" then
                                ff379c = tostring(identifyexecutor())
                            end
                        end);
                        local f96ec6 = tonumber(fbc10b8ef2.AccountAge);
                        e1260f("注入器：" .. ff379c .. " | 账号：" .. tostring(f96ec6 or "?") .. " 天 | 服：" .. string.sub(tostring(game.JobId), 1, 8) .. " | 在线：" .. tostring(# b5ec5fdc50:GetPlayers()
                            ), 8)
                    end})
                end)
            elseif a0c6dc0 == "zonecnt" then
                pcall(function() a70ab74(a473551):Button({Title = cfb307[2], Callback = f58c1488b3})
                end)
            elseif a0c6dc0 == "info" then
                pcall(function() a70ab74(a473551):Button({Title = cfb307[2], Callback = dd89b})
                end)
            elseif a0c6dc0 == "zoneinfo" then
                pcall(function() a70ab74(a473551):Button({Title = cfb307[2], Callback = be74de63c8})
                end)
            elseif a0c6dc0 == "dex" then
                pcall(function() a70ab74(a473551):Button({Title = cfb307[2], Callback = dd71f6cc5})
                end)
            elseif a0c6dc0 == "upd" then
                pcall(function() a70ab74(a473551):Button({Title = cfb307[2], Callback = b0605d2063})
                end)
            elseif a0c6dc0 == "cfgsave" then
                pcall(function() a70ab74(a473551):Button({Title = cfb307[2], Callback = d801f54})
                end)
            elseif a0c6dc0 == "cfgload" then
                pcall(function() a70ab74(a473551):Button({Title = cfb307[2], Callback = fddaf1})
                end)
            elseif a0c6dc0 == "ball" then
                pcall(function() a70ab74(a473551):Button({Title = cfb307[2], Callback = b93a6e})
                end)
            elseif a0c6dc0 == "rareSel" then
                pcall(function()
                    local dabe3b33da = "rainbow";
                    a70ab74(a473551):Dropdown({Title = "选稀有度", Values = {"rainbow", "ruby", "emerald", "diamond", "gold", "divine", "secret", "mythic"},
                        Callback = function(d444e1) dabe3b33da = tostring(d444e1)
                    end});
                    a70ab74(a473551):Button({Title = cfb307[2], Callback = function() pcall(function()
                            local a474b957, ef16f2 = d5185cd();
                            if not ef16f2 then
                                return
                            end;
                            local d0a25ed1 = 0;
                            for ddaddcfe0, adefb in ipairs(workspace:GetDescendants()) do
                                d0a25ed1 = d0a25ed1 + 1;
                                if d0a25ed1 > 2600 then
                                    break
                                end;
                                if adefb:IsA("Model") and string.find(string.lower(adefb.Name), string.lower(dabe3b33da), 1, true) then
                                    local df8eab = adefb.PrimaryPart or adefb:FindFirstChildWhichIsA("BasePart");
                                    if df8eab then
                                        c7bf77ef23(df8eab.Position);
                                        ef16f2.CFrame = CFrame.new(df8eab.Position + Vector3.new(0, 3, 3));
                                        e1260f("已传到 " .. adefb.Name, 4);
                                        return
                                    end
                                end
                            end;
                            e1260f("没扫到 " .. dabe3b33da .. " 档", 4)
                        end)
                    end})
                end)
            elseif a0c6dc0 == "pos" then
                pcall(function() a70ab74(a473551):Button({Title = cfb307[2], Callback = function()
                        local b7455ab0b5, b397c = d5185cd();
                        if b397c then
                            pcall(function() e1260f(string.format("坐标 X %.0f  Y %.0f  Z %.0f", b397c.Position.X, b397c.Position.Y, b397c.Position.Z), 4)
                            end)
                        end
                    end})
                end)
            elseif a0c6dc0 == "fov" then
                pcall(function() a70ab74(a473551):Slider({Title = cfb307[2], Value = 70, Min = 40, Max = 120, Callback = function(da5018f) pcall(function()
                    f957b.FieldOfView = da5018f
                        end)
                    end})
                end)
            elseif a0c6dc0 == "sz" then
                pcall(function() a70ab74(a473551):Slider({Title = cfb307[2], Value = 1, Min = 1, Max = 3, Callback = function(c25e5e04) pcall(function()
                    fbc10b8ef2.Character:ScaleTo(c25e5e04)
                        end)
                    end})
                end)
            elseif a0c6dc0 == "ping" then
                pcall(function() a70ab74(a473551):Button({Title = cfb307[2], Callback = function() pcall(function() e1260f("延迟：" .. tostring(game:GetService("Stats")
                    .Network.ServerStatsItem["Data Ping"]:GetValueString()), 4)
                        end)
                    end})
                end)
            elseif a0c6dc0 == "pull" then
                pcall(function() a70ab74(a473551):Button({Title = cfb307[2], Callback = bea2c9cfc6})
                end)
            elseif a0c6dc0 == "re" then
                pcall(function() a70ab74(a473551):Button({Title = cfb307[2], Callback = ed467})
                end)
            elseif a0c6dc0 == "tpp2" then
                pcall(function() a70ab74(a473551):Button({Title = cfb307[2], Callback = ab0f0805})
                end)
            else
                fc43dc(cfb307, a473551)
            end
        end;
        pcall(function() a75763ada:Button({Title = "全部关掉（恢复原样）", Callback = function()
                for d6b807 = 1, # bedece90 do
                    d346b398[d6b807] = false
                end;
                bb959047 = false;
                c3092(false);
                if f7cebd2 then
                    f7cebd2:Destroy();
                    f7cebd2 = nil
                end;
                bb5be9f();
                pcall(e6718d507, false)
            end})
        end);
        local function becb335() pcall(function()
                for b60416, f16c0ca in ipairs({d18e577000, e72f4, e407d455d}) do
                    if f16c0ca then
                        f16c0ca.Name = "S" .. tostring(math.random(100000, 999999))
                    end
                end;
                local c9ea1df62c = fbc10b8ef2:FindFirstChildOfClass("PlayerGui");
                if c9ea1df62c then
                    for dd8bd4432d, ed2ec8300b in ipairs(c9ea1df62c:GetChildren()) do
                        if ed2ec8300b:IsA("ScreenGui") and string.sub(ed2ec8300b.Name, 1, 2) == "NF" then
                            ed2ec8300b.Name = "S" .. tostring(math.random(100000, 999999))
                        end
                    end
                end
            end);
            e1260f("界面名称已随机化", 3)
        end;
        local function cd67114e2() d8b19 = false;
            local b44285 = {};
            for b2fb0ed in pairs(d346b398) do
                b44285[# b44285 + 1] = b2fb0ed
            end;
            for f75ca52, cb6477d52e in ipairs(b44285) do
                if type(cb6477d52e) == "number" then
                    d346b398[cb6477d52e] = false
                elseif cb6477d52e ~= "spdVal" and cb6477d52e ~= "followKws" then
                    d346b398[cb6477d52e] = false
                end
            end;
            if f7cebd2 then
                f7cebd2:Destroy();
                f7cebd2 = nil
            end;
            pcall(bb5be9f);
            pcall(e6718d507, false);
            c3092(false);
            bb959047 = false;
            pcall(function()
                if e72f4 then
                    bd01ac2(false)
                end
            end);
            pcall(function()
                local f1a7d = d5185cd();
                if f1a7d then
                    f1a7d.WalkSpeed = 16;
                    f1a7d.UseJumpPower = true;
                    f1a7d.JumpPower = 50
                end
            end);
            e1260f("安全模式：高风险功能已全部关闭", 4)
        end;
        b23e99b02e = "";
        pcall(function() game:GetService("GuiService").ErrorMessageChanged:Connect(function() pcall(function() b23e99b02e = tostring(game:GetService("GuiService")
            .ErrorMessage)
                end);
                if eeae394d90 then
                    d21a1fa86();
                    pcall(function()
                        local a89aa97 = game:GetService("TeleportService");
                        local fd3a5f = pcall(function() a89aa97:TeleportToPlaceInstance(game.PlaceId, game.JobId, fbc10b8ef2)
                        end);
                        if not fd3a5f then
                            a89aa97:Teleport(game.PlaceId, fbc10b8ef2)
                        end
                    end)
                end
            end)
        end);
        task.spawn(function()
            local e3b8e076, e7b44589 = nil, 0;
            while true do
                task.wait(0.2);
                local a863d27d8 = d5185cd();
                if a863d27d8 then
                    if e3b8e076 and a863d27d8.Health < e3b8e076 - 1 then
                        local a0b144e1 = math.floor(e3b8e076 - a863d27d8.Health);
                        if d346b398.hitinfo then
                            pcall(function() e1260f("被打了，掉了 " .. tostring(a0b144e1) .. " 血", 3)
                            end)
                        end;
                        if d346b398.hitter and os.clock() - e7b44589 > 1 then
                            e7b44589 = os.clock();
                            pcall(function()
                                local d23743, adc503 = d5185cd();
                                if not adc503 then
                                    return
                                end;
                                local f66ea3, f25b910 = nil, 15;
                                for cb28837a, b464205 in ipairs(b5ec5fdc50:GetPlayers()) do
                                    if b464205 ~= fbc10b8ef2 and b464205.Character then
                                        local ddda2dc1ef = b464205.Character:FindFirstChild("HumanoidRootPart");
                                        if ddda2dc1ef then
                                            local ed2ce =(ddda2dc1ef.Position - adc503.Position).Magnitude;
                                            if ed2ce < f25b910 then
                                                f66ea3, f25b910 = ddda2dc1ef, ed2ce
                                            end
                                        end
                                    end
                                end;
                                if f66ea3 then
                                    f957b.CFrame = CFrame.lookAt(f957b.CFrame.Position, f66ea3.Position);
                                    local cd2cc7b = fbc10b8ef2.Character and fbc10b8ef2.Character:FindFirstChildOfClass("Tool");
                                    if cd2cc7b then
                                        cd2cc7b:Activate()
                                    end
                                end
                            end)
                        end
                    end;
                    e3b8e076 = a863d27d8.Health
                else
                    e3b8e076 = nil
                end
            end
        end);
        pcall(function() b7a65c();
            c111b0()
        end);
        task.spawn(function()
            local e926f0b = 0;
            pcall(function() game:GetService("RunService").RenderStepped:Connect(function() e926f0b = e926f0b + 1
                end)
            end);
            local ae526, d3a9602 = 0, 0;
            while true do
                task.wait(1);
                c5e21 = e926f0b;
                e926f0b = 0;
                if c6f3ae2a and c5e21 < 28 then
                    ae526 = ae526 + 1;
                    d3a9602 = 0
                elseif c5e21 > 48 then
                    d3a9602 = d3a9602 + 1;
                    ae526 = 0
                else
                    ae526, d3a9602 = 0, 0
                end;
                if ae526 >= 3 and not a6fe9158bf then
                    a6fe9158bf = true;
                    pcall(ae4535);
                    pcall(function() e1260f("帧率掉到 " .. tostring(c5e21) .. "，已只保留近处描边，功能全开没关", 5)
                    end)
                elseif d3a9602 >= 6 and a6fe9158bf then
                    a6fe9158bf = false;
                    pcall(caea16b95);
                    pcall(function() e1260f("帧率回来了，画质已调回标准", 4)
                    end)
                end;
                if df5293 > 0 and(os.clock() - df5293) > 45 then
                    f1836f13f = 0;
                    df5293 = 0
                end;
                if cf39c01c then
                    pcall(function()
                        local d532dfd = "?";
                        pcall(function() d532dfd = tostring(math.floor(game:GetService("Stats"):GetTotalMemoryUsageMb()))
                        end);
                        cf39c01c.Text = "NF | FPS " .. tostring(c5e21) .. " | 内存 " .. d532dfd .. "MB | 报错 " .. tostring(f1836f13f)
                    end)
                end
            end
        end);
        local b44e0 = nil;
        pcall(function() b44e0 = f3a7a:Tab({Title = "防检测", Icon = "shield", Locked = false})
        end);
        if b44e0 then
            pcall(function() b44e0:Toggle({Title = "操作随机抖动", Value = true, Callback = function(d97c9079) fb230 = d97c9079
                end});
                b44e0:Toggle({Title = "传送冷却（3 秒）", Value = true, Callback = function(ad8d09) e260dcb8 = ad8d09 and 3 or 0
                end});
                b44e0:Toggle({Title = "稳定模式（省性能防卡）", Value = true, Callback = function(c630a2) e87c7de1 = c630a2;
                    e1260f(c630a2 and "稳定模式已开，扫描降频，低配也顺" or "稳定模式已关，扫描拉满，性能好的机器用", 4)
                end});
                b44e0:Button({Title = "低配模式（只留描边）", Callback = function() pcall(ae4535);
                    e1260f("低配模式：已关闭多余描边，只留玩家描边", 4)
                end});
                b44e0:Toggle({Title = "帧率守护（低于28帧自动降画质）", Value = true, Callback = function(d11dfd9cdc) c6f3ae2a = d11dfd9cdc;
                    if not d11dfd9cdc then
                        a6fe9158bf = false;
                        pcall(caea16b95)
                    end
                end});
                b44e0:Toggle({Title = "性能监视（左下角显示FPS内存报错）", Value = true, Callback = function(b2c6bd) ca1375(b2c6bd)
                end});
                b44e0:Button({Title = "回到标准画质", Callback = function() a6fe9158bf = false;
                    pcall(caea16b95);
                    e1260f("已恢复标准画质", 3)
                end});
                b44e0:Button({Title = "隐藏界面名称", Callback = becb335});
                b44e0:Toggle({Title = "断线自动重连", Value = true, Callback = function(f9d76c) eeae394d90 = f9d76c
                end});
                b44e0:Toggle({Title = "反挂机微动（3~6 分钟）", Value = true, Callback = function(d6eb2714) d8b19 = d6eb2714
                end});
                b44e0:Toggle({Title = "掉线自动续做任务", Value = true, Callback = function(a23d4) e854332f9 = a23d4;
                    if a23d4 then
                        d21a1fa86()
                    end
                end});
                b44e0:Button({Title = "保存当前任务", Callback = d21a1fa86});
                b44e0:Button({Title = "隐藏自身名字", Callback = aea20d3166});
                b44e0:Button({Title = "现在微动一下", Callback = function() fa9a73 = os.clock() + math.random(180, 360);
                    cd50a04e79()
                end});
                b44e0:Button({Title = "安全模式（关掉高风险）", Callback = cd67114e2});
                b44e0:Paragraph({Title = "说明", Desc = "这里做的是行为层防护：随机抖动、传送冷却、界面改名、防挂机、掉线重连和续做任务，用来降低被游戏脚本和管理员判定异常的概率。客户端反作弊在执行器层，脚本没有权限，做不了绕过。", Image = "info",
                    ImageSize = 28})
            end)
        end;
        pcall(function() a75763ada:Paragraph({Title = "说明", Desc = "这页功能按这个游戏的玩法配的，只有本游戏的包才会出现；标准功能在其它页签，通用。", Image = "info", ImageSize = 28})
        end)
    end)
end;
function InstallWantedTab(f81a9, f7b677e2b)
    local e76b9 =(type(getgenv) == "function" and getgenv()) or _G;
    local f43ec = game:GetService("Players");
    local f7f0f5b3e5 = game:GetService("HttpService");
    local e8e271b61 = "https://xiaodaili.top/pycard/api/v1";
    local f5f33 = "";
    pcall(function() f5f33 = tostring(game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name)
    end);
    local function fbdc88(c97670, fa0fba1)
        local defab6ea8a = f7f0f5b3e5:JSONEncode(fa0fba1);
        local a7a8b, f6257bc = pcall(function()
            if type(syn) == "table" and syn.request then
                return syn.request({Url = c97670, Method = "POST", Headers = {["Content-Type"] = "application/json"}, Body = defab6ea8a}).Body
            end;
            if type(http) == "table" and http.request then
                return http.request({Url = c97670, Method = "POST", Headers = {["Content-Type"] = "application/json"}, Body = defab6ea8a}).Body
            end;
            if type(request) == "function" then
                return request({Url = c97670, Method = "POST", Headers = {["Content-Type"] = "application/json"}, Body = defab6ea8a}).Body
            end;
            return nil
        end);
        if a7a8b then
            return f6257bc
        end;
        return nil
    end;
    local function bdef6f3a(c64c6f7, a33e935) pcall(function()
            if type(c64c6f7.SetDesc) == "function" then
                c64c6f7:SetDesc(a33e935);
                return
            end;
            if type(c64c6f7.Set) == "function" then
                c64c6f7:Set({Desc = a33e935})
            end
        end)
    end;
    if not(tostring(game.PlaceId) == "14438406081" or string.find(tostring(f5f33), "通缉") or string.find(string.lower(tostring(f5f33)), "wanted")) then
        return
    end;
    local ba1b8 = f81a9:Tab({Title = "通缉", Icon = "star", Locked = false});
    ba1b8:Paragraph({Title = "当前游戏", Desc = tostring(f5f33 ~= "" and f5f33 or "未知") .. "  |  PlaceId " .. tostring(game.PlaceId), Image = "gamepad-2", ImageSize = 30}
        );
    local c2ed1 = ba1b8:Paragraph({Title = "服务器", Desc = "读取中...", Image = "users", ImageSize = 28});
    local d71e7 = ba1b8:Paragraph({Title = "同脚本在线", Desc = "点下面刷新", Image = "radar", ImageSize = 28});
    local b3934 = ba1b8:Paragraph({Title = "最新公告", Desc = "暂无", Image = "megaphone", ImageSize = 28});
    local function eea36e02bf()
        local a438fdde = 0;
        for dfeb82dd72, ee44c567e in ipairs(f43ec:GetPlayers()) do
            a438fdde = a438fdde + 1
        end;
        local ab74c0c5 = f43ec.LocalPlayer;
        local ef7bbe = ab74c0c5 and tostring(ab74c0c5.Name) or "?";
        bdef6f3a(c2ed1, "玩家 " .. tostring(a438fdde) .. " 人 | 我是 " .. ef7bbe);
        local e5aa7642d = fbdc88(e8e271b61 .. "/game/hb", {uid = tostring(ab74c0c5 and ab74c0c5.UserId or 0), name = ef7bbe, place = tostring(game.PlaceId),
            place_name = f5f33, ver = "nf"});
        if type(e5aa7642d) ~= "string" then
            bdef6f3a(d71e7, "上报失败，检查网络");
            return
        end;
        local fe192, be9fd = pcall(function()
            return f7f0f5b3e5:JSONDecode(e5aa7642d)
        end);
        if not fe192 or type(be9fd) ~= "table" then
            bdef6f3a(d71e7, "数据解析失败");
            return
        end;
        local d3f3c57cf = {};
        for ee13d0, dc1bcbd28 in ipairs(be9fd.peers or {}) do
            table.insert(d3f3c57cf, tostring(dc1bcbd28.name))
        end;
        bdef6f3a(d71e7, # d3f3c57cf > 0 and("共 " .. tostring(# d3f3c57cf) .. " 人：" .. table.concat(d3f3c57cf, "、")) or "当前只有你");
        local f5aed = "";
        for cfdc44990a, d55d4 in ipairs(be9fd.ann or {}) do
            f5aed = tostring(d55d4.text or "")
        end;
        bdef6f3a(b3934, f5aed ~= "" and f5aed or "暂无")
    end;
    ba1b8:Button({Title = "刷新服务器信息", Icon = "refresh-cw", Callback = function() eea36e02bf();
        e1260f("已刷新")
    end});
    ba1b8:Toggle({Title = "每 30 秒自动刷新", Default = true, Callback = function(d9a516) e76b9.__NF_WT_AUTO = d9a516
    end});
    ba1b8:Divider();
    ba1b8:Paragraph({Title = "开局兑换码", Desc = "WANTED 送开局资金 | DEVV 送开局资金 | UZI 送初始武器", Image = "gift", ImageSize = 28});
    ba1b8:Button({Title = "复制兑换码", Icon = "copy", Callback = function()
        local b2e223ac1 = pcall(function() setclipboard("WANTED DEVV UZI")
        end);
        e1260f(b2e223ac1 and "兑换码已复制，进游戏按顺序兑" or "复制失败")
    end});
    ba1b8:Paragraph({Title = "最快赚钱路线", Desc = "C4 炸小银行和 ATM → B先生卖赃 → 黑市买电锯 → 普通银行电梯口放 C4 → 拿三个黄金 → 码头买钻机 → B先生再卖 → 珠宝店放钻机 → 写字楼 → 回珠宝店收钻机 → 抽奖 → 回 B先生卖 → 循环",
        Image = "banknote", ImageSize = 28});
    ba1b8:Paragraph({Title = "四个阵营", Desc = "平民：不能被打 | 罪犯：犯罪升星，三星被通缉 | 警察：抓人拿赏金，每 8 分钟发工资 | 辛迪加：帮派互殴，警察照样能抓", Image = "shield", ImageSize = 28});
    ba1b8:Paragraph({Title = "钻机提醒", Desc = "钻机放好后按下面计时，到点会弹通知，别白等", Image = "timer", ImageSize = 28});
    local f21f566579 = ba1b8:Paragraph({Title = "计时器", Desc = "未启动", Image = "timer", ImageSize = 28});
    local function d59daea5(b9f8a, b605ec72) e76b9.__NF_WT_TIMER = b605ec72 .. tostring(math.random(1, 999));
        local db423c = e76b9.__NF_WT_TIMER;
        task.spawn(function()
            local d5400 = b9f8a;
            while d5400 > 0 and e76b9.__NF_WT_TIMER == db423c do
                bdef6f3a(f21f566579, b605ec72 .. " 剩 " .. string.format("%d:%02d", math.floor(d5400 / 60), d5400 % 60));
                task.wait(1);
                d5400 = d5400 - 1
            end;
            if e76b9.__NF_WT_TIMER == db423c then
                e76b9.__NF_WT_TIMER = nil;
                bdef6f3a(f21f566579, b605ec72 .. " 到点");
                e1260f(b605ec72 .. " 到点了", 8)
            end
        end)
    end;
    ba1b8:Button({Title = "开始钻机计时 3 分钟", Icon = "timer", Callback = function() d59daea5(180, "钻机")
    end});
    ba1b8:Button({Title = "开始警察工资计时 8 分钟", Icon = "banknote", Callback = function() d59daea5(480, "发工资")
    end});
    ba1b8:Button({Title = "停止计时", Icon = "square", Callback = function() e76b9.__NF_WT_TIMER = nil;
        bdef6f3a(f21f566579, "已停止")
    end});
    ba1b8:Divider();
    ba1b8:Button({Title = "复制本服链接（发给队友）", Icon = "link", Callback = function()
        local d389b8 = pcall(function() setclipboard("https://www.roblox.com/games/" .. tostring(game.PlaceId))
        end);
        e1260f(d389b8 and "链接已复制" or "复制失败")
    end});
    ba1b8:Button({Title = "性能优化", Icon = "zap", Callback = function() pcall(function()
            local c43d41fac9 = game:GetService("Lighting");
            c43d41fac9.GlobalShadows = false;
            local fe9147 = settings();
            fe9147.Rendering.QualityLevel = Enum.QualityLevel.Level01;
            fe9147.Rendering.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Level01
        end);
        e1260f("已切低画质")
    end});
    ba1b8:Button({Title = "恢复默认画质", Icon = "rotate-ccw", Callback = function() pcall(function()
            local df63def067 = game:GetService("Lighting");
            df63def067.GlobalShadows = true;
            local e4e720 = settings();
            e4e720.Rendering.QualityLevel = Enum.QualityLevel.Level07
        end);
        e1260f("已恢复")
    end});
    ba1b8:Paragraph({Title = "说明", Desc = "进通缉自动切到本脚本，侧栏最后一个标签就是它。换到别的服务器还是这套，换到别的游戏会自动切对应脚本", Image = "info", ImageSize = 26});
    ba1b8:Divider();
    ba1b8:Button({Title = "列出玩家与阵营", Icon = "user", Callback = function()
        local d93104773 = e0fabd6db.Character;
        local ba16bd84df = d93104773 and d93104773:FindFirstChild("HumanoidRootPart");
        local b9cbbe = {};
        for ba4d1, a4c3d2 in ipairs(b5ec5fdc50:GetPlayers()) do
            local a5f100d = "-";
            pcall(function() a5f100d = tostring(a4c3d2.Team and a4c3d2.Team.Name or "-")
            end);
            local a526f = - 1;
            local fbc78 = a4c3d2.Character and a4c3d2.Character:FindFirstChild("HumanoidRootPart");
            if ba16bd84df and fbc78 then
                a526f = math.floor((fbc78.Position - ba16bd84df.Position).Magnitude)
            end;
            b9cbbe[# b9cbbe + 1] =(a4c3d2 == e0fabd6db and "[我] " or "") .. a4c3d2.Name .. "｜" .. a5f100d .. "｜" .. a526f .. "米"
        end;
        e1260f(table.concat(b9cbbe, "\n"), 9)
    end});
    ba1b8:Button({Title = "传送到最近通缉玩家", Icon = "crosshairs", Callback = function()
        local f38e9e = e0fabd6db.Character;
        local e795cede8 = f38e9e and f38e9e:FindFirstChild("HumanoidRootPart");
        if not e795cede8 then
            return
        end;
        local ec998adee, b7d440fdf = nil, math.huge;
        for e1f7b, dc3c8 in ipairs(b5ec5fdc50:GetPlayers()) do
            if dc3c8 ~= e0fabd6db and dc3c8.Character then
                local e591066 = 0;
                pcall(function() e591066 = tonumber(dc3c8:GetAttribute("WantedLevel") or dc3c8:GetAttribute("Wanted") or 0) or 0
                end);
                local e8342 = dc3c8.Character:FindFirstChild("HumanoidRootPart");
                if e591066 > 0 and e8342 then
                    local f46c5ad5 =(e8342.Position - e795cede8.Position).Magnitude;
                    if f46c5ad5 < b7d440fdf then
                        ec998adee, b7d440fdf = e8342, f46c5ad5
                    end
                end
            end
        end;
        if ec998adee then
            if tick() -(e76b9.__NF_WT_CD or 0) < 0.6 then
                return
            end;
            e76b9.__NF_WT_CD = tick();
            e795cede8.CFrame = ec998adee.CFrame + Vector3.new(0, 4, 0);
            e1260f("已到最近通缉玩家 " .. math.floor(b7d440fdf) .. " 米", 4)
        else
            e1260f("当前没人被通缉", 4)
        end
    end});
    ba1b8:Button({Title = "传送到最近警察", Icon = "shield", Callback = function()
        local ee86801 = e0fabd6db.Character;
        local e6e0da936a = ee86801 and ee86801:FindFirstChild("HumanoidRootPart");
        if not e6e0da936a then
            return
        end;
        local d11ed4e, cb4e5 = nil, math.huge;
        for f6b269, c4f4b32eb in ipairs(b5ec5fdc50:GetPlayers()) do
            if c4f4b32eb ~= e0fabd6db and c4f4b32eb.Character then
                local f6c7d6bc2 = "";
                pcall(function() f6c7d6bc2 = string.lower(tostring(c4f4b32eb.Team and c4f4b32eb.Team.Name or ""))
                end);
                if string.find(f6c7d6bc2, "police") or string.find(f6c7d6bc2, "cop") or string.find(f6c7d6bc2, "sheriff") then
                    local d0f3583 = c4f4b32eb.Character:FindFirstChild("HumanoidRootPart");
                    if d0f3583 then
                        local b860b637c =(d0f3583.Position - e6e0da936a.Position).Magnitude;
                        if b860b637c < cb4e5 then
                            d11ed4e, cb4e5 = d0f3583, b860b637c
                        end
                    end
                end
            end
        end;
        if d11ed4e then
            if tick() -(e76b9.__NF_WT_CD or 0) < 0.6 then
                return
            end;
            e76b9.__NF_WT_CD = tick();
            e6e0da936a.CFrame = d11ed4e.CFrame + Vector3.new(0, 4, 0);
            e1260f("已到最近警察 " .. math.floor(cb4e5) .. " 米", 4)
        else
            e1260f("本局没找到警察队", 4)
        end
    end});
    ba1b8:Button({Title = "记录当前点到点A", Icon = "tag", Callback = function()
        local f7f03 = e0fabd6db.Character;
        local c54f16c = f7f03 and f7f03:FindFirstChild("HumanoidRootPart");
        if c54f16c then
            e76b9.__NF_WT_A = c54f16c.CFrame;
            e1260f("已记录点A", 3)
        end
    end});
    ba1b8:Button({Title = "回到点A", Icon = "rotate-ccw", Callback = function()
        local aca4200e = e0fabd6db.Character;
        local dbd6330 = aca4200e and aca4200e:FindFirstChild("HumanoidRootPart");
        if dbd6330 and e76b9.__NF_WT_A then
            dbd6330.CFrame = e76b9.__NF_WT_A;
            e1260f("已回点A", 3)
        else
            e1260f("还没记录点A", 3)
        end
    end});
    ba1b8:Button({Title = "下面这三项是通用增强", Icon = "sparkles", Callback = function() e1260f("往下滑：视野、移动、重生", 3)
    end});
    ba1b8:Slider({Title = "视距 FOV", Value = {Min = 70, Max = 120, Default = 70}, Step = 1, Callback = function(ef2a85) pcall(function() workspace.CurrentCamera.FieldOfView = ef2a85
        end)
    end});
    ba1b8:Slider({Title = "亮度", Value = {Min = 0, Max = 3, Default = 1}, Step = 0.1, Callback = function(f4cf7) pcall(function() game:GetService("Lighting").Brightness = f4cf7
        end)
    end});
    ba1b8:Toggle({Title = "穿墙", Default = false, Callback = function(bdfece)
        if bdfece then
            startNoclip()
        else
            stopNoclip()
        end
    end});
    ba1b8:Toggle({Title = "飞行", Default = false, Callback = function(c8386f1)
        if c8386f1 then
            startPlayerFly()
        else
            stopPlayerFly()
        end
    end});
    ba1b8:Toggle({Title = "自动重生", Default = false, Callback = function(b1aa02b4) e76b9.__NF_WT_RESPAWN = b1aa02b4;
        if b1aa02b4 and not e76b9.__NF_WT_RESPAWN_LOOP then
            e76b9.__NF_WT_RESPAWN_LOOP = true;
            task.spawn(function()
                while e76b9.__NF_WT_RESPAWN_LOOP do
                    task.wait(1);
                    if e76b9.__NF_WT_RESPAWN then
                        local a3791, c4eac5d = pcall(function()
                            local ee650ba077 = e0fabd6db.Character;
                            return ee650ba077 and ee650ba077:FindFirstChildOfClass("Humanoid")
                        end);
                        if not c4eac5d or c4eac5d.Health <= 0 then
                            pcall(function() e0fabd6db:LoadCharacter()
                            end)
                        end
                    end
                end
            end)
        end
    end});
    e76b9.__NF_WT_AUTO = true;
    e76b9.__NF_WT_LOOP = true;
    task.spawn(function()
        while e76b9.__NF_WT_LOOP do
            if e76b9.__NF_WT_AUTO then
                pcall(eea36e02bf)
            end;
            task.wait(30)
        end
    end);
    eea36e02bf()
end;
;
;
local e95b8f;
do
    local e201de3 = game:GetService("Players");
    local ff50cbc351 = game:GetService("HttpService");
    local b1411b4e = "https://xiaodaili.top/pycard/api/v1";
    local fd7616e = tostring(game.PlaceId);
    local d7762e8 = "";
    pcall(function() d7762e8 = tostring(game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name)
    end);
    local function c527e9569b(ece4e1fd, a0a90)
        local ee7ca6 = ff50cbc351:JSONEncode(a0a90);
        local abfdf7b548, ab2525d6a = pcall(function()
            if type(syn) == "table" and syn.request then
                return syn.request({Url = ece4e1fd, Method = "POST", Headers = {["Content-Type"] = "application/json"}, Body = ee7ca6}).Body
            end;
            if type(http) == "table" and http.request then
                return http.request({Url = ece4e1fd, Method = "POST", Headers = {["Content-Type"] = "application/json"}, Body = ee7ca6}).Body
            end;
            if type(request) == "function" then
                return request({Url = ece4e1fd, Method = "POST", Headers = {["Content-Type"] = "application/json"}, Body = ee7ca6}).Body
            end;
            return nil
        end);
        if abfdf7b548 and type(ab2525d6a) == "string" then
            return ab2525d6a
        end;
        return nil
    end;
    e95b8f = {};
    e95b8f.place = fd7616e;
    e95b8f.placeName = d7762e8;
    e95b8f.post = c527e9569b;
    e95b8f.route = function()
        local e6c9fba5 =(type(getgenv) == "function" and getgenv()) or _G;
        if e6c9fba5.__NFROUTED then
            return false
        end;
        local ab9e3003a = c527e9569b(b1411b4e .. "/game/resolve", {place = fd7616e, name = d7762e8});
        if not ab9e3003a then
            return false
        end;
        local dcd3c, e091c = pcall(function()
            return ff50cbc351:JSONDecode(ab9e3003a)
        end);
        if not dcd3c or type(e091c) ~= "table" then
            return false
        end;
        local da1752 = tostring(e091c.script or "nf");
        if da1752 == "nf" or da1752 == "nf_merged" or da1752 == "" then
            return false
        end;
        local e05e59 = tostring(e6c9fba5.NF_KEY or "");
        local a567a444 = "";
        pcall(function()
            if type(gethwid) == "function" then
                a567a444 = tostring(gethwid())
            end
        end);
        if a567a444 == "" or a567a444 == "nil" then
            pcall(function() a567a444 = tostring(game:GetService("RbxAnalyticsService"):GetClientId())
            end)
        end;
        local b3ff230e;
        if e05e59 ~= "" then
            b3ff230e = b1411b4e .. "/script?key=" .. e05e59 .. "&hwid=" .. a567a444 .. "&script=" .. da1752
        else
            return false
        end;
        local ea9279745, b1384b8f58 = pcall(function()
            return game:HttpGet(b3ff230e)
        end);
        if not ea9279745 or type(b1384b8f58) ~= "string" or # b1384b8f58 < 100 then
            return false
        end;
        e6c9fba5.__NFROUTED = da1752;
        local ede76960d9 = loadstring(b1384b8f58);
        if not ede76960d9 then
            e6c9fba5.__NFROUTED = nil;
            return false
        end;
        pcall(ede76960d9);
        return true
    end;
    e95b8f.loop = function()
        local b89f949 = e201de3.LocalPlayer;
        if not b89f949 then
            return
        end;
        local bfcd1c = Instance.new("ScreenGui");
        bfcd1c.Name = "NFGameHub";
        bfcd1c.ResetOnSpawn = false;
        bfcd1c.IgnoreGuiInset = true;
        bfcd1c.DisplayOrder = 20;
        local c9e8f0680f = pcall(function() bfcd1c.Parent =(type(gethui) == "function" and gethui()) or game:GetService("CoreGui")
        end);
        if not c9e8f0680f then
            pcall(function() bfcd1c.Parent = b89f949:WaitForChild("PlayerGui")
            end)
        end;
        local e30c7 = Instance.new("Frame");
        e30c7.Parent = bfcd1c;
        e30c7.Size = UDim2.new(0, 152, 0, 26);
        e30c7.Position = UDim2.new(1, - 160, 0, 8);
        e30c7.ClipsDescendants = true;
        e30c7.BackgroundColor3 = Color3.fromRGB(11, 20, 33);
        e30c7.BackgroundTransparency = 0.18;
        e30c7.Visible = false;
        e30c7.BorderSizePixel = 0;
        local f1b0b = Instance.new("UICorner");
        f1b0b.CornerRadius = UDim.new(0, 8);
        f1b0b.Parent = e30c7;
        local a553cd51e = Instance.new("UIStroke");
        a553cd51e.Color = Color3.fromRGB(42, 63, 95);
        a553cd51e.Parent = e30c7;
        local c175d90a = Instance.new("TextLabel");
        c175d90a.Parent = e30c7;
        c175d90a.BackgroundTransparency = 1;
        c175d90a.Size = UDim2.new(1, - 30, 0, 22);
        c175d90a.Position = UDim2.new(0, 8, 0, 0);
        c175d90a.TextXAlignment = Enum.TextXAlignment.Left;
        c175d90a.Font = Enum.Font.GothamMedium;
        c175d90a.TextSize = 11;
        c175d90a.TextColor3 = Color3.fromRGB(116, 229, 244);
        c175d90a.Text = "同脚本在线 0";
        local e7e2ca = Instance.new("TextLabel");
        e7e2ca.Parent = e30c7;
        e7e2ca.BackgroundTransparency = 1;
        e7e2ca.Size = UDim2.new(1, - 16, 1, - 34);
        e7e2ca.Position = UDim2.new(0, 8, 0, 26);
        e7e2ca.TextXAlignment = Enum.TextXAlignment.Left;
        e7e2ca.TextYAlignment = Enum.TextYAlignment.Top;
        e7e2ca.Font = Enum.Font.Gotham;
        e7e2ca.TextSize = 11;
        e7e2ca.Visible = false;
        e7e2ca.TextWrapped = true;
        e7e2ca.TextColor3 = Color3.fromRGB(230, 240, 250);
        e7e2ca.Text = "正在连接";
        local f9e0f = Instance.new("TextButton");
        f9e0f.Parent = e30c7;
        f9e0f.Size = UDim2.new(0, 22, 0, 26);
        f9e0f.Position = UDim2.new(1, - 22, 0, 0);
        f9e0f.BackgroundTransparency = 1;
        f9e0f.Text = "×";
        f9e0f.AutoButtonColor = false;
        f9e0f.Font = Enum.Font.GothamBold;
        f9e0f.TextSize = 14;
        f9e0f.TextColor3 = Color3.fromRGB(150, 172, 195);
        f9e0f.MouseButton1Click:Connect(function() e30c7.Visible = false;
            pcall(function()
                local a64398ca6 = e6eae92().__NF_PANEL_TG;
                if type(a64398ca6) == "table" and type(a64398ca6.Set) == "function" then
                    a64398ca6:Set(false)
                end
            end)
        end);
        local f17096d68, c43e89b, a24e4 = false, nil, nil;
        e30c7.InputBegan:Connect(function(d86ac83cb)
            if d86ac83cb.UserInputType == Enum.UserInputType.MouseButton1 or d86ac83cb.UserInputType == Enum.UserInputType.Touch then
                f17096d68, c43e89b, a24e4 = true, d86ac83cb.Position, e30c7.Position
            end
        end);
        e30c7.InputChanged:Connect(function(b8d76d6)
            if f17096d68 and(b8d76d6.UserInputType == Enum.UserInputType.MouseMovement or b8d76d6.UserInputType == Enum.UserInputType.Touch) then
                local e85c1 = b8d76d6.Position - c43e89b;
                e30c7.Position = UDim2.new(a24e4.X.Scale, a24e4.X.Offset + e85c1.X, a24e4.Y.Scale, a24e4.Y.Offset + e85c1.Y)
            end
        end);
        e30c7.InputEnded:Connect(function(d75ae15)
            if d75ae15.UserInputType == Enum.UserInputType.MouseButton1 or d75ae15.UserInputType == Enum.UserInputType.Touch then
                f17096d68 = false
            end
        end);
        c175d90a.InputBegan:Connect(function(e08ae48)
            if e08ae48.UserInputType == Enum.UserInputType.MouseButton1 or e08ae48.UserInputType == Enum.UserInputType.Touch then
                e7e2ca.Visible = not e7e2ca.Visible;
                e30c7.Size = e7e2ca.Visible and UDim2.new(0, 152, 0, 118) or UDim2.new(0, 152, 0, 26)
            end
        end);
        e6eae92().__NF_PANEL = e30c7;
        local ac513a = tostring(b89f949.UserId);
        local a41dca3507 = b89f949.DisplayName or b89f949.Name;
        task.spawn(function()
            local bf1eb9940 = "";
            while bfcd1c.Parent and e6eae92().__NFMERGED do
                local baed18bc9f = c527e9569b(b1411b4e .. "/game/hb", {uid = ac513a, name = a41dca3507, place = fd7616e, place_name = d7762e8, ver = "nf"});
                if baed18bc9f then
                    local f6478121, abbfb = pcall(function()
                        return ff50cbc351:JSONDecode(baed18bc9f)
                    end);
                    if f6478121 and type(abbfb) == "table" then
                        if abbfb.ban then
                            c175d90a.Text = "你已被封禁";
                            e7e2ca.Text = "脚本功能已停用\n联系管理员处理";
                            for b2d0f, c10fc5973e in ipairs(abbfb.cmds or {}) do
                                if c10fc5973e.action == "ban" then
                                    pcall(function() c527e9569b(b1411b4e .. "/game/rep", {res = {{id = c10fc5973e.id, ok = 1, msg = "封禁已生效，提示已显示"}}, place = fd7616e}
                                        )
                                    end)
                                end
                            end
                        else
                            local e6ee3ffb0f = {};
                            for b0b8a7a4d, d3570183c in ipairs(abbfb.peers or {}) do
                                e6ee3ffb0f[# e6ee3ffb0f + 1] = "· " .. tostring(d3570183c.name or "") .. "  " .. tostring(d3570183c.place_name or "")
                            end;
                            c175d90a.Text = "同脚本在线 " .. tostring(# e6ee3ffb0f + 1);
                            e7e2ca.Text = # e6ee3ffb0f > 0 and table.concat(e6ee3ffb0f, "\n") or "本服只有你一个";
                            for dd6266d9, abe561 in ipairs(abbfb.cmds or {}) do
                                if abe561.action == "kick" then
                                    c175d90a.Text = "你已被踢出";
                                    e7e2ca.Text = tostring(abe561.text or "管理员操作");
                                    pcall(function() e1260f("你已被管理员踢出服务器", 8)
                                    end);
                                    pcall(function() c527e9569b(b1411b4e .. "/game/rep", {res = {{id = abe561.id, ok = 1, msg = "面板已关闭，提示已发"}}, place = fd7616e}
                                        )
                                    end);
                                    bfcd1c.Enabled = false;
                                    return
                                end
                            end;
                            for b884c8, f85223316c in ipairs(abbfb.ann or {}) do
                                local fe19b40b4f = tostring(f85223316c.text or "");
                                if fe19b40b4f ~= "" and fe19b40b4f ~= bf1eb9940 then
                                    bf1eb9940 = fe19b40b4f;
                                    pcall(function() e1260f("[公告] " .. fe19b40b4f, 8)
                                    end);
                                    pcall(function() c527e9569b(b1411b4e .. "/game/rep", {ann = {f85223316c.id}, uid = ac513a})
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
cbf80cdfb1 = function()
    local ff0f7fd6e0 =(type(getgenv) == "function" and getgenv()) or _G;
    if ff0f7fd6e0.__NFMERGED then
        e1260f("脚本已经在运行了");
        return
    end;
    ff0f7fd6e0.__NFMERGED = true;
    local d2ab34d9a = tostring((ce408912f5 and ce408912f5.SCRIPT_NAME) or "");
    local db47dccd =(d2ab34d9a == "nf_sa") or(tostring(game.PlaceId) == "104841616983113");
    local c64b5f7 =(d2ab34d9a == "nf_wt") or(tostring(game.PlaceId) == "14438406081");
    if not f5be6f8323(d2ab34d9a) then
        a4dd1543(d2ab34d9a);
        return
    end;
    local a4896 = nil;
    pcall(function()
        local a2716483b = Instance.new("ScreenGui");
        a2716483b.Name = "NFLoadSplash";
        a2716483b.IgnoreGuiInset = true;
        a2716483b.ResetOnSpawn = false;
        local aec8f8 = Instance.new("Frame");
        aec8f8.Size = UDim2.new(0, 210, 0, 34);
        aec8f8.Position = UDim2.new(1, - 226, 1, - 50);
        aec8f8.BackgroundColor3 = Color3.fromRGB(11, 20, 33);
        aec8f8.BackgroundTransparency = 0.15;
        aec8f8.BorderSizePixel = 0;
        local d5256a8eb8 = Instance.new("UICorner");
        d5256a8eb8.CornerRadius = UDim.new(0, 8);
        d5256a8eb8.Parent = aec8f8;
        local a36aaaa = Instance.new("TextLabel");
        a36aaaa.Size = UDim2.new(1, - 16, 1, 0);
        a36aaaa.Position = UDim2.new(0, 8, 0, 0);
        a36aaaa.BackgroundTransparency = 1;
        a36aaaa.TextColor3 = Color3.fromRGB(116, 229, 244);
        a36aaaa.Font = Enum.Font.GothamBold;
        a36aaaa.TextSize = 14;
        a36aaaa.TextXAlignment = Enum.TextXAlignment.Left;
        a36aaaa.Text = "NF 正在加载…";
        a36aaaa.Parent = aec8f8;
        aec8f8.Parent = a2716483b;
        local f8f0e1f0 = nil;
        pcall(function()
            if type(gethui) == "function" then
                f8f0e1f0 = gethui()
            end
        end);
        a2716483b.Parent = f8f0e1f0 or game:GetService("CoreGui");
        a4896 = a2716483b
    end);
    local bfe6cd1 = game:GetService("Players").LocalPlayer;
    if bfe6cd1 then
        local ca7a8b = string.lower(tostring(bfe6cd1.Name or ""));
        local e0066da2a = "";
        pcall(function()
            if type(gethwid) == "function" then
                e0066da2a = tostring(gethwid())
            end
        end);
    end;
    local d29a6c6, aa7a2fcecd = false, nil;
    local d9aac4ef = "NF/cache/windui.lua";
    local f4c3be1 = nil;
    pcall(function()
        if isfile and isfile(d9aac4ef) and readfile then
            local b3d5e8571, b1892812 = pcall(readfile, d9aac4ef);
            if b3d5e8571 and type(b1892812) == "string" and # b1892812 > 20000 then
                f4c3be1 = b1892812
            end
        end
    end);
    if not f4c3be1 then
        local e14675, dc9bb9d5 = {}, {};
        for e9d9f85 = 1, 4 do
            task.spawn(function()
                local e466d5, aaa8ca24 = pcall(function()
                    return game:HttpGet("https://xiaodaili.top/nfapi/lib/windui_p" .. tostring(e9d9f85) .. ".lua", true)
                end);
                if e466d5 and type(aaa8ca24) == "string" and # aaa8ca24 > 1000 then
                    e14675[e9d9f85] = aaa8ca24
                end;
                dc9bb9d5[e9d9f85] = true
            end)
        end;
        local e160c7 = os.clock();
        while os.clock() - e160c7 < 22 do
            local cc740ff5ed = true;
            for d790c8d204 = 1, 4 do
                if not dc9bb9d5[d790c8d204] then
                    cc740ff5ed = false
                end
            end;
            if cc740ff5ed then
                break
            end;
            task.wait(0.04)
        end;
        local ebd099 = true;
        for fccc3d90c9 = 1, 4 do
            if type(e14675[fccc3d90c9]) ~= "string" then
                ebd099 = false
            end
        end;
        if ebd099 then
            f4c3be1 = e14675[1] .. e14675[2] .. e14675[3] .. e14675[4]
        end;
        if not f4c3be1 then
            local eb6b066, d0624 = pcall(function()
                return game:HttpGet(c36a78d8[1], true)
            end);
            if eb6b066 and type(d0624) == "string" and # d0624 > 20000 then
                f4c3be1 = d0624
            end
        end;
        if f4c3be1 then
            pcall(function()
                if writefile then
                    if isfolder and not isfolder("NF/cache") then
                        makefolder("NF/cache")
                    end;
                    writefile(d9aac4ef, f4c3be1)
                end
            end)
        end
    end;
    if type(f4c3be1) == "string" and # f4c3be1 > 20000 then
        local c7b49, d67882b = pcall(function()
            return loadstring(f4c3be1)()
        end);
        if c7b49 and type(d67882b) == "table" then
            d29a6c6, aa7a2fcecd = true, d67882b;
            f1576c625 = "local-cache"
        end
    end;
    if not d29a6c6 then
        for ad695, e4e96 in ipairs(c36a78d8) do
            local b14a2640, ead34402 = pcall(function()
                return game:HttpGet(e4e96, true)
            end);
            if b14a2640 and type(ead34402) == "string" and # ead34402 > 20000 then
                local f27344b2, ce847 = pcall(function()
                    return loadstring(ead34402)()
                end);
                if f27344b2 and type(ce847) == "table" then
                    d29a6c6, aa7a2fcecd = true, ce847;
                    f1576c625 = e4e96;
                    break
                end
            end
        end
    end;
    if not d29a6c6 or type(aa7a2fcecd) ~= "table" then
        ff0f7fd6e0.__NFMERGED = false;
        e1260f("界面库加载失败，检查网络后重新执行");
        return
    end;
    local f0bffbc3;
    local c392f2d3 = {e612101b6, e0fabd6db:WaitForChild("PlayerGui")};
    pcall(function()
        if type(gethui) == "function" then
            local bbeed45 = gethui();
            if typeof(bbeed45) == "Instance" and bbeed45 ~= e612101b6 and bbeed45 ~= e0fabd6db:WaitForChild("PlayerGui") then
                table.insert(c392f2d3, bbeed45)
            end
        end
    end);
    local ed542 = {};
    for f86bdd, f84d751de2 in ipairs(c392f2d3) do
        table.insert(ed542, e659c65e0(f84d751de2))
    end;
    local e56a68a9, bd2a3ac7 = pcall(function() f0bffbc3 = aa7a2fcecd:CreateWindow({Title = a22e1a0a6, Icon = "zap", IconTransparency = 0.5, IconThemed = true,
        Author = db902462, Folder = "NF", Size = UDim2.fromOffset(660, 480), Transparent = true, Theme = "Dark", User = {Enabled = false, Callback = function()
        end, Anonymous = false}, SideBarWidth = 200, ScrollBarEnabled = true, Background =(a6b5c ~= "" and a6b5c) or bd604[math.random(1, # bd604)],
            BackgroundImageTransparency =(function()
            local f64d40 = workspace.CurrentCamera;
            local e72e4bc4de = f64d40 and f64d40.ViewportSize and f64d40.ViewportSize.X or 1920;
            if e72e4bc4de > 0 and e72e4bc4de < 900 then
                return 0.94
            end;
            return 0.72
        end)()})
    end);
    if not e56a68a9 or not f0bffbc3 then
        ff0f7fd6e0.__NFMERGED = false;
        pcall(function()
            if a4896 then
                a4896:Destroy()
            end
        end);
        e1260f("窗口创建失败: " .. tostring(bd2a3ac7));
        return
    end;
    pcall(function()
        if a4896 then
            a4896:Destroy()
        end;
        a4896 = nil
    end);
    local f776aa96b4 = {};
    for d303c5, a28fc in ipairs(c392f2d3) do
        for cd9d048a6b, a1e9db3 in ipairs(b700b(a28fc, ed542[d303c5])) do
            table.insert(f776aa96b4, a1e9db3)
        end
    end;
    if typeof(f0bffbc3) == "Instance" then
        table.insert(f776aa96b4, f0bffbc3)
    end;
    for f72040c, a5718fd44 in ipairs(f776aa96b4) do
        cbcd4(a5718fd44)
    end;
    local ae23dc94f, d576f2 = pcall(function() e7a26b9c6b(f0bffbc3, aa7a2fcecd)
    end);
    if not ae23dc94f then
        e1260f("主功能加载异常: " .. tostring(d576f2), 8)
    end;
    pcall(function() d811a421(f0bffbc3, aa7a2fcecd)
    end);
    if db47dccd then
        pcall(function() cf4f7(f0bffbc3, aa7a2fcecd)
        end);
        pcall(function() InstallSATab(f0bffbc3, aa7a2fcecd)
        end)
    end;
    pcall(function() InstallGameKit(f0bffbc3, aa7a2fcecd)
    end);
    if c64b5f7 then
        pcall(function() InstallWantedTab(f0bffbc3, aa7a2fcecd)
        end)
    end;
    ;
    e1260f(caa96 or "NF 已就绪");
    task.spawn(function()
        if type(cd78895d) == "table" and # cd78895d > 0 then
            task.wait(1.2);
            for cc6c9f9, bedbf in ipairs(cd78895d) do
                pcall(function() e1260f("本定制专属功能：" .. tostring(bedbf), 6)
                end);
                task.wait(0.9)
            end
        end
    end);
    task.spawn(function() pcall(function()
            local c546978030 = nfnGet("https://xiaodaili.top/nfapi/api/v1/update");
            local a7c67f = game:GetService("HttpService"):JSONDecode(c546978030);
            if not(a7c67f and a7c67f.ver and a7c67f.items) then
                return
            end;
            local b4aeac67 = "";
            if type(isfile) == "function" and isfile("NF/ver.txt") then
                pcall(function() b4aeac67 = tostring(readfile("NF/ver.txt"))
                end)
            end;
            if b4aeac67 == tostring(a7c67f.ver) then
                return
            end;
            local b6ae0 = {};
            for ef765d7 = 1, math.min(# a7c67f.items, 8) do
                b6ae0[# b6ae0 + 1] = ef765d7 .. ". " .. tostring(a7c67f.items[ef765d7])
            end;
            e1260f("NF 本次更新内容：" .. table.concat(b6ae0, "   "), 14);
            if type(writefile) == "function" then
                pcall(function() writefile("NF/ver.txt", tostring(a7c67f.ver))
                end)
            end
        end)
    end);
    if ff0f7fd6e0.__NF_XA_AUTO then
        task.defer(function()
            local f63bc05d = ff0f7fd6e0.__NF_XA_LAUNCH;
            if type(f63bc05d) == "function" then
                f63bc05d()
            end
        end)
    end
end;
task.spawn(function() cbf80cdfb1()
end);
task.spawn(function() task.wait(5);
    pcall(function()
        if e95b8f and e95b8f.loop and e6eae92().__NFMERGED and not e6eae92().__NFHUB then
            e6eae92().__NFHUB = true;
            e95b8f.loop()
        end
    end)
end)
