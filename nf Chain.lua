local a3ac5d63c5 = game:GetService("Players");
local f464e8603 = game:GetService("RunService");
local af92639c = game:GetService("UserInputService");
local ab2d9922 = game:GetService("HttpService");
local ffa9ae = game:GetService("StarterGui");
local d11ba4599d = game:GetService("TweenService");
local c0bf81 = a3ac5d63c5.LocalPlayer;
if not c0bf81 then
    local d16340ee = os.clock();
    while not c0bf81 and os.clock() - d16340ee < 12 do
        task.wait(0.2);
        c0bf81 = a3ac5d63c5.LocalPlayer
    end;
    if not c0bf81 then
        c0bf81 = a3ac5d63c5:GetPlayers()[1]
    end
end;
if not c0bf81 then
    warn("NF: 还没拿到玩家角色，请等进到游戏里再执行一次");
    return
end;
local a253409615 = {accent = Color3.fromRGB(116, 229, 244), accent2 = Color3.fromRGB(105, 168, 240), bg = Color3.fromRGB(11, 20, 33), panel = Color3.fromRGB(19,
    33, 53), line = Color3.fromRGB(58, 76, 96), text = Color3.fromRGB(238, 244, 250), sub = Color3.fromRGB(158, 173, 190), ok = Color3.fromRGB(90, 230, 179), bad = Color3.fromRGB(255,
    95, 120)};
local a850e = {SCRIPT_NAME = "nf_chain"};
local aa862b12 = {};
pcall(function()
    if type(getgenv) == "function" then
        local a7caccde6 = getgenv();
        if type(a7caccde6) == "table" and type(a7caccde6.NF_BRAND) == "table" then
            aa862b12 = a7caccde6.NF_BRAND
        end
    end
end);
if type(aa862b12) ~= "table" or next(aa862b12) == nil then
    aa862b12 =(type(_G.NF_BRAND) == "table") and _G.NF_BRAND or {}
end;
local function c895ab()
    if type(getgenv) == "function" then
        local b5b4109ea, a207c959 = pcall(getgenv);
        if b5b4109ea and type(a207c959) == "table" then
            return a207c959
        end
    end;
    return _G
end;
function nfnGet(f258f3aa7)
    local a40f362f9, c0c83 = pcall(function()
        return game:HttpGet(f258f3aa7, true)
    end);
    if a40f362f9 and type(c0c83) == "string" and # c0c83 > 64 and not string.find(c0c83, "404: Not Found", 1, true) and not string.find(c0c83, "Not Found", 1,
        true) then
        return c0c83
    end;
    pcall(function()
        if type(notify) == "function" then
            notify("这个附加模块的源站已下线，已跳过（不影响主界面）", 5)
        end
    end);
    return "return function() end"
end;
local bd6960 = {nf_sa = {ids = {"104841616983113"}, names = {"aurelio", "圣奥里"}}, nf_sd = {ids = {"136020512003847"}, names = {"san diego"}}, nf_war = {ids = {
    "4639625707"}, names = {"oil warfare"}}, nf_vio = {ids = {"93978595733734"}, names = {"violence district"}}, nf_gb = {ids = {"126884695634066", "97598239454123"}
    , names = {"grow a garden", "花园"}}, nf_cs = {ids = {"301549746", "114234929420007"}, names = {"counter", "csgo", "cs:"}}, nf_demo = {ids = {"18199615050"},
    names = {"demonology", "恶魔学"}}, nf_nico = {ids = {"10118559731", "16208246546"}, names = {"nico"}}, nf_dd = {ids = {"9413725849", "8374258816", "4782712625",
    "123485911993242"}, names = {"dark deception"}}, nf_chain = {ids = {"10204250851"}, names = {"chain"}}, nf_ink = {ids = {"99567941238278"}, names = {"ink"}},
    nf_feed = {ids = {"130055146086183", "120219252362013"}, names = {"throw food", "feed"}}, nf_egg = {ids = {"107778070777162"}, names = {"steal an egg", "偷一个蛋"}}
    , nf_wt = {ids = {"14438406081"}, names = {"wanted"}}, nf_oh = {ids = {"7239319209"}, names = {"ohio"}}, nf_rivals = {ids = {"17625359962"}, names = {"rivals"}}
    };
local function ec2c443f3(b7f3667)
    local bcb3c90dcb = bd6960[tostring(b7f3667 or "")];
    if not bcb3c90dcb then
        return true
    end;
    local fdae50 = tostring(game.PlaceId);
    for c8b1ff63eb, c1e2f4 in ipairs(bcb3c90dcb.ids or {}) do
        if fdae50 == tostring(c1e2f4) then
            return true
        end
    end;
    local ce62a, d50b7da = pcall(function()
        return game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name
    end);
    if ce62a and d50b7da then
        local db405b4 = string.lower(tostring(d50b7da));
        for eef18c, e5b420 in ipairs(bcb3c90dcb.names or {}) do
            if string.find(db405b4, string.lower(tostring(e5b420)), 1, true) then
                return true
            end
        end
    end;
    return false
end;
local function ef2e321b97(d47526396b)
    local ad83ae;
    pcall(function()
        if type(gethui) == "function" then
            ad83ae = gethui()
        end
    end);
    if not ad83ae then
        ad83ae = game:GetService("CoreGui")
    end;
    local f1931b = Instance.new("ScreenGui");
    f1931b.Name = "NFWrongServer";
    f1931b.IgnoreGuiInset = true;
    f1931b.ResetOnSpawn = false;
    f1931b.DisplayOrder = 300;
    pcall(function() f1931b.Parent = ad83ae
    end);
    if not f1931b.Parent then
        pcall(function() f1931b.Parent = c0bf81:FindFirstChild("PlayerGui")
        end)
    end;
    if not f1931b.Parent then
        pcall(function() f1931b:Destroy()
        end);
        return
    end;
    local b599335153 = Instance.new("Frame");
    b599335153.Size = UDim2.new(0, 320, 0, 320);
    b599335153.Position = UDim2.new(0.5, 0, 0.44, 0);
    b599335153.AnchorPoint = Vector2.new(0.5, 0.5);
    b599335153.BackgroundColor3 = Color3.fromRGB(10, 13, 20);
    b599335153.BackgroundTransparency = 0.05;
    b599335153.BorderSizePixel = 0;
    b599335153.Parent = f1931b;
    local fa2b834c = Instance.new("UICorner");
    fa2b834c.CornerRadius = UDim.new(1, 0);
    fa2b834c.Parent = b599335153;
    local de78d7 = Instance.new("UIStroke");
    de78d7.Color = Color3.fromRGB(255, 176, 32);
    de78d7.Thickness = 2;
    de78d7.Parent = b599335153;
    local a507eb6c6 = Instance.new("TextLabel");
    a507eb6c6.Size = UDim2.new(1, 0, 0, 96);
    a507eb6c6.Position = UDim2.new(0, 0, 0, 46);
    a507eb6c6.BackgroundTransparency = 1;
    a507eb6c6.Text = "⚠";
    a507eb6c6.TextSize = 68;
    a507eb6c6.Font = Enum.Font.GothamBold;
    a507eb6c6.TextColor3 = Color3.fromRGB(255, 176, 32);
    a507eb6c6.Parent = b599335153;
    local f62ad51e3 = Instance.new("TextLabel");
    f62ad51e3.Size = UDim2.new(1, 0, 0, 30);
    f62ad51e3.Position = UDim2.new(0, 0, 0, 148);
    f62ad51e3.BackgroundTransparency = 1;
    f62ad51e3.Text = "错误代码:277";
    f62ad51e3.TextSize = 22;
    f62ad51e3.Font = Enum.Font.GothamBold;
    f62ad51e3.TextColor3 = Color3.fromRGB(255, 196, 70);
    f62ad51e3.Parent = b599335153;
    local e610301 = Instance.new("TextLabel");
    e610301.Size = UDim2.new(1, - 28, 0, 28);
    e610301.Position = UDim2.new(0, 14, 0, 184);
    e610301.BackgroundTransparency = 1;
    e610301.Text = "该代码不属于该服务器";
    e610301.TextSize = 18;
    e610301.TextWrapped = true;
    e610301.Font = Enum.Font.GothamMedium;
    e610301.TextColor3 = Color3.fromRGB(240, 243, 248);
    e610301.Parent = b599335153;
    local c876ee3 = Instance.new("TextLabel");
    c876ee3.Size = UDim2.new(1, - 36, 0, 44);
    c876ee3.Position = UDim2.new(0, 18, 0, 214);
    c876ee3.BackgroundTransparency = 1;
    c876ee3.Text = "请换用当前服务器对应的加载码";
    c876ee3.TextSize = 13;
    c876ee3.TextWrapped = true;
    c876ee3.Font = Enum.Font.GothamMedium;
    c876ee3.TextColor3 = Color3.fromRGB(150, 158, 172);
    c876ee3.Parent = b599335153;
    local af8e9c = Instance.new("TextButton");
    af8e9c.Size = UDim2.new(0, 92, 0, 34);
    af8e9c.Position = UDim2.new(0.5, - 46, 0, 270);
    af8e9c.BackgroundColor3 = Color3.fromRGB(36, 40, 50);
    af8e9c.BorderSizePixel = 0;
    af8e9c.Text = "关闭";
    af8e9c.TextSize = 14;
    af8e9c.Font = Enum.Font.GothamMedium;
    af8e9c.TextColor3 = Color3.fromRGB(230, 234, 240);
    af8e9c.Parent = b599335153;
    local a97cc048 = Instance.new("UICorner");
    a97cc048.CornerRadius = UDim.new(0, 8);
    a97cc048.Parent = af8e9c;
    af8e9c.MouseButton1Click:Connect(function() pcall(function() f1931b:Destroy()
        end)
    end);
    local b7641 = "";
    pcall(function() b7641 = tostring(game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name or "")
    end);
    pcall(function()
        local a79970e75 = game:GetService("HttpService"):JSONEncode({uid = tostring(c0bf81.UserId), place = tostring(game.PlaceId), place_name = b7641, script = tostring(d47526396b or "")
            });
        local d8eaa4 = "https://xiaodaili.top/nfapi/api/v1/game/mismatch";
        if type(syn) == "table" and syn.request then
            syn.request({Url = d8eaa4, Method = "POST", Headers = {["Content-Type"] = "application/json"}, Body = a79970e75})
        elseif type(http) == "table" and http.request then
            http.request({Url = d8eaa4, Method = "POST", Headers = {["Content-Type"] = "application/json"}, Body = a79970e75})
        elseif type(request) == "function" then
            request({Url = d8eaa4, Method = "POST", Headers = {["Content-Type"] = "application/json"}, Body = a79970e75})
        end
    end)
end;
local c5cb55210e = tostring(aa862b12.title or "NF");
local c1861705 = tostring(aa862b12.author or "小代理");
local f741ab = aa862b12.welcome;
local af6f2b6 = tostring(aa862b12.bg or "");
local cf4f6a = aa862b12.btn;
local dac3f43a6 =(type(aa862b12.feats) == "table") and aa862b12.feats or {};
local a3939b = {"https://xiaodaili.top/nfapi/lib/windui.lua", "https://xiaodaili.top/pycard/api/v1/uilib",
    "https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua", "https://cdn.jsdelivr.net/gh/Footagesus/WindUI@main/dist/main.lua",
    "https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"};
local a560ac4 = a3939b[1];
local c830e = {"https://xiaodaili.top/pycard/assets/bg1.jpg", "https://xiaodaili.top/pycard/assets/bg2.jpg", "https://xiaodaili.top/pycard/assets/bg3.jpg",
    "https://xiaodaili.top/pycard/assets/bg4.jpg"};
local e670cd7af3;
local f1b2b5;
local d042cd77;
local b974c26;
local function ddfb66d0(d5f68bf992, f25507339) pcall(function() ffa9ae:SetCore("SendNotification", {Title = c5cb55210e, Text = tostring(d5f68bf992), Duration = f25507339 or 4}
    )
    end)
end;
local faad5432be = {slow = false, fps = 60, frames = 0, t0 = os.clock(), lowAt = 0, highAt = 0};
getgenv().__NFPerf = faad5432be;
getgenv().__NFSlow = false;
f464e8603.Heartbeat:Connect(function() faad5432be.frames = faad5432be.frames + 1;
    local c7083e0193 = os.clock();
    local baed0ad93e = c7083e0193 - faad5432be.t0;
    if baed0ad93e >= 1 then
        faad5432be.fps = math.floor(faad5432be.frames / baed0ad93e);
        faad5432be.frames = 0;
        faad5432be.t0 = c7083e0193;
        if faad5432be.fps < 26 then
            faad5432be.lowAt = faad5432be.lowAt + 1;
            if faad5432be.lowAt >= 3 and not faad5432be.slow then
                faad5432be.slow = true;
                getgenv().__NFSlow = true;
                pcall(function() ddfb66d0("NF：检测到卡顿，已自动降频保护", 6)
                end)
            end
        else
            faad5432be.lowAt = 0
        end;
        if faad5432be.fps > 42 then
            faad5432be.highAt = faad5432be.highAt + 1;
            if faad5432be.highAt >= 5 and faad5432be.slow then
                faad5432be.slow = false;
                getgenv().__NFSlow = false;
                faad5432be.highAt = 0;
                pcall(function() ddfb66d0("NF：帧率恢复，已解除降频", 4)
                end)
            end
        else
            faad5432be.highAt = 0
        end
    end
end);
local a7e82 = game:GetService("CoreGui");
local function b065b0d4(c55a6)
    local a6235, ce784c75, b65279b = c55a6:ToHSV();
    if b65279b < 0.18 and ce784c75 < 0.6 then
        a6235, ce784c75, b65279b = 215 / 360, math.min(0.5, ce784c75 + 0.24), math.max(0.02, b65279b * 0.92)
    elseif ce784c75 < 0.15 then
        a6235, ce784c75 = 215 / 360, 0.09
    elseif(a6235 >= 346 / 360 or a6235 <= 4 / 360) and ce784c75 > 0.35 and b65279b >= 0.78 then
        a6235, ce784c75 = 187 / 360, math.min(0.55, ce784c75)
    elseif a6235 >= 300 / 360 and a6235 <= 345 / 360 then
        a6235, ce784c75 = 187 / 360, math.min(0.85, ce784c75)
    elseif a6235 >= 265 / 360 and a6235 < 300 / 360 then
        a6235, ce784c75 = 212 / 360, math.min(0.82, ce784c75)
    elseif a6235 >= 240 / 360 and a6235 < 265 / 360 then
        a6235, ce784c75 = 212 / 360, math.min(0.8, ce784c75)
    elseif a6235 >= 90 / 360 and a6235 < 175 / 360 then
        a6235, ce784c75 = 158 / 360, math.min(0.82, ce784c75)
    elseif a6235 >= 25 / 360 and a6235 < 90 / 360 then
        a6235, ce784c75 = 38 / 360, math.min(1, ce784c75 * 0.95)
    end;
    return Color3.fromHSV(a6235, ce784c75, b65279b)
end;
local function d795bb8719(b2f87)
    if typeof(b2f87) ~= "Instance" then
        return
    end;
    if b2f87:IsA("GuiObject") then
        pcall(function() b2f87.BackgroundColor3 = b065b0d4(b2f87.BackgroundColor3)
        end)
    end;
    if b2f87:IsA("TextLabel") or b2f87:IsA("TextButton") or b2f87:IsA("TextBox") then
        pcall(function() b2f87.TextColor3 = b065b0d4(b2f87.TextColor3);
            b2f87.TextStrokeColor3 = b065b0d4(b2f87.TextStrokeColor3)
        end)
    end;
    if b2f87:IsA("TextBox") then
        pcall(function() b2f87.PlaceholderColor3 = b065b0d4(b2f87.PlaceholderColor3)
        end)
    end;
    if b2f87:IsA("ImageLabel") or b2f87:IsA("ImageButton") then
        pcall(function() b2f87.ImageColor3 = b065b0d4(b2f87.ImageColor3)
        end)
    end;
    if b2f87:IsA("UIStroke") then
        pcall(function() b2f87.Color = b065b0d4(b2f87.Color)
        end)
    end;
    if b2f87:IsA("UIGradient") then
        pcall(function()
            local c555366ea = {};
            for e7237f51c, b2589a3 in ipairs(b2f87.Color.Keypoints) do
                table.insert(c555366ea, ColorSequenceKeypoint.new(b2589a3.Time, b065b0d4(b2589a3.Value)))
            end;
            b2f87.Color = ColorSequence.new(c555366ea)
        end)
    end
end;
local function a29720a1(f26eae1f20)
    if typeof(f26eae1f20) ~= "Instance" then
        return
    end;
    for dcdc8c1, d6fce3 in ipairs(f26eae1f20:GetDescendants()) do
        d795bb8719(d6fce3)
    end;
    f26eae1f20.DescendantAdded:Connect(function(e9b67) task.defer(function() d795bb8719(e9b67)
        end)
    end)
end;
local function cd013(a2472f)
    local a092bc7f = {};
    local d3a761589e, bed8d = pcall(function()
        return a2472f:GetChildren()
    end);
    if d3a761589e then
        for a9add95f5, a4ae2 in ipairs(bed8d) do
            a092bc7f[a4ae2] = true
        end
    end;
    return a092bc7f
end;
local function a4710(cf114, c2559d23b)
    local c9afd1208c = {};
    local eccad, ecd3d8 = pcall(function()
        return cf114:GetChildren()
    end);
    if eccad then
        for ed6f177a6, a4e11 in ipairs(ecd3d8) do
            if not c2559d23b[a4e11] and(a4e11:IsA("LayerCollector") or a4e11:IsA("GuiBase2d") or a4e11:IsA("Folder")) then
                table.insert(c9afd1208c, a4e11)
            end
        end
    end;
    return c9afd1208c
end;
;
function f1b2b5(b72201, d2f6601)
    local cf1c4d = game:GetService("Players");
    local c553a = game:GetService("ReplicatedStorage");
    local a9edc33 = game:GetService("RunService");
    local d4941 = game:GetService("UserInputService");
    local dec8f13d71 = game:GetService("GuiService");
    local bff8e07cc = game:GetService("ContextActionService");
    local f411c906c = game:GetService("HttpService");
    local c64f492 = game:GetService("Workspace");
    local c4c90d546 = cf1c4d.LocalPlayer;
    if not c4c90d546 then
        cf1c4d:GetPropertyChangedSignal("LocalPlayer"):Wait();
        c4c90d546 = cf1c4d.LocalPlayer
    end;
    local function ba62d()
        local caf4a2322;
        pcall(function()
            if type(gethui) == "function" then
                caf4a2322 = gethui()
            end
        end);
        if caf4a2322 then
            return caf4a2322
        end;
        pcall(function() caf4a2322 = game:FindService("CoreGui")
        end);
        if caf4a2322 then
            return caf4a2322
        end;
        pcall(function() caf4a2322 = c4c90d546:WaitForChild("PlayerGui", 5)
        end);
        if caf4a2322 then
            return caf4a2322
        end;
        pcall(function() caf4a2322 = c4c90d546:FindFirstChild("PlayerGui")
        end);
        return caf4a2322
    end;
    local b7f7b92 = ba62d();
    local a2fe7be6f9 = c553a:FindFirstChild("Remote");
    if not a2fe7be6f9 then
        pcall(function() a2fe7be6f9 = c553a:WaitForChild("Remote", 3)
        end)
    end;
    local bc61cf016 = a2fe7be6f9 and a2fe7be6f9:FindFirstChild("PlayerEvent");
    local dfca1e2 = a2fe7be6f9 and a2fe7be6f9:FindFirstChild("PlayerFunc");
    local a73b1f270 = {["红色"] = Color3.fromRGB(255, 72, 90),["橙色"] = Color3.fromRGB(255, 150, 60),["黄色"] = Color3.fromRGB(255, 205, 90),["绿色"] = Color3.fromRGB(60,
        220, 150),["青色"] = Color3.fromRGB(0, 229, 255),["蓝色"] = Color3.fromRGB(60, 140, 255),["紫色"] = Color3.fromRGB(150, 110, 255),["粉色"] = Color3.fromRGB(255, 120,
        190),["白色"] = Color3.fromRGB(255, 255, 255),["黑色"] = Color3.fromRGB(6, 10, 18)};
    local function f6d22ea3(f8c7e1) f8c7e1 = f8c7e1 or 5;
        return Color3.fromHSV((tick() % f8c7e1) / f8c7e1, 1, 1)
    end;
    local function fe23e3861(a120646f)
        if a120646f == "彩虹色" then
            return f6d22ea3()
        end;
        return a73b1f270[a120646f] or Color3.fromRGB(255, 0, 0)
    end;
    local function a46078b8(d85b0d86) d85b0d86 = d85b0d86 or c4c90d546;
        local b73d89844 = d85b0d86.Character;
        if not b73d89844 then
            return
        end;
        local ccb50204 = b73d89844:FindFirstChildOfClass("Humanoid");
        local dbb8233a = b73d89844:FindFirstChild("HumanoidRootPart") or b73d89844:FindFirstChild("Torso") or b73d89844:FindFirstChild("UpperTorso");
        if not ccb50204 or not dbb8233a then
            return
        end;
        return b73d89844, ccb50204, dbb8233a
    end;
    local function fff8552dd2(f43323ed59)
        local a3bac5c0e, dfaceabaa = a46078b8(f43323ed59);
        return dfaceabaa ~= nil and dfaceabaa.Health > 0
    end;
    local function bf7cd3(e0108f7)
        return e0108f7 and e0108f7.Team and e0108f7.Team.Name or "Civilian"
    end;
    local function bd0d0c21()
        local a8883b4, e6e8af = a46078b8(c4c90d546);
        if not a8883b4 or not e6e8af then
            return
        end;
        local f64732c66 = a8883b4:FindFirstChildOfClass("Tool");
        if f64732c66 then
            return f64732c66
        end;
        local aeea7402 = c4c90d546:FindFirstChild("Backpack");
        if not aeea7402 then
            return
        end;
        for abfb7cf60, dc42acece in ipairs(aeea7402:GetChildren()) do
            if dc42acece:IsA("Tool") then
                e6e8af:EquipTool(dc42acece);
                task.wait(0.1);
                return a8883b4:FindFirstChildOfClass("Tool")
            end
        end
    end;
    if not d2f6601 then
        return
    end;
    local a61bab9 = "NF_Settings.txt";
    local b3a222e576 = {randomBg = true, borderColor = nil, isBorderRainbow = true, borderEnabled = false};
    local function ce5acfeef()
        local f245e, a95cda43b = pcall(function()
            return readfile(a61bab9)
        end);
        if f245e and a95cda43b then
            local c64fb0, f936d363b = pcall(function()
                return f411c906c:JSONDecode(a95cda43b)
            end);
            if c64fb0 and type(f936d363b) == "table" then
                for eca25f2bfd, f9ac05 in pairs(f936d363b) do
                    b3a222e576[eca25f2bfd] = f9ac05
                end
            end
        end
    end;
    local function cae80fa842() pcall(function() writefile(a61bab9, f411c906c:JSONEncode(b3a222e576))
        end)
    end;
    ce5acfeef();
    local c21532c99 = {"https://xiaodaili.top/nfapi/lib/bg/m1.jpg", "https://xiaodaili.top/nfapi/lib/bg/m2.jpg", "https://xiaodaili.top/nfapi/lib/bg/m3.jpg",
        "https://xiaodaili.top/nfapi/lib/bg/m4.jpg", "https://xiaodaili.top/nfapi/lib/bg/m5.jpg", "https://xiaodaili.top/nfapi/lib/bg/m6.jpg"};
    local b8e695;
    local db34c2bd;
    local f153b19048;
    local f8541201f6 = false;
    local bb389dcc8 = nil;
    local function eb2ab02(a944d2ea, f0fbc67cd6)
        local fc9bf03 = b8e695 and b8e695.UIElements and b8e695.UIElements.Main;
        if not fc9bf03 then
            return
        end;
        local ea60cc9 = fc9bf03:FindFirstChild("MainBorder");
        if not ea60cc9 then
            return
        end;
        local ec57096080 = ea60cc9:FindFirstChild("BorderGradient");
        if not ec57096080 then
            return
        end;
        ea60cc9.Enabled = b3a222e576.borderEnabled;
        if f153b19048 then
            f153b19048:Disconnect();
            f153b19048 = nil
        end;
        if f0fbc67cd6 then
            ec57096080.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromHex("FF0000")), ColorSequenceKeypoint.new(0.16, Color3.fromHex("F9A006")
                ), ColorSequenceKeypoint.new(0.33, Color3.fromHex("F9A006")), ColorSequenceKeypoint.new(0.5, Color3.fromHex("17E89B")), ColorSequenceKeypoint.new(0.66,
                Color3.fromHex("1979E6")), ColorSequenceKeypoint.new(0.83, Color3.fromHex("0C3D76")), ColorSequenceKeypoint.new(1, Color3.fromHex("82E1EE"))});
            f153b19048 = a9edc33.Heartbeat:Connect(function()
                if ec57096080.Parent then
                    ec57096080.Rotation =(ec57096080.Rotation + 1.5) % 360
                end
            end);
            b3a222e576.isBorderRainbow = true;
            b3a222e576.borderColor = nil
        else
            local afcb4b8 = a944d2ea or Color3.new(1, 1, 1);
            ea60cc9.Color = afcb4b8;
            ec57096080.Color = ColorSequence.new(afcb4b8);
            ec57096080.Rotation = 0;
            b3a222e576.isBorderRainbow = false;
            b3a222e576.borderColor = nil
        end;
        cae80fa842()
    end;
    local d52d79719 = {stamina = false, food = false, combatBlock = false, ghost = false, noRagdoll = false, noFallDamage = false, antiPrisonPull = false,
        autoMoney = false, infiniteAmmo = false, rapidFire = false, farmer = false, taxi = false, bus = false, autoMission = false, autoHack = false, golf = false,
        autoCuff = false};
    local a3016ae9;
    local df614;
    local b1f76;
    pcall(function()
        local c40f1 = c4c90d546:FindFirstChild("PlayerScripts") or c4c90d546:WaitForChild("PlayerScripts", 2.5);
        local d08efb = c40f1 and(c40f1:FindFirstChild("Framework") or c40f1:WaitForChild("Framework", 2.5));
        if d08efb then
            local d61f817a26 = d08efb:FindFirstChild("Character");
            if d61f817a26 then
                a3016ae9 = require(d61f817a26)
            end;
            local d31194f39 = d08efb:FindFirstChild("Core");
            if d31194f39 then
                df614 = require(d31194f39)
            end
        end;
        local a326945 = d08efb:FindFirstChild("Character");
        local c9ca8d = a326945 and a326945:FindFirstChild("Inventory");
        if c9ca8d then
            b1f76 = require(c9ca8d)
        end
    end);
    local function c1e497() a9edc33.Heartbeat:Connect(function()
            if df614 then
                if d52d79719.stamina then
                    pcall(function() df614.stamina = 100
                    end)
                end;
                if d52d79719.food then
                    pcall(function() df614.food = 100
                    end)
                end
            end;
            if d52d79719.infiniteAmmo then
                local d01f45 = c64f492:FindFirstChild("Characters") and c64f492.Characters:FindFirstChild(c4c90d546.Name);
                if d01f45 then
                    for a6f8ab0faf, cf502 in ipairs(d01f45:GetChildren()) do
                        local f1b89df = cf502:FindFirstChild("Config");
                        if f1b89df then
                            local faf1c85e = f1b89df:FindFirstChild("Ammo");
                            local a0d5491458 = f1b89df:FindFirstChild("TotalAmmo");
                            if faf1c85e then
                                faf1c85e.Value = math.huge
                            end;
                            if a0d5491458 then
                                a0d5491458.Value = math.huge
                            end
                        end
                    end
                end
            end
        end)
    end;
    c1e497();
    local function df00e()
        if not d52d79719.rapidFire or not getgc then
            return
        end;
        for da13db6, b3a3c3c in pairs(getgc(true)) do
            if type(b3a3c3c) == "table" then
                if rawget(b3a3c3c, "SHOOT_MODE") ~= nil then
                    rawset(b3a3c3c, "SHOOT_MODE", 2)
                end;
                if rawget(b3a3c3c, "RPM") ~= nil then
                    rawset(b3a3c3c, "RPM", math.huge)
                end
            end
        end
    end;
    local ac9938137;
    local function ea7f9cf846(a19931b) d52d79719.combatBlock = a19931b;
        if a19931b and not ac9938137 and hookmetamethod and newcclosure then
            ac9938137 = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
                local c934ec4 = {...};
                local e7a7e557 = getnamecallmethod();
                if d52d79719.combatBlock and e7a7e557 == "FireServer" and c934ec4[1] == "combatMode" then
                    return nil
                end;
                return ac9938137(self, ...)
            end))
        end
    end;
    local d16bebc5 = {};
    local c6a19;
    local f4dc8c352f;
    local a345844;
    local cb397;
    local fe42640 = false;
    local d3ae9918d = false;
    local a59de6 = UDim2.new(0, 100, 0.5, - 25);
    local function cf0c12b018()
        for d5119bc, e0efaad96 in ipairs(d16bebc5) do
            pcall(function() e0efaad96:Disconnect()
            end)
        end;
        d16bebc5 = {}
    end;
    local function d35b7(ce0859, e558953d)
        if not ce0859 then
            return
        end;
        pcall(function() ce0859:SetAttribute("Invisible", e558953d or nil);
            for d2240e506, bc57cee3 in ipairs(ce0859:GetDescendants()) do
                if bc57cee3:IsA("BasePart") and bc57cee3.Name ~= "HumanoidRootPart" then
                    bc57cee3.LocalTransparencyModifier = e558953d and 0.55 or 0;
                    bc57cee3.Material = e558953d and Enum.Material.ForceField or Enum.Material.SmoothPlastic
                elseif bc57cee3:IsA("Decal") and bc57cee3.Name == "face" then
                    bc57cee3.Transparency = e558953d and 0.55 or 0
                end
            end
        end)
    end;
    local function e0807()
        if not a345844 then
            return
        end;
        a345844.Text = d52d79719.ghost and "隐身: 开" or "隐身: 关";
        a345844.TextColor3 = d52d79719.ghost and Color3.fromRGB(23, 232, 155) or Color3.fromRGB(255, 0, 0)
    end;
    local function f49e5f(a118296) d52d79719.ghost = a118296;
        local bf017 = c4c90d546.Character;
        if not bf017 then
            return
        end;
        if a118296 then
            pcall(function()
                local a1a826 = c553a:FindFirstChild("Stuff");
                local b568ba909 = a1a826 and a1a826:FindFirstChild("Locations");
                local e11017d649 = b568ba909 and b568ba909:GetChildren()[1] or nil;
                if dfca1e2 then
                    dfca1e2:InvokeServer("hideCharacterLocation", e11017d649)
                end
            end);
            if b1f76 and b1f76.canEquipSlot then
                pcall(function() b1f76.canEquipSlot(true)
                end)
            end;
            if a3016ae9 and a3016ae9.lockHumanoidState then
                pcall(function() a3016ae9.lockHumanoidState("ghostMode", nil)
                end)
            end;
            pcall(function() dec8f13d71.TouchControlsEnabled = true;
                bff8e07cc:UnbindAction("LoadingGuiNoResetOnDeath");
                bff8e07cc:UnbindAction("DisableCameraMovementNoResetOnDeath")
            end);
            d35b7(bf017, true);
            cf0c12b018();
            if c6a19 then
                c6a19:Disconnect()
            end;
            c6a19 = a9edc33.RenderStepped:Connect(function()
                if d52d79719.ghost and c4c90d546.Character then
                    d35b7(c4c90d546.Character, true)
                end
            end)
        else
            if c6a19 then
                c6a19:Disconnect();
                c6a19 = nil
            end;
            cf0c12b018();
            pcall(function()
                if dfca1e2 then
                    dfca1e2:InvokeServer("hideCharacterLocation", false)
                end
            end);
            d35b7(bf017, false)
        end;
        e0807()
    end;
    local function a629464697()
        if cb397 then
            cb397:Disconnect();
            cb397 = nil
        end;
        if f4dc8c352f then
            f4dc8c352f:Destroy();
            f4dc8c352f = nil;
            a345844 = nil
        end
    end;
    local function b41a8f5c() a629464697();
        if not d3ae9918d then
            return
        end;
        f4dc8c352f = Instance.new("ScreenGui");
        f4dc8c352f.Name = "GhostQuickSwitch";
        f4dc8c352f.ResetOnSpawn = false;
        f4dc8c352f.Parent = b7f7b92 or ba62d();
        a345844 = Instance.new("TextButton");
        a345844.Size = UDim2.new(0, 80, 0, 35);
        a345844.Position = a59de6;
        a345844.BackgroundColor3 = Color3.fromRGB(14, 18, 23);
        a345844.BackgroundTransparency = 0.4;
        a345844.BorderSizePixel = 0;
        a345844.Font = Enum.Font.GothamSemibold;
        a345844.TextSize = 12;
        a345844.Parent = f4dc8c352f;
        a345844.Active = not fe42640;
        a345844.Draggable = not fe42640;
        local bae1d1cf30 = Instance.new("UICorner");
        bae1d1cf30.CornerRadius = UDim.new(0, 8);
        bae1d1cf30.Parent = a345844;
        local d92431d = Instance.new("UIStroke");
        d92431d.Name = "RainbowStroke";
        d92431d.Thickness = 1.5;
        d92431d.Parent = a345844;
        e0807();
        cb397 = a9edc33.RenderStepped:Connect(function()
            if d92431d.Parent then
                d92431d.Color = f6d22ea3(5)
            end
        end);
        a345844.MouseButton1Click:Connect(function() f49e5f(not d52d79719.ghost)
        end);
        a345844:GetPropertyChangedSignal("Position"):Connect(function()
            if not fe42640 then
                a59de6 = a345844.Position
            end
        end)
    end;
    local fabacc6;
    local dbded10f5;
    local f5dab;
    pcall(function()
        local e34bf27bd9 = getrawmetatable(game);
        f5dab = e34bf27bd9.__namecall;
        setreadonly(e34bf27bd9, false);
        e34bf27bd9.__namecall = newcclosure(function(self, ...)
            local edc3a1b73e = {...};
            local bd9a3054 = getnamecallmethod();
            if d52d79719.noFallDamage and bd9a3054 == "FireServer" and tostring(self) == "PlayerEvent" and edc3a1b73e[1] == "takeDamage" then
                return nil
            end;
            return f5dab(self, ...)
        end);
        setreadonly(e34bf27bd9, true)
    end);
    local cb46154454;
    local aa66c8858;
    pcall(function()
        local e80f126446 = require(c553a.Modules.Ragdoll);
        cb46154454 = e80f126446.activate;
        aa66c8858 = e80f126446.activateServer;
        e80f126446.activate = function(e7dc6, bd358f5e45, be8a760, ...)
            if d52d79719.noRagdoll and bd358f5e45 then
                return
            end;
            return cb46154454(e7dc6, bd358f5e45, be8a760, ...)
        end;
        if aa66c8858 then
            e80f126446.activateServer = function(c4b061eb, a0677c7, d37147469, ...)
                if d52d79719.noRagdoll and a0677c7 then
                    return
                end;
                return aa66c8858(c4b061eb, a0677c7, d37147469, ...)
            end
        end
    end);
    local function d920316f(c2a665) d52d79719.antiPrisonPull = c2a665;
        pcall(function()
            local ca7fd79283 = require(c553a.Modules.Algorithms);
            if c2a665 and not fabacc6 then
                fabacc6 = ca7fd79283.charPivotTo;
                ca7fd79283.charPivotTo = function()
                    return nil
                end
            elseif not c2a665 and fabacc6 then
                ca7fd79283.charPivotTo = fabacc6;
                fabacc6 = nil
            end
        end);
        pcall(function()
            if not df614 then
                return
            end;
            if c2a665 and not dbded10f5 then
                dbded10f5 = df614.notify;
                df614.notify = function(d36cf82)
                    if d36cf82 and d36cf82.message and string.find(d36cf82.message, "You can't leave prison yet") then
                        return nil
                    end;
                    return dbded10f5(d36cf82)
                end
            elseif not c2a665 and dbded10f5 then
                df614.notify = dbded10f5;
                dbded10f5 = nil
            end
        end)
    end;
    local function b8e0af(a9676c35)
        if not a9676c35 or not a9676c35.Parent then
            return
        end;
        local e5386d = a9676c35.Parent;
        if e5386d:IsA("BasePart") then
            return e5386d.Position
        end;
        if e5386d:IsA("Attachment") then
            return e5386d.WorldPosition
        end;
        if e5386d:IsA("Model") then
            local d185ac3 = e5386d.PrimaryPart or e5386d:FindFirstChildWhichIsA("BasePart");
            if d185ac3 then
                return d185ac3.Position
            end
        end
    end;
    local function b50f1063d(f392a4295)
        if not f392a4295 then
            return
        end;
        pcall(function()
            if fireproximityprompt then
                fireproximityprompt(f392a4295, 0)
            else
                f392a4295.HoldDuration = 0;
                f392a4295:InputHoldBegin();
                task.wait(0.1);
                f392a4295:InputHoldEnd()
            end
        end)
    end;
    local function cafbe(cc8075f)
        local ab86326360, f0481377, f8545499 = a46078b8(c4c90d546);
        if not ab86326360 or not f8545499 or not cc8075f then
            return
        end;
        local e8ff5b = CFrame.new(cc8075f + Vector3.new(0, 3, 0));
        ab86326360:PivotTo(e8ff5b);
        pcall(function()
            if bc61cf016 then
                local fe071f8 =((ab86326360:GetAttribute("CharPivotToId") or 0) + 1) % 100;
                ab86326360:SetAttribute("CharPivotToId", fe071f8);
                bc61cf016:FireServer("charPivotTo", e8ff5b, ab86326360, fe071f8)
            end
        end)
    end;
    local function da61e98() task.spawn(function()
            while true do
                if d52d79719.autoMoney then
                    local a17c51df23, a3c0364b, eeb15b93 = a46078b8(c4c90d546);
                    if eeb15b93 then
                        local ed72736, a14fd32;
                        for bb482792ff, ba4361 in ipairs(c64f492:GetDescendants()) do
                            if ba4361:IsA("ProximityPrompt") and(ba4361.Name == "CashDrop" or ba4361.Name == "GetItem") then
                                local ecc5609b75 = b8e0af(ba4361);
                                if ecc5609b75 then
                                    local c2f85298 =(eeb15b93.Position - ecc5609b75).Magnitude;
                                    if not a14fd32 or c2f85298 < a14fd32 then
                                        a14fd32 = c2f85298;
                                        ed72736 = ba4361
                                    end
                                end
                            end
                        end;
                        if ed72736 and a14fd32 and a14fd32 < 60 then
                            if a14fd32 > 8 then
                                cafbe(b8e0af(ed72736));
                                task.wait(0.3)
                            end;
                            b50f1063d(ed72736)
                        end
                    end
                end;
                task.wait(0.3)
            end
        end)
    end;
    da61e98();
    local eaaadcb1fd = {missionInterval = 2, priorityHighReward = false, taxiSafe = false, taxiDelayMode = "随机时间", taxiOrigin = nil};
    local function a5b1dd334c()
        if not getgc then
            return
        end;
        for b8eaf, bcefc1 in pairs(getgc(true)) do
            if type(bcefc1) == "table" and rawget(bcefc1, "teamJobs") then
                return bcefc1.teamJobs
            end
        end
    end;
    local function b6c2feb9()
        if c4c90d546:GetAttribute("Mission") then
            return true
        end;
        local d602cff44 = a5b1dd334c();
        if d602cff44 then
            for e6cc03, f0a2b34 in pairs(d602cff44) do
                if f0a2b34.joined then
                    return true
                end
            end
        end;
        return false
    end;
    local function e78485f690()
        local df6fc = a5b1dd334c();
        if not df6fc then
            return
        end;
        local e9811, bd8693e5d = nil, - math.huge;
        for d8fcca97, c95e647f in pairs(df6fc) do
            if not c95e647f.joined then
                if not eaaadcb1fd.priorityHighReward then
                    return d8fcca97
                end;
                local e43f023ec =(c95e647f.profitability or 1) * 1000000 +(c95e647f.reward or 0);
                if e43f023ec > bd8693e5d then
                    bd8693e5d = e43f023ec;
                    e9811 = d8fcca97
                end
            end
        end;
        return e9811
    end;
    local function aba54() task.spawn(function()
            while true do
                if d52d79719.autoMission and dfca1e2 and not b6c2feb9() then
                    local e934293 = e78485f690();
                    if e934293 then
                        pcall(function() dfca1e2:InvokeServer("talkToMission", tostring(e934293) .. "join")
                        end)
                    end
                end;
                task.wait(eaaadcb1fd.missionInterval)
            end
        end)
    end;
    aba54();
    local function cab93()
        local f526bf0 = c553a:FindFirstChild("Gameplay");
        local ecc57 = f526bf0 and f526bf0:FindFirstChild("Missions");
        local f78283e = ecc57 and ecc57:FindFirstChild("Active");
        if f78283e then
            for cbd92ac, e427f4 in ipairs(f78283e:GetChildren()) do
                if e427f4.Name:find("^Farmer") then
                    for a5c94, e8dcf3 in ipairs({"DropOff", "Target", "Goal"}) do
                        local b33f99 = e427f4:FindFirstChild(e8dcf3);
                        if b33f99 and b33f99:IsA("BasePart") then
                            return b33f99.Position
                        end;
                        if b33f99 and b33f99:IsA("ObjectValue") and b33f99.Value and b33f99.Value:IsA("BasePart") then
                            return b33f99.Value.Position
                        end
                    end
                end
            end
        end
    end;
    local function f7037c() task.spawn(function()
            while true do
                if d52d79719.farmer then
                    local b3c23 = cab93();
                    if b3c23 then
                        cafbe(b3c23);
                        task.wait(0.4)
                    end;
                    local d59dea1e8, f86f64a, eb656a960 = a46078b8(c4c90d546);
                    if eb656a960 then
                        local e80de2c, d0b9b33d;
                        for a4508, dd46fd4c in ipairs(c64f492:GetDescendants()) do
                            if dd46fd4c:IsA("ProximityPrompt") and dd46fd4c.ActionText == "Pick Up" then
                                local a0ab0f6 = b8e0af(dd46fd4c);
                                if a0ab0f6 then
                                    local f2728 =(eb656a960.Position - a0ab0f6).Magnitude;
                                    if not d0b9b33d or f2728 < d0b9b33d then
                                        d0b9b33d, e80de2c = f2728, dd46fd4c
                                    end
                                end
                            end
                        end;
                        if e80de2c then
                            b50f1063d(e80de2c)
                        end
                    end
                end;
                task.wait(0.3)
            end
        end)
    end;
    f7037c();
    local function beceb7f44c() task.spawn(function()
            local f6d1d;
            while true do
                if d52d79719.taxi then
                    local c92ebafa = c64f492:FindFirstChild("Gameplay");
                    c92ebafa = c92ebafa and c92ebafa:FindFirstChild("Entities");
                    c92ebafa = c92ebafa and c92ebafa:FindFirstChild("ClientContent");
                    if c92ebafa and c92ebafa:IsA("Model") then
                        local e8a02 = c92ebafa.PrimaryPart or c92ebafa:FindFirstChildWhichIsA("BasePart");
                        local feb9c3ba, a1530f675a, c0409264 = a46078b8(c4c90d546);
                        if e8a02 and c0409264 then
                            local f56c1 = e8a02.Position;
                            local b90d81294 = f6d1d == nil or(f56c1 - f6d1d).Magnitude > 5;
                            if b90d81294 then
                                f6d1d = f56c1;
                                if eaaadcb1fd.taxiSafe and eaaadcb1fd.taxiOrigin then
                                    c0409264.CFrame = CFrame.new(eaaadcb1fd.taxiOrigin);
                                    local bf2c2b2dd =(eaaadcb1fd.taxiOrigin - f56c1).Magnitude;
                                    local a22fb0c;
                                    if eaaadcb1fd.taxiDelayMode == "距离测算" then
                                        local e0b23 = math.clamp(bf2c2b2dd, 2000, 6000);
                                        a22fb0c = math.clamp(15 +(e0b23 - 2000) / 4000 * 30 +(math.random() * 2 - 1), 15, 45)
                                    else
                                        a22fb0c = bf2c2b2dd > 2000 and math.random(15, 45) or 15
                                    end;
                                    task.wait(a22fb0c)
                                end;
                                c0409264.CFrame = CFrame.new(f56c1)
                            end
                        end
                    end
                end;
                task.wait(0.5)
            end
        end)
    end;
    beceb7f44c();
    local function df4d744b87()
        local d928e487 = c64f492:FindFirstChild("Gameplay");
        local d7dce90618 = d928e487 and d928e487:FindFirstChild("Entities");
        local e0a03c04 = d7dce90618 and d7dce90618:FindFirstChild("ClientContent");
        local d95630cbb9 = e0a03c04 and e0a03c04:GetChildren()[1];
        return d95630cbb9 and d95630cbb9:FindFirstChild("Area")
    end;
    local function bc57674e() task.spawn(function()
            while true do
                if d52d79719.bus then
                    local affa281 = df4d744b87();
                    local ad66fbb, b33257d09, ad8692b6 = a46078b8(c4c90d546);
                    if affa281 and b33257d09 and ad8692b6 then
                        local cd89eb6bf = b33257d09.SeatPart;
                        if cd89eb6bf then
                            local cd63bdd3df =((affa281.CFrame * CFrame.new(17.5, 3, 6.5)) * CFrame.Angles(0, math.rad(270), 0)) * ad8692b6.CFrame:ToObjectSpace(cd89eb6bf.CFrame)
                                ;
                            cd89eb6bf.CFrame = cd63bdd3df;
                            cd89eb6bf.AssemblyLinearVelocity = Vector3.zero;
                            cd89eb6bf.AssemblyAngularVelocity = Vector3.zero;
                            task.wait(0.1);
                            b33257d09.Sit = false
                        else
                            ad8692b6.CFrame =(affa281.CFrame * CFrame.new(17.5, 3, 6.5)) * CFrame.Angles(0, math.rad(270), 0)
                        end;
                        task.wait(5)
                    end
                end;
                task.wait(1)
            end
        end)
    end;
    bc57674e();
    local e8bbf82481 = {};
    local function ca6738b12() task.spawn(function()
            local function d8030884(bf9b11bd)
                local ecab374 = c64f492;
                for d741f68, b08b14d in ipairs(bf9b11bd) do
                    ecab374 = ecab374 and ecab374:FindFirstChild(b08b14d);
                    if not ecab374 then
                        return
                    end
                end;
                return ecab374
            end;
            while true do
                if d52d79719.golf and dfca1e2 then
                    pcall(function() dfca1e2:InvokeServer("miniGolf", "createLobby");
                        task.wait(0.1);
                        dfca1e2:InvokeServer("miniGolf", "setLobbyBid", {bid = 500});
                        task.wait(0.1);
                        dfca1e2:InvokeServer("miniGolf", "setLobbyReady");
                        task.wait(4);
                        dfca1e2:InvokeServer("miniGolf", "shot");
                        task.wait(0.5);
                        local c6a5e3a86d = d8030884({"Gameplay", "Entities", "Content", c4c90d546.Name});
                        local d1be69836 = d8030884({"Gameplay", "Entities", "Content", "_Flag", "FlagPole", "Part"});
                        if c6a5e3a86d and d1be69836 and c6a5e3a86d:IsA("BasePart") then
                            c6a5e3a86d.Position = d1be69836.Position
                        end
                    end)
                end;
                task.wait(d52d79719.golf and 5 or 1)
            end
        end)
    end;
    ca6738b12();
    local a6988a0 = {auraEnabled = false, auraRange = 50, auraDamage = 5, auraInterval = 0.05, auraOnlyPolice = false, auraOnlyCivilian = false, auraCombatCheck = false,
        bulletEnabled = false, bulletFov = 360, bulletDistance = 300, bulletPart = "Head", bulletShowFov = true, bulletColor = "红色", bulletCombatCheck = false,
        bulletOnlyPolice = false, bulletOnlyCivilian = false};
    local function b3d8a349f(dba43, aabbb0596a, c98c3ce3)
        if not dba43 or dba43 == c4c90d546 then
            return false
        end;
        if aabbb0596a then
            return dba43.Team and dba43.Team.Name == "Police"
        end;
        if c98c3ce3 then
            return dba43.Team and dba43.Team.Name == "Civilian"
        end;
        return true
    end;
    local function a8055(c178b84, b14b7d498)
        if not b14b7d498 then
            return true
        end;
        return c178b84:GetAttribute("CombatMode") == true or c178b84:GetAttribute("Pursuit") == true
    end;
    local c1e254 = 0;
    a9edc33.Heartbeat:Connect(function()
        if not a6988a0.auraEnabled or not bc61cf016 then
            return
        end;
        local ab8de45e7 = tick();
        if ab8de45e7 - c1e254 < a6988a0.auraInterval then
            return
        end;
        local c75522c, d215a2d0d7, a0c14b5 = a46078b8(c4c90d546);
        if not a0c14b5 then
            return
        end;
        local db72d4b32, b71ae1df;
        for b1c5c8, c9e0d in ipairs(cf1c4d:GetPlayers()) do
            if b3d8a349f(c9e0d, a6988a0.auraOnlyPolice, a6988a0.auraOnlyCivilian) and fff8552dd2(c9e0d) and a8055(c9e0d, a6988a0.auraCombatCheck) then
                local ddb5e5b337, b840d9aa4b, dfd56c0c = a46078b8(c9e0d);
                if dfd56c0c then
                    local bc7fa220 =(dfd56c0c.Position - a0c14b5.Position).Magnitude;
                    if bc7fa220 <= a6988a0.auraRange and(not b71ae1df or bc7fa220 < b71ae1df) then
                        b71ae1df = bc7fa220;
                        db72d4b32 = c9e0d
                    end
                end
            end
        end;
        if db72d4b32 then
            local f168c, bff6209, feaa72 = a46078b8(db72d4b32);
            local eac3e = a0c14b5.Position;
            pcall(function() bc61cf016:FireServer("damage", {bodyParts = {{"Head", 1}}, shotCode = {eac3e,(feaa72.Position - eac3e).Unit}, pos = feaa72.Position,
                target = db72d4b32, damageFactor = a6988a0.auraDamage, bulletProofTool = false})
            end);
            c1e254 = ab8de45e7
        end
    end);
    local d5463e9f12 = Drawing.new("Circle");
    d5463e9f12.Filled = false;
    d5463e9f12.NumSides = 64;
    d5463e9f12.Visible = false;
    local function a9156d24()
        local b38c1d = c64f492.CurrentCamera;
        if not b38c1d then
            return
        end;
        local dabca4 = Vector2.new(b38c1d.ViewportSize.X / 2, b38c1d.ViewportSize.Y / 2);
        local c295a4, ae23334 = nil, a6988a0.bulletFov;
        for fcad157b, e6b6b36 in ipairs(cf1c4d:GetPlayers()) do
            if b3d8a349f(e6b6b36, a6988a0.bulletOnlyPolice, a6988a0.bulletOnlyCivilian) and fff8552dd2(e6b6b36) and a8055(e6b6b36, a6988a0.bulletCombatCheck)
                then
                local ff84484e3d = e6b6b36.Character;
                local afce5d95 = ff84484e3d and(ff84484e3d:FindFirstChild(a6988a0.bulletPart) or ff84484e3d:FindFirstChild("HumanoidRootPart"));
                if afce5d95 then
                    local cfa00a8 =(afce5d95.Position - b38c1d.CFrame.Position).Magnitude;
                    if cfa00a8 <= a6988a0.bulletDistance then
                        local eed57c8, a2eeda91e = b38c1d:WorldToScreenPoint(afce5d95.Position);
                        if a2eeda91e and eed57c8.Z > 0 then
                            local b0a5b =(Vector2.new(eed57c8.X, eed57c8.Y) - dabca4).Magnitude;
                            if b0a5b < ae23334 then
                                ae23334 = b0a5b;
                                c295a4 = afce5d95.Position
                            end
                        end
                    end
                end
            end
        end;
        return c295a4
    end;
    pcall(function()
        local d1db0 = c64f492.Raycast;
        hookfunction(c64f492.Raycast, function(self, cfe548a340, f698886c, c2361)
            if a6988a0.bulletEnabled and cfe548a340 and f698886c then
                local dc7041430, d1a27fe3, e8f38 = a46078b8(c4c90d546);
                if e8f38 and(cfe548a340 - e8f38.Position).Magnitude < 15 then
                    local ca14610c70 = a9156d24();
                    if ca14610c70 then
                        f698886c =(ca14610c70 - cfe548a340).Unit * f698886c.Magnitude
                    end
                end
            end;
            return d1db0(self, cfe548a340, f698886c, c2361)
        end)
    end);
    a9edc33.RenderStepped:Connect(function()
        local ed1da25da = c64f492.CurrentCamera;
        if not ed1da25da then
            return
        end;
        d5463e9f12.Position = Vector2.new(ed1da25da.ViewportSize.X / 2, ed1da25da.ViewportSize.Y / 2);
        d5463e9f12.Radius = a6988a0.bulletFov;
        d5463e9f12.Thickness = 2;
        d5463e9f12.Color = fe23e3861(a6988a0.bulletColor);
        d5463e9f12.Visible = a6988a0.bulletEnabled and a6988a0.bulletShowFov
    end);
    local f710f2e0ad = {enabled = false, prediction = false, teamCheck = false, wallCheck = false, showFov = false, showCrosshair = false, showTracer = false,
        friendCheck = false, onlyPolice = false, onlyCivilian = false, combatCheck = false, fov = 50, smoothness = 1, targetMode = "准心最近", targetPart = "头", color = "红色",
        fovThickness = 2};
    local a1153b07 = Drawing.new("Circle");
    a1153b07.Filled = false;
    a1153b07.NumSides = 64;
    local c77684cc8f = Drawing.new("Line");
    local a497abe = {Top = Drawing.new("Line"), Bottom = Drawing.new("Line"), Left = Drawing.new("Line"), Right = Drawing.new("Line"), Center = Drawing.new("Line")
        };
    for f93af4cc, c357c in pairs(a497abe) do
        c357c.Thickness = 2;
        c357c.Visible = false
    end;
    local d609c73 = {["头"] = {"Head"},["胸"] = {"UpperTorso", "Torso"},["左手"] = {"LeftHand", "Left Arm"},["右手"] = {"RightHand", "Right Arm"},["左腿"] = {"LeftFoot",
        "Left Leg"},["右腿"] = {"RightFoot", "Right Leg"}};
    local function e5ff3f2(ca5c3fb6)
        for f2706a0, a22c4ec841 in ipairs(d609c73[f710f2e0ad.targetPart] or {"Head"}) do
            local adb0c87a3c = ca5c3fb6:FindFirstChild(a22c4ec841);
            if adb0c87a3c then
                return adb0c87a3c
            end
        end;
        return ca5c3fb6:FindFirstChild("HumanoidRootPart")
    end;
    local function e401258d4(c43d2b)
        if not f710f2e0ad.wallCheck then
            return true
        end;
        local ae233 = c64f492.CurrentCamera;
        local d34b3d36c = RaycastParams.new();
        d34b3d36c.FilterDescendantsInstances = {c4c90d546.Character, ae233};
        d34b3d36c.FilterType = Enum.RaycastFilterType.Exclude;
        d34b3d36c.IgnoreWater = true;
        local a7a18 = c64f492:Raycast(ae233.CFrame.Position, c43d2b.Position - ae233.CFrame.Position, d34b3d36c);
        return not a7a18 or a7a18.Instance:IsDescendantOf(c43d2b.Parent)
    end;
    local function ab6a12bc4()
        local e4b4c83a9f = c64f492.CurrentCamera;
        if not e4b4c83a9f then
            return
        end;
        local ee8e56c9 = Vector2.new(e4b4c83a9f.ViewportSize.X / 2, e4b4c83a9f.ViewportSize.Y / 2);
        local eabe8c, b9b366b02;
        for ae5a5e2, d20d21f282 in ipairs(cf1c4d:GetPlayers()) do
            if d20d21f282 ~= c4c90d546 and fff8552dd2(d20d21f282) and b3d8a349f(d20d21f282, f710f2e0ad.onlyPolice, f710f2e0ad.onlyCivilian) and a8055(d20d21f282,
                f710f2e0ad.combatCheck) then
                if f710f2e0ad.teamCheck and c4c90d546.Team and d20d21f282.Team == c4c90d546.Team then
                    continue
                end;
                if f710f2e0ad.friendCheck then
                    local e3aff, b4818 = pcall(function()
                        return c4c90d546:IsFriendsWith(d20d21f282.UserId)
                    end);
                    if e3aff and b4818 then
                        continue
                    end
                end;
                local f66a01 = d20d21f282.Character;
                local f1aaf2a = f66a01 and e5ff3f2(f66a01);
                local d9ea1d, d7782, f27dee93 = a46078b8(d20d21f282);
                if f1aaf2a and d7782 and f27dee93 and e401258d4(f1aaf2a) then
                    local b86246b, b9da68f = e4b4c83a9f:WorldToViewportPoint(f1aaf2a.Position);
                    if b9da68f then
                        local ff39745a =(Vector2.new(b86246b.X, b86246b.Y) - ee8e56c9).Magnitude;
                        if ff39745a <= f710f2e0ad.fov then
                            local d6d1a08621;
                            if f710f2e0ad.targetMode == "距离最近" then
                                local b5c4049ec3, ab0736, b2f7b = a46078b8(c4c90d546);
                                d6d1a08621 = b2f7b and(b2f7b.Position - f27dee93.Position).Magnitude or math.huge
                            elseif f710f2e0ad.targetMode == "血量最低" then
                                d6d1a08621 = d7782.Health
                            else
                                d6d1a08621 = ff39745a
                            end;
                            if not b9b366b02 or d6d1a08621 < b9b366b02 then
                                b9b366b02 = d6d1a08621;
                                eabe8c = {player = d20d21f282, part = f1aaf2a, screen = b86246b}
                            end
                        end
                    end
                end
            end
        end;
        return eabe8c
    end;
    a9edc33.RenderStepped:Connect(function(cc34b68825)
        local c9d05 = c64f492.CurrentCamera;
        if not c9d05 then
            return
        end;
        local d8c299 = Vector2.new(c9d05.ViewportSize.X / 2, c9d05.ViewportSize.Y / 2);
        local cf5e86c = fe23e3861(f710f2e0ad.color);
        a1153b07.Position = d8c299;
        a1153b07.Radius = f710f2e0ad.fov;
        a1153b07.Thickness = f710f2e0ad.fovThickness;
        a1153b07.Color = cf5e86c;
        a1153b07.Visible = f710f2e0ad.enabled and f710f2e0ad.showFov;
        local b2146d, b4709729db = 5, 15;
        a497abe.Top.From = Vector2.new(d8c299.X, d8c299.Y - b2146d);
        a497abe.Top.To = Vector2.new(d8c299.X, d8c299.Y - b2146d - b4709729db);
        a497abe.Bottom.From = Vector2.new(d8c299.X, d8c299.Y + b2146d);
        a497abe.Bottom.To = Vector2.new(d8c299.X, d8c299.Y + b2146d + b4709729db);
        a497abe.Left.From = Vector2.new(d8c299.X - b2146d, d8c299.Y);
        a497abe.Left.To = Vector2.new(d8c299.X - b2146d - b4709729db, d8c299.Y);
        a497abe.Right.From = Vector2.new(d8c299.X + b2146d, d8c299.Y);
        a497abe.Right.To = Vector2.new(d8c299.X + b2146d + b4709729db, d8c299.Y);
        a497abe.Center.From = Vector2.new(d8c299.X - 2, d8c299.Y);
        a497abe.Center.To = Vector2.new(d8c299.X + 2, d8c299.Y);
        for c2b497aa4a, a90d3 in pairs(a497abe) do
            a90d3.Color = cf5e86c;
            a90d3.Visible = f710f2e0ad.showCrosshair
        end;
        c77684cc8f.Visible = false;
        if f710f2e0ad.enabled then
            local d561f8 = ab6a12bc4();
            if d561f8 then
                if f710f2e0ad.showTracer then
                    c77684cc8f.From = d8c299;
                    c77684cc8f.To = Vector2.new(d561f8.screen.X, d561f8.screen.Y);
                    c77684cc8f.Color = cf5e86c;
                    c77684cc8f.Thickness = 2;
                    c77684cc8f.Transparency = 0.5;
                    c77684cc8f.Visible = true
                end;
                local f0fdc0abb = d561f8.part.Position;
                if f710f2e0ad.prediction then
                    f0fdc0abb = f0fdc0abb + d561f8.part.AssemblyLinearVelocity * cc34b68825 * 1.5
                end;
                local a0587ce1c = CFrame.new(c9d05.CFrame.Position, f0fdc0abb);
                c9d05.CFrame = f710f2e0ad.smoothness >= 1 and a0587ce1c or c9d05.CFrame:Lerp(a0587ce1c, f710f2e0ad.smoothness)
            end
        end
    end);
    local f04e5f1ad1 = {enabled = false, range = 150, interval = 0.05, bodyPart = "Head", jobCheck = false, wallCheck = false, aliveCheck = false, combatCheck = false,
        policeLock = false, civilianLock = false, beam = false};
    local d52defa = {["头部"] = "Head",["躯干"] = "Torso",["左臂"] = "LeftArm",["右臂"] = "RightArm",["左腿"] = "LeftLeg",["右腿"] = "RightLeg"};
    local function fb8c0(fd50c9, ef7a1)
        local e1eea1d = Instance.new("Part");
        local e0f6e17 = Instance.new("Part");
        for d01019, ae7c2 in ipairs({e1eea1d, e0f6e17}) do
            ae7c2.Anchored = true;
            ae7c2.CanCollide = false;
            ae7c2.Transparency = 1;
            ae7c2.Size = Vector3.new(0.1, 0.1, 0.1);
            ae7c2.Parent = c64f492
        end;
        e1eea1d.Position = fd50c9;
        e0f6e17.Position = ef7a1;
        local f9c83cb34a = Instance.new("Attachment", e1eea1d);
        local a5959 = Instance.new("Attachment", e0f6e17);
        local d75a55db = Instance.new("Beam", e1eea1d);
        d75a55db.Attachment0 = f9c83cb34a;
        d75a55db.Attachment1 = a5959;
        d75a55db.Width0 = 0.15;
        d75a55db.Width1 = 0.15;
        d75a55db.Color = ColorSequence.new(Color3.fromRGB(180, 200, 255));
        task.delay(0.8, function() pcall(function() e1eea1d:Destroy();
                e0f6e17:Destroy()
            end)
        end)
    end;
    task.spawn(function()
        while true do
            if f04e5f1ad1.enabled and bc61cf016 then
                local e44c4fc8e, d863bd9d30, d75a61 = a46078b8(c4c90d546);
                if d75a61 then
                    bd0d0c21();
                    local d4484e = d75a61.Position;
                    local afed4 = bf7cd3(c4c90d546);
                    for c497b, ded1fa21 in ipairs(cf1c4d:GetPlayers()) do
                        if ded1fa21 ~= c4c90d546 and b3d8a349f(ded1fa21, f04e5f1ad1.policeLock, f04e5f1ad1.civilianLock) and a8055(ded1fa21, f04e5f1ad1.combatCheck)
                            then
                            local b19c3be01, c11f4867, b0655a97 = a46078b8(ded1fa21);
                            if b19c3be01 and c11f4867 and b0655a97 and(not f04e5f1ad1.aliveCheck or c11f4867.Health > 0) then
                                if f04e5f1ad1.jobCheck and bf7cd3(ded1fa21) == afed4 then
                                    continue
                                end;
                                if(b0655a97.Position - d4484e).Magnitude <= f04e5f1ad1.range then
                                    if f04e5f1ad1.wallCheck then
                                        local b45de48b = RaycastParams.new();
                                        b45de48b.FilterDescendantsInstances = {c4c90d546.Character, c64f492.CurrentCamera};
                                        b45de48b.FilterType = Enum.RaycastFilterType.Exclude;
                                        local bf454c42 = c64f492:Raycast(c64f492.CurrentCamera.CFrame.Position, b0655a97.Position - c64f492.CurrentCamera.CFrame.Position,
                                            b45de48b);
                                        if bf454c42 and not bf454c42.Instance:IsDescendantOf(b19c3be01) then
                                            continue
                                        end
                                    end;
                                    pcall(function() bc61cf016:FireServer("damage", {bodyParts = {{f04e5f1ad1.bodyPart, 1}}, shotCode = {d4484e,(b0655a97.Position - d4484e)
                                        .Unit}, pos = b0655a97.Position, target = ded1fa21, damageFactor = 1.5, bulletProofTool = false});
                                        if f04e5f1ad1.beam then
                                            fb8c0(d4484e, b0655a97.Position)
                                        end
                                    end)
                                end
                            end
                        end
                    end
                end
            end;
            task.wait(f04e5f1ad1.interval)
        end
    end);
    local a27a4 = {active = false, size = 10, transparency = 0.7, teamCheck = false, color = "红色", material = "Neon", rainbow = false, checkCorpses = false,
        outline = false, collision = false, glow = false, pulse = false, affectNPC = false};
    local b89c5c6d = {};
    local function fd705bb4e(dac3bbfa0)
        local d5b31a9536 = dac3bbfa0 and dac3bbfa0:FindFirstChild("HumanoidRootPart");
        if not d5b31a9536 then
            return
        end;
        local c3f495c0 = b89c5c6d[d5b31a9536];
        if c3f495c0 then
            d5b31a9536.Size = c3f495c0.Size;
            d5b31a9536.Transparency = c3f495c0.Transparency;
            d5b31a9536.Material = c3f495c0.Material;
            d5b31a9536.CanCollide = c3f495c0.CanCollide;
            d5b31a9536.Color = c3f495c0.Color
        end;
        local de21b12b00 = d5b31a9536:FindFirstChild("NF_HitboxHighlight");
        if de21b12b00 then
            de21b12b00:Destroy()
        end;
        local b3a93d4 = d5b31a9536:FindFirstChild("NF_HitboxLight");
        if b3a93d4 then
            b3a93d4:Destroy()
        end
    end;
    local function aea6457f71(a8e70f2b)
        local b591c205 = a8e70f2b and a8e70f2b:FindFirstChild("HumanoidRootPart");
        if not b591c205 then
            return
        end;
        if not b89c5c6d[b591c205] then
            b89c5c6d[b591c205] = {Size = b591c205.Size, Transparency = b591c205.Transparency, Material = b591c205.Material, CanCollide = b591c205.CanCollide,
                Color = b591c205.Color}
        end;
        if not a27a4.active then
            fd705bb4e(a8e70f2b);
            return
        end;
        local c0ef34 = a8e70f2b:FindFirstChildOfClass("Humanoid");
        if a27a4.checkCorpses and c0ef34 and c0ef34.Health <= 0 then
            fd705bb4e(a8e70f2b);
            return
        end;
        local d6142f027 = a27a4.size;
        if a27a4.pulse then
            d6142f027 = d6142f027 *(math.sin(tick() * 2) * 0.2 + 1)
        end;
        b591c205.Size = Vector3.new(d6142f027, d6142f027, d6142f027);
        b591c205.Transparency = a27a4.transparency;
        b591c205.Material = Enum.Material[a27a4.material] or Enum.Material.Neon;
        b591c205.CanCollide = a27a4.collision;
        b591c205.Color = a27a4.rainbow and f6d22ea3(5) or fe23e3861(a27a4.color);
        if a27a4.outline then
            local d338ac = b591c205:FindFirstChild("NF_HitboxHighlight") or Instance.new("Highlight");
            d338ac.Name = "NF_HitboxHighlight";
            d338ac.FillTransparency = 1;
            d338ac.OutlineColor = b591c205.Color;
            d338ac.OutlineTransparency = a27a4.transparency;
            d338ac.Parent = b591c205
        else
            local e8f05e11f = b591c205:FindFirstChild("NF_HitboxHighlight");
            if e8f05e11f then
                e8f05e11f:Destroy()
            end
        end;
        if a27a4.glow then
            local d7471de5 = b591c205:FindFirstChild("NF_HitboxLight") or Instance.new("PointLight");
            d7471de5.Name = "NF_HitboxLight";
            d7471de5.Brightness = 5;
            d7471de5.Range = 15;
            d7471de5.Color = b591c205.Color;
            d7471de5.Parent = b591c205
        else
            local b532ea0 = b591c205:FindFirstChild("NF_HitboxLight");
            if b532ea0 then
                b532ea0:Destroy()
            end
        end
    end;
    a9edc33.Heartbeat:Connect(function()
        for ce986, c4a3b92552 in ipairs(cf1c4d:GetPlayers()) do
            if c4a3b92552 ~= c4c90d546 and c4a3b92552.Character then
                if a27a4.teamCheck and c4c90d546.Team and c4a3b92552.Team == c4c90d546.Team then
                    fd705bb4e(c4a3b92552.Character)
                else
                    aea6457f71(c4a3b92552.Character)
                end
            end
        end;
        if a27a4.affectNPC then
            for fe7a2, cdee459 in ipairs(c64f492:GetDescendants()) do
                if cdee459:IsA("Model") and cdee459:FindFirstChildOfClass("Humanoid") and not cf1c4d:GetPlayerFromCharacter(cdee459) then
                    aea6457f71(cdee459)
                end
            end
        end
    end);
    local ca7c43d7e8 = {enabled = false, name = true, distance = true, health = true, highlight = true, tracer = false, tracerOrigin = "屏幕底部", showFugitive = true,
        selectedTeams = {Chef = true, Civilian = true, Delivery = true, Farmer = true, Fire = true, Police = true, Medical = true, Prisoner = true,["Road Service"] = true,
        Transit = true}, trackers = {}};
    local da837b37 = {Chef = "厨师", Civilian = "平民", Delivery = "配送员", Farmer = "农民", Fire = "消防员", Police = "警察", Medical = "医护人员", Prisoner = "囚犯",["Road Service"] = "道路服务",
        Transit = "交通"};
    local a27e61 = {Chef = Color3.fromRGB(249, 160, 6), Civilian = Color3.fromRGB(100, 200, 255), Delivery = Color3.fromRGB(250, 178, 55), Farmer = Color3.fromRGB(50,
        200, 145), Fire = Color3.fromRGB(255, 50, 50), Police = Color3.fromRGB(50, 100, 255), Medical = Color3.fromRGB(65, 219, 240), Prisoner = Color3.fromRGB(174,
        225, 231),["Road Service"] = Color3.fromRGB(251, 197, 104), Transit = Color3.fromRGB(100, 255, 255)};
    local function ee581(f12e51bb7f)
        return f12e51bb7f.Team and f12e51bb7f.Team.Name == "Civilian" and(f12e51bb7f:GetAttribute("CombatMode") or f12e51bb7f:GetAttribute("Pursuit"))
    end;
    local function bd4ecb3b(cc7bc4)
        if not ca7c43d7e8.enabled or cc7bc4 == c4c90d546 or not cc7bc4.Character then
            return false
        end;
        if ca7c43d7e8.showFugitive and ee581(cc7bc4) then
            return true
        end;
        local f4f6c05 = cc7bc4.Team and cc7bc4.Team.Name;
        return f4f6c05 and ca7c43d7e8.selectedTeams[f4f6c05] == true
    end;
    local function cf5cc71(bdf28de58)
        local f12610892 = ca7c43d7e8.trackers[bdf28de58];
        if not f12610892 then
            return
        end;
        for c2425c68, ef81e99cb in pairs(f12610892) do
            pcall(function()
                if typeof(ef81e99cb) == "RBXScriptConnection" then
                    ef81e99cb:Disconnect()
                elseif typeof(ef81e99cb) == "Instance" then
                    ef81e99cb:Destroy()
                elseif type(ef81e99cb) == "userdata" and ef81e99cb.Remove then
                    ef81e99cb:Remove()
                end
            end)
        end;
        ca7c43d7e8.trackers[bdf28de58] = nil
    end;
    local function ad58a09afb(fb56c) cf5cc71(fb56c);
        if not bd4ecb3b(fb56c) then
            return
        end;
        local d100eaf = fb56c.Character;
        local b28e024 = d100eaf and d100eaf:FindFirstChild("HumanoidRootPart");
        if not b28e024 then
            return
        end;
        local f7db3fa = b7f7b92 or ba62d();
        if not f7db3fa then
            return
        end;
        local a31096645 = Instance.new("BillboardGui");
        a31096645.Name = "PlayerESP_" .. fb56c.Name;
        a31096645.AlwaysOnTop = true;
        a31096645.Size = UDim2.new(4, 0, 4, 0);
        a31096645.StudsOffset = Vector3.new(0, 3, 0);
        a31096645.Adornee = b28e024;
        a31096645.Parent = f7db3fa;
        local ba6089fbbe = Instance.new("Frame");
        ba6089fbbe.BackgroundTransparency = 1;
        ba6089fbbe.Size = UDim2.fromScale(1, 1);
        ba6089fbbe.Parent = a31096645;
        local c2f16cd4 = Instance.new("TextLabel");
        c2f16cd4.Size = UDim2.new(1, 0, 0.5, 0);
        c2f16cd4.BackgroundTransparency = 1;
        c2f16cd4.Font = Enum.Font.SourceSansBold;
        c2f16cd4.TextSize = 14;
        c2f16cd4.TextStrokeTransparency = 0.5;
        c2f16cd4.Parent = ba6089fbbe;
        local b80b9 = Instance.new("TextLabel");
        b80b9.Size = UDim2.new(1, 0, 0.5, 0);
        b80b9.Position = UDim2.new(0, 0, 0.5, 0);
        b80b9.BackgroundTransparency = 1;
        b80b9.Font = Enum.Font.SourceSans;
        b80b9.TextSize = 12;
        b80b9.TextStrokeTransparency = 0.5;
        b80b9.Parent = ba6089fbbe;
        local aa39d8 = Instance.new("Highlight");
        aa39d8.Name = "PlayerESP_Highlight";
        aa39d8.Adornee = d100eaf;
        aa39d8.FillTransparency = 0.7;
        aa39d8.OutlineTransparency = 0;
        aa39d8.Parent = f7db3fa;
        local a905eeed0 = Drawing.new("Line");
        a905eeed0.Thickness = 1;
        a905eeed0.Transparency = 0.5;
        a905eeed0.Visible = false;
        local e0d38923d = a9edc33.Heartbeat:Connect(function()
            if not bd4ecb3b(fb56c) or not fb56c.Character or not b28e024.Parent then
                a905eeed0.Visible = false;
                if a31096645.Parent then
                    a31096645.Enabled = false
                end;
                return
            end;
            a31096645.Enabled = true;
            local aa6a0c5c46 = ca7c43d7e8.showFugitive and ee581(fb56c);
            local fbba7 = fb56c.Team and fb56c.Team.Name;
            local ed5107 = aa6a0c5c46 and Color3.fromRGB(255, 0, 0) or a27e61[fbba7] or Color3.fromRGB(23, 232, 155);
            local f22054 = aa6a0c5c46 and "逃犯" or da837b37[fbba7] or(fbba7 or "未知");
            c2f16cd4.Text = "[" .. f22054 .. "] " .. fb56c.Name;
            c2f16cd4.TextColor3 = ed5107;
            c2f16cd4.Visible = ca7c43d7e8.name;
            aa39d8.FillColor = ed5107;
            aa39d8.OutlineColor = ed5107;
            aa39d8.Enabled = ca7c43d7e8.highlight;
            local f17fb4, bb540ded = a46078b8(fb56c);
            local d12a25, db3cf94fa, e0faa4 = a46078b8(c4c90d546);
            local a7ddbfb46 = {};
            if ca7c43d7e8.distance and e0faa4 then
                table.insert(a7ddbfb46, string.format("%.1f",(e0faa4.Position - b28e024.Position).Magnitude))
            end;
            if ca7c43d7e8.health and bb540ded then
                table.insert(a7ddbfb46, tostring(math.floor(bb540ded.Health)))
            end;
            b80b9.Text = # a7ddbfb46 > 0 and("[" .. table.concat(a7ddbfb46, "/") .. "]") or "";
            b80b9.TextColor3 = ed5107;
            b80b9.Visible = ca7c43d7e8.distance or ca7c43d7e8.health;
            local b673785fd0 = c64f492.CurrentCamera;
            if ca7c43d7e8.tracer and b673785fd0 then
                local b14d1c500, e969d = b673785fd0:WorldToViewportPoint(b28e024.Position);
                if e969d then
                    local a720981433 = b673785fd0.ViewportSize;
                    if ca7c43d7e8.tracerOrigin == "屏幕中心" then
                        a905eeed0.From = Vector2.new(a720981433.X / 2, a720981433.Y / 2)
                    elseif ca7c43d7e8.tracerOrigin == "屏幕顶部" then
                        a905eeed0.From = Vector2.new(a720981433.X / 2, 0)
                    else
                        a905eeed0.From = Vector2.new(a720981433.X / 2, a720981433.Y)
                    end;
                    a905eeed0.To = Vector2.new(b14d1c500.X, b14d1c500.Y);
                    a905eeed0.Color = ed5107;
                    a905eeed0.Visible = true
                else
                    a905eeed0.Visible = false
                end
            else
                a905eeed0.Visible = false
            end
        end);
        ca7c43d7e8.trackers[fb56c] = {bill = a31096645, highlight = aa39d8, tracer = a905eeed0, update = e0d38923d}
    end;
    local function ee375a()
        for e0d9515ed8 in pairs(ca7c43d7e8.trackers) do
            if not bd4ecb3b(e0d9515ed8) then
                cf5cc71(e0d9515ed8)
            end
        end;
        if ca7c43d7e8.enabled then
            for ee1f31ab, d05ca8 in ipairs(cf1c4d:GetPlayers()) do
                if d05ca8 ~= c4c90d546 and bd4ecb3b(d05ca8) and not ca7c43d7e8.trackers[d05ca8] then
                    ad58a09afb(d05ca8)
                end
            end
        end
    end;
    cf1c4d.PlayerAdded:Connect(function(cd0c724) cd0c724.CharacterAdded:Connect(function() task.wait(0.5);
            if ca7c43d7e8.enabled then
                ad58a09afb(cd0c724)
            end
        end)
    end);
    cf1c4d.PlayerRemoving:Connect(cf5cc71);
    a9edc33.Heartbeat:Connect(function()
        if ca7c43d7e8.enabled then
            ee375a()
        end
    end);
    local dbc933 = {range = 200, delay = 0.5, combatCheck = false, teleport = false};
    local ef5be;
    local function e8ed7addd()
        if ef5be then
            return
        end;
        ef5be = task.spawn(function()
            while d52d79719.autoCuff do
                local f6c6fb, eff261, fbc45e01 = a46078b8(c4c90d546);
                if fbc45e01 and dfca1e2 then
                    for bc1b5, f1936f710a in ipairs(cf1c4d:GetPlayers()) do
                        if f1936f710a ~= c4c90d546 and fff8552dd2(f1936f710a) and a8055(f1936f710a, dbc933.combatCheck) then
                            local f028fb474, e657b, baf58f585 = a46078b8(f1936f710a);
                            if baf58f585 and(baf58f585.Position - fbc45e01.Position).Magnitude <= dbc933.range then
                                pcall(function() dfca1e2:InvokeServer("handcuff", f1936f710a, false)
                                end)
                            end
                        end
                    end;
                    if dbc933.teleport then
                        local fca2d9df6d, d5f7df89;
                        for e1062e, e19e0db3 in ipairs(cf1c4d:GetPlayers()) do
                            if e19e0db3 ~= c4c90d546 and e19e0db3.Team and e19e0db3.Team.Name == "Civilian" and(e19e0db3:GetAttribute("WantedLevel") or 0) > 0 then
                                local f2198, b94f3fb7, fb5da = a46078b8(e19e0db3);
                                if fb5da then
                                    local c5b03 =(fb5da.Position - fbc45e01.Position).Magnitude;
                                    if c5b03 <= dbc933.range and(not d5f7df89 or c5b03 < d5f7df89) then
                                        fca2d9df6d, d5f7df89 = e19e0db3, c5b03
                                    end
                                end
                            end
                        end;
                        if fca2d9df6d then
                            local ad7f760bb, e2375, b19b2c0ebb = a46078b8(fca2d9df6d);
                            if b19b2c0ebb then
                                fbc45e01.CFrame = CFrame.new(b19b2c0ebb.Position - b19b2c0ebb.CFrame.LookVector * 3)
                            end
                        end
                    end
                end;
                task.wait(dbc933.delay)
            end;
            ef5be = nil
        end)
    end;
    local e6db424cc = {walkEnabled = false, walkSpeed = 200, jumpEnabled = false, jumpPower = 50, jumpMultiplier = 1, infiniteJump = false, flyEnabled = false,
        flySpeed = 12, flyMode = "物理", noclip = false};
    local f965c3 = {walkConn = nil, jumpConn = nil, flyConn = nil, bodyVelocity = nil, bodyGyro = nil, noclipConn = nil, collisionCache = {}};
    local c355e27e5;
    local f297e5723;
    local c2c6c7 = false;
    local afc8ec92d5 = false;
    local d2d4282 = UDim2.new(0, 100, 0.5, - 25);
    local f300c;
    local f13a1f965;
    local a8683 = nil;
    pcall(function() a8683 = require(c4c90d546.PlayerScripts:WaitForChild("PlayerModule", 3)):GetControls()
    end);
    local function c30415b249()
        if f965c3.walkConn then
            f965c3.walkConn:Disconnect();
            f965c3.walkConn = nil
        end
    end;
    local function ecb244() c30415b249();
        if not e6db424cc.walkEnabled then
            return
        end;
        f965c3.walkConn = a9edc33.Heartbeat:Connect(function()
            local c0aed5956, ffb97d9 = a46078b8(c4c90d546);
            if ffb97d9 and e6db424cc.walkEnabled then
                ffb97d9.WalkSpeed = e6db424cc.walkSpeed
            end
        end)
    end;
    local function d5140873d(dd4d56a3)
        if not dd4d56a3 then
            return false
        end;
        local f6507322df = dd4d56a3:GetState();
        return f6507322df == Enum.HumanoidStateType.Landed or f6507322df == Enum.HumanoidStateType.Running or f6507322df == Enum.HumanoidStateType.RunningNoPhysics
    end;
    local function f26e4314()
        if f965c3.jumpConn then
            f965c3.jumpConn:Disconnect();
            f965c3.jumpConn = nil
        end
    end;
    local function b694298() f26e4314();
        if not e6db424cc.jumpEnabled then
            return
        end;
        f965c3.jumpConn = d4941.JumpRequest:Connect(function()
            if not e6db424cc.jumpEnabled then
                return
            end;
            local c4937db69b, c3302, faa510ac = a46078b8(c4c90d546);
            if not c3302 or not faa510ac or c3302.Health <= 0 then
                return
            end;
            if not e6db424cc.infiniteJump and not d5140873d(c3302) then
                return
            end;
            local b0587300f = e6db424cc.jumpPower * e6db424cc.jumpMultiplier * 0.1;
            faa510ac.CFrame = faa510ac.CFrame + Vector3.new(0, b0587300f, 0)
        end)
    end;
    local function afc7b7()
        if f965c3.flyConn then
            f965c3.flyConn:Disconnect();
            f965c3.flyConn = nil
        end;
        if f965c3.bodyVelocity then
            f965c3.bodyVelocity:Destroy();
            f965c3.bodyVelocity = nil
        end;
        if f965c3.bodyGyro then
            f965c3.bodyGyro:Destroy();
            f965c3.bodyGyro = nil
        end;
        local d85eb7, e508863652 = a46078b8(c4c90d546);
        if e508863652 then
            e508863652.PlatformStand = false;
            e508863652.AutoRotate = true
        end
    end;
    local function cdefd6()
        if f965c3.flyConn then
            f965c3.flyConn:Disconnect();
            f965c3.flyConn = nil
        end;
        local b5bd7, a859cf41 = a46078b8(c4c90d546);
        if a859cf41 then
            a859cf41.AutoRotate = true
        end
    end;
    local function c4846c5274()
        if not f297e5723 then
            return
        end;
        f297e5723.Text = e6db424cc.flyEnabled and "飞行: 开" or "飞行: 关";
        f297e5723.TextColor3 = e6db424cc.flyEnabled and Color3.fromRGB(23, 232, 155) or Color3.fromRGB(255, 0, 0)
    end;
    local function f287da9() afc7b7();
        cdefd6();
        e6db424cc.flyEnabled = false;
        c4846c5274()
    end;
    local function cc6ad947() afc7b7();
        cdefd6();
        local c3537, d72b9, b488ccdf30 = a46078b8(c4c90d546);
        if not b488ccdf30 or not d72b9 then
            return
        end;
        e6db424cc.flyEnabled = true;
        d72b9.AutoRotate = false;
        f965c3.flyConn = a9edc33.RenderStepped:Connect(function(f62cdb5)
            if not e6db424cc.flyEnabled or e6db424cc.flyMode ~= "传送" then
                return
            end;
            local a06c13f1f, f7f669e8f, cf8d14ecc = a46078b8(c4c90d546);
            local bb47a = c64f492.CurrentCamera;
            if not cf8d14ecc or not f7f669e8f or not bb47a then
                return
            end;
            local a8b8be = a8683 and a8683:GetMoveVector() or Vector3.zero;
            local cc3d9012dc = bb47a.CFrame.LookVector * - a8b8be.Z + bb47a.CFrame.RightVector * a8b8be.X;
            local f302c = 0;
            if d4941:IsKeyDown(Enum.KeyCode.Space) then
                f302c = 1
            elseif d4941:IsKeyDown(Enum.KeyCode.LeftControl) then
                f302c = - 1
            end;
            local e04124100 =(cc3d9012dc + Vector3.new(0, f302c, 0)) * e6db424cc.flySpeed * f62cdb5;
            cf8d14ecc.CFrame = cf8d14ecc.CFrame + e04124100;
            cf8d14ecc.AssemblyLinearVelocity = Vector3.zero;
            cf8d14ecc.AssemblyAngularVelocity = Vector3.zero;
            f7f669e8f:ChangeState(Enum.HumanoidStateType.Climbing)
        end);
        c4846c5274()
    end;
    local function c2f46cd39() cdefd6();
        afc7b7();
        local c022254, ef3cc6d, d6426a = a46078b8(c4c90d546);
        if not d6426a or not ef3cc6d then
            return
        end;
        e6db424cc.flyEnabled = true;
        local f4a517569a = Instance.new("BodyVelocity");
        f4a517569a.Name = "NFPlayerFlyVelocity";
        f4a517569a.MaxForce = Vector3.new(9000000000, 9000000000, 9000000000);
        f4a517569a.Velocity = Vector3.zero;
        f4a517569a.Parent = d6426a;
        f965c3.bodyVelocity = f4a517569a;
        local f5be01bc95 = Instance.new("BodyGyro");
        f5be01bc95.Name = "NFPlayerFlyGyro";
        f5be01bc95.MaxTorque = Vector3.new(9000000000, 9000000000, 9000000000);
        f5be01bc95.P = 90000;
        f5be01bc95.Parent = d6426a;
        f965c3.bodyGyro = f5be01bc95;
        ef3cc6d.PlatformStand = true;
        ef3cc6d.AutoRotate = false;
        f965c3.flyConn = a9edc33.RenderStepped:Connect(function()
            if not e6db424cc.flyEnabled or e6db424cc.flyMode ~= "物理" then
                return
            end;
            local af13af3c8f, d6e74b57d, ac05c = a46078b8(c4c90d546);
            local a8bff1 = c64f492.CurrentCamera;
            if not ac05c or not d6e74b57d or not a8bff1 then
                return
            end;
            if f965c3.bodyVelocity and f965c3.bodyGyro then
                local fd116805 = a8683 and a8683:GetMoveVector() or Vector3.zero;
                local fe8be5 = a8bff1.CFrame.LookVector * - fd116805.Z + a8bff1.CFrame.RightVector * fd116805.X;
                local ecef8d2f = 0;
                if d4941:IsKeyDown(Enum.KeyCode.Space) then
                    ecef8d2f = 1
                elseif d4941:IsKeyDown(Enum.KeyCode.LeftControl) then
                    ecef8d2f = - 1
                end;
                f965c3.bodyVelocity.Velocity =(fe8be5 + Vector3.new(0, ecef8d2f, 0)) * e6db424cc.flySpeed;
                f965c3.bodyGyro.CFrame = a8bff1.CFrame
            end
        end);
        c4846c5274()
    end;
    local function bb868a62f1()
        if e6db424cc.flyMode == "物理" then
            c2f46cd39()
        else
            cc6ad947()
        end
    end;
    local function c1d5f0483()
        if f300c then
            f300c:Disconnect();
            f300c = nil
        end;
        if c355e27e5 then
            c355e27e5:Destroy();
            c355e27e5 = nil;
            f297e5723 = nil
        end
    end;
    local function b1503() c1d5f0483();
        if not c2c6c7 then
            return
        end;
        c355e27e5 = Instance.new("ScreenGui");
        c355e27e5.Name = "PlayerFlyQuickSwitch";
        c355e27e5.ResetOnSpawn = false;
        c355e27e5.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
        c355e27e5.Parent = b7f7b92 or ba62d();
        f297e5723 = Instance.new("TextButton");
        f297e5723.Name = "PlayerFlyButton";
        f297e5723.Size = UDim2.new(0, 80, 0, 35);
        f297e5723.Position = d2d4282;
        f297e5723.BackgroundColor3 = Color3.fromRGB(14, 18, 23);
        f297e5723.BackgroundTransparency = 0.4;
        f297e5723.BorderSizePixel = 0;
        f297e5723.Font = Enum.Font.GothamSemibold;
        f297e5723.TextSize = 12;
        f297e5723.TextWrapped = true;
        f297e5723.Active = not afc8ec92d5;
        f297e5723.Draggable = not afc8ec92d5;
        f297e5723.Selectable = not afc8ec92d5;
        f297e5723.Parent = c355e27e5;
        local fbdf8d = Instance.new("UICorner");
        fbdf8d.CornerRadius = UDim.new(0, 8);
        fbdf8d.Parent = f297e5723;
        local e95d1 = Instance.new("UIStroke");
        e95d1.Name = "RainbowStroke";
        e95d1.Thickness = 1.5;
        e95d1.Parent = f297e5723;
        f300c = a9edc33.RenderStepped:Connect(function()
            if e95d1.Parent then
                e95d1.Color = f6d22ea3(5)
            end
        end);
        c4846c5274();
        f297e5723.MouseButton1Click:Connect(function()
            if e6db424cc.flyEnabled then
                f287da9()
            else
                bb868a62f1()
            end;
            if f13a1f965 and type(f13a1f965.SetState) == "function" then
                f13a1f965:SetState(e6db424cc.flyEnabled)
            end
        end);
        f297e5723:GetPropertyChangedSignal("Position"):Connect(function()
            if not afc8ec92d5 then
                d2d4282 = f297e5723.Position
            end
        end)
    end;
    local function e1fd21()
        for e620d934c9, ace5d4f9 in pairs(f965c3.collisionCache) do
            if e620d934c9 and e620d934c9.Parent then
                pcall(function() e620d934c9.CanCollide = ace5d4f9
                end)
            end
        end;
        f965c3.collisionCache = {}
    end;
    local function c22b2fa()
        if f965c3.noclipConn then
            f965c3.noclipConn:Disconnect();
            f965c3.noclipConn = nil
        end;
        e1fd21()
    end;
    local function a1cdc17044() c22b2fa();
        if not e6db424cc.noclip then
            return
        end;
        f965c3.noclipConn = a9edc33.Stepped:Connect(function()
            if not e6db424cc.noclip then
                return
            end;
            local f96213ca = c4c90d546.Character;
            if not f96213ca then
                return
            end;
            for e9377ff19, ace09fad65 in ipairs(f96213ca:GetDescendants()) do
                if ace09fad65:IsA("BasePart") then
                    if f965c3.collisionCache[ace09fad65] == nil then
                        f965c3.collisionCache[ace09fad65] = ace09fad65.CanCollide
                    end;
                    ace09fad65.CanCollide = false
                end
            end
        end)
    end;
    c4c90d546.CharacterAdded:Connect(function() task.wait(0.5);
        f965c3.collisionCache = {};
        if e6db424cc.walkEnabled then
            ecb244()
        end;
        if e6db424cc.jumpEnabled then
            b694298()
        end;
        if e6db424cc.noclip then
            a1cdc17044()
        end;
        if e6db424cc.flyEnabled then
            local a2a8913f6 = e6db424cc.flyMode;
            e6db424cc.flyEnabled = false;
            task.wait(0.2);
            e6db424cc.flyMode = a2a8913f6;
            bb868a62f1()
        end
    end);
    local d66fc1a = {active = false, speed = 50, bv = nil, bg = nil, conn = nil};
    local beddc;
    local f608907e;
    local b2d2688d6 = false;
    local e1467 = false;
    local a5217 = UDim2.new(0, 10, 0.5, - 25);
    local bd9ed7cde;
    local function d84f9d()
        if f608907e then
            f608907e.Text = d66fc1a.active and "飞车: 开" or "飞车: 关";
            f608907e.TextColor3 = d66fc1a.active and Color3.fromRGB(23, 232, 155) or Color3.fromRGB(255, 0, 0)
        end
    end;
    local function ae621c74() d66fc1a.active = false;
        if d66fc1a.conn then
            d66fc1a.conn:Disconnect();
            d66fc1a.conn = nil
        end;
        if d66fc1a.bv then
            d66fc1a.bv:Destroy();
            d66fc1a.bv = nil
        end;
        if d66fc1a.bg then
            d66fc1a.bg:Destroy();
            d66fc1a.bg = nil
        end;
        d84f9d()
    end;
    local function e7d1b9dcc6()
        local aeb10, b9b2c4, a9a700eb6 = a46078b8(c4c90d546);
        if not a9a700eb6 then
            return
        end;
        ae621c74();
        d66fc1a.active = true;
        d66fc1a.bv = Instance.new("BodyVelocity");
        d66fc1a.bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge);
        d66fc1a.bv.Parent = a9a700eb6;
        d66fc1a.bg = Instance.new("BodyGyro");
        d66fc1a.bg.MaxTorque = Vector3.new(math.huge, math.huge, math.huge);
        d66fc1a.bg.Parent = a9a700eb6;
        d66fc1a.conn = a9edc33.Heartbeat:Connect(function()
            local a32521d84 = c64f492.CurrentCamera;
            if d66fc1a.active and a32521d84 and d66fc1a.bv and d66fc1a.bg then
                d66fc1a.bg.CFrame = a32521d84.CFrame;
                d66fc1a.bv.Velocity = a32521d84.CFrame.LookVector * d66fc1a.speed
            end
        end);
        d84f9d()
    end;
    local function c40565e05()
        if bd9ed7cde then
            bd9ed7cde:Disconnect();
            bd9ed7cde = nil
        end;
        if beddc then
            beddc:Destroy();
            beddc = nil;
            f608907e = nil
        end
    end;
    local function f8ba5da() c40565e05();
        if not b2d2688d6 then
            return
        end;
        beddc = Instance.new("ScreenGui");
        beddc.Name = "VehicleFlyQuickSwitch";
        beddc.ResetOnSpawn = false;
        beddc.Parent = b7f7b92 or ba62d();
        f608907e = Instance.new("TextButton");
        f608907e.Size = UDim2.new(0, 80, 0, 35);
        f608907e.Position = a5217;
        f608907e.BackgroundColor3 = Color3.fromRGB(14, 18, 23);
        f608907e.BackgroundTransparency = 0.4;
        f608907e.BorderSizePixel = 0;
        f608907e.Font = Enum.Font.GothamSemibold;
        f608907e.TextSize = 12;
        f608907e.Parent = beddc;
        f608907e.Active = not e1467;
        f608907e.Draggable = not e1467;
        local dfdfac8 = Instance.new("UICorner", f608907e);
        dfdfac8.CornerRadius = UDim.new(0, 8);
        local cb5a115 = Instance.new("UIStroke", f608907e);
        cb5a115.Thickness = 1.5;
        bd9ed7cde = a9edc33.RenderStepped:Connect(function()
            if cb5a115.Parent then
                cb5a115.Color = f6d22ea3(5)
            end
        end);
        d84f9d();
        f608907e.MouseButton1Click:Connect(function()
            if d66fc1a.active then
                ae621c74()
            else
                e7d1b9dcc6()
            end
        end);
        f608907e:GetPropertyChangedSignal("Position"):Connect(function()
            if not e1467 then
                a5217 = f608907e.Position
            end
        end)
    end;
    local f136211c = false;
    local a3873c8c94;
    pcall(function()
        local aa764e71af = require(c553a.Modules.Algorithms);
        a3873c8c94 = aa764e71af.getSpeedLimitAtPos;
        aa764e71af.getSpeedLimitAtPos = function(...)
            if f136211c then
                return 9999
            end;
            return a3873c8c94(...)
        end
    end);
    local function e939ab()
        if b8e695 then
            pcall(function() b8e695:Destroy()
            end);
            b8e695 = nil
        end;
        b8e695 = b72201;
        f8541201f6 = true;
        pcall(function()
            if getgenv().__NFSCALE_CONN then
                pcall(function() getgenv().__NFSCALE_CONN:Disconnect()
                end);
                getgenv().__NFSCALE_CONN = nil
            end;
            local bfc11d75a = workspace.CurrentCamera;
            local a3416947e2 = function()
                local a6bedd3 = workspace.CurrentCamera;
                if not a6bedd3 then
                    return
                end;
                local d37918d = a6bedd3.ViewportSize;
                if d37918d.X < 1 or d37918d.Y < 1 then
                    return
                end;
                local ff2fdd27 = math.min(d37918d.X / 1330, d37918d.Y / 790);
                ff2fdd27 = math.clamp(ff2fdd27, 0.48, 1);
                if type(b8e695.SetDPIScale) == "function" then
                    b8e695:SetDPIScale(ff2fdd27)
                elseif type(d2f6601.SetUIScale) == "function" then
                    d2f6601:SetUIScale(ff2fdd27)
                elseif d2f6601 and d2f6601.UIScaleObj then
                    d2f6601.UIScaleObj.Scale = ff2fdd27
                end
            end;
            a3416947e2();
            task.delay(1.1, a3416947e2);
            task.delay(2.6, a3416947e2);
            if bfc11d75a then
                getgenv().__NFSCALE_CONN = bfc11d75a:GetPropertyChangedSignal("ViewportSize"):Connect(function() task.wait(0.3);
                    a3416947e2()
                end)
            end
        end);
        local e27212703 = b8e695.Parent;
        if e27212703 then
            local function a67ec580e2(cd665d3)
                if cd665d3:IsA("TextLabel") or cd665d3:IsA("TextButton") then
                    if cd665d3.Font ~= Enum.Font.Code then
                        cd665d3.Font = Enum.Font.PermanentMarker
                    end
                end
            end;
            for fa2af, df87a5de3 in ipairs(e27212703:GetDescendants()) do
                a67ec580e2(df87a5de3)
            end;
            e27212703.DescendantAdded:Connect(a67ec580e2)
        end;
        local a538993d08 = b8e695:Tag({Title = "当前时间: 00:00:00", Icon = "clock", Color = Color3.fromHex("#FFFFFF"), Border = true});
        local d53b07a9 = 0;
        a9edc33.Heartbeat:Connect(function()
            if tick() - d53b07a9 >= 0.1 then
                a538993d08:SetTitle("当前时间: " .. os.date("!%H:%M:%S", os.time() + 28800));
                d53b07a9 = tick()
            end
        end);
        b8e695:EditOpenButton({Title = cf4f6a or(c5cb55210e .. "<font color='#00E5FF'>" .. tostring(aa862b12.ver or "1.0") .. "</font>"), Icon = "crown",
            CornerRadius = UDim.new(1, 16), StrokeThickness = 1.5, Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromHex("26D6ED")),
            ColorSequenceKeypoint.new(0.3, Color3.fromHex("74E5F4")), ColorSequenceKeypoint.new(0.6, Color3.fromHex("C6EAEF")), ColorSequenceKeypoint.new(1, Color3.fromHex("CEEDF1")
            )}), Draggable = true});
        local ea72fc = b8e695.UIElements.Main;
        if ea72fc then
            local a1435fe = Instance.new("UIStroke");
            a1435fe.Name = "MainBorder";
            a1435fe.Thickness = 3;
            a1435fe.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
            a1435fe.LineJoinMode = Enum.LineJoinMode.Round;
            a1435fe.Enabled = b3a222e576.borderEnabled;
            a1435fe.Parent = ea72fc;
            local adbbf46 = Instance.new("UIGradient");
            adbbf46.Name = "BorderGradient";
            adbbf46.Parent = a1435fe;
            eb2ab02(nil, b3a222e576.isBorderRainbow ~= false)
        end;
        local c4e099 = b8e695:Tab({Title = "主页", Icon = "home", Locked = false});
        c4e099:Paragraph({Title = "NF", Desc = "NF 精简版", Image = "zap", ImageSize = 32});
        c4e099:Paragraph({Title = "玩家", Desc = "当前服务器ID: " .. game.PlaceId, Image = "users", ImageSize = 32});
        local d36155bc = b8e695:Tab({Title = "UI设置", Icon = "settings", Locked = false});
        d36155bc:Paragraph({Title = "安全提示", Desc = "官方服务器建议用小号，先只开自动化和界面辅助；自瞄、透视、传送这类容易被举报，别一次全开。私人服再放开。", Image = "shield", ImageSize = 32});
        d36155bc:Toggle({Title = "自定义光标", Value = false, Callback = function(bf49c21) pcall(function()
                if type(b8e695.ToggleCustomCursor) == "function" then
                    b8e695:ToggleCustomCursor(bf49c21)
                end
            end)
        end});
        local b32e55c1 = d36155bc:Toggle({Title = "在线面板", Value = false, Callback = function(a8b2d4a0) pcall(function()
                local be676 = c895ab().__NF_PANEL;
                if typeof(be676) == "Instance" then
                    be676.Visible = a8b2d4a0
                end
            end)
        end});
        c895ab().__NF_PANEL_TG = b32e55c1;
        d36155bc:Dropdown({Title = "通知位置", Values = {"左", "右"}, Value = "右", Callback = function(e811e9e) pcall(function()
                if type(d2f6601.SetNotifySide) == "function" then
                    d2f6601:SetNotifySide(e811e9e == "左" and "Left" or "Right")
                elseif type(d2f6601.SetNotificationLower) == "function" then
                    d2f6601:SetNotificationLower(e811e9e == "左")
                end
            end)
        end});
        d36155bc:Dropdown({Title = "DPI缩放", Values = {"50%", "75%", "100%", "125%", "150%", "175%", "200%"}, Value = "100%", Callback = function(deedb)
            local e14b121f3d = tonumber(deedb:gsub("%%", ""));
            if e14b121f3d then
                pcall(function()
                    if type(b8e695.SetDPIScale) == "function" then
                        b8e695:SetDPIScale(e14b121f3d / 100)
                    elseif type(d2f6601.SetUIScale) == "function" then
                        d2f6601:SetUIScale(e14b121f3d / 100)
                    elseif d2f6601 and d2f6601.UIScaleObj then
                        d2f6601.UIScaleObj.Scale = e14b121f3d / 100
                    end
                end)
            end
        end});
        d36155bc:Keybind({Title = "菜单按键", Value = "RightShift", Callback = function(e245c704) b8e695:SetToggleKey(Enum.KeyCode[e245c704])
        end});
        d36155bc:Divider();
        d36155bc:Toggle({Title = "随机背景图", Value = b3a222e576.randomBg, Callback = function(e531984b) b3a222e576.randomBg = e531984b;
            cae80fa842()
        end});
        d36155bc:Divider();
        d36155bc:Toggle({Title = "启用边框颜色", Value = b3a222e576.borderEnabled, Callback = function(e128782b) b3a222e576.borderEnabled = e128782b;
            cae80fa842();
            local c3790d3bb1 = b8e695 and b8e695.UIElements and b8e695.UIElements.Main;
            local c6e87 = c3790d3bb1 and c3790d3bb1:FindFirstChild("MainBorder");
            if c6e87 then
                c6e87.Enabled = e128782b
            end
        end});
        d36155bc:Dropdown({Title = "边框颜色", Values = {"旋转彩虹", "默认白色", "红色", "橙色", "黄色", "绿色", "青色", "蓝色", "紫色", "粉色"}, Value = b3a222e576.isBorderRainbow and "旋转彩虹" or "默认白色",
            Callback = function(cc0768a9)
            if cc0768a9 == "旋转彩虹" then
                eb2ab02(nil, true)
            elseif cc0768a9 == "默认白色" then
                eb2ab02(Color3.new(1, 1, 1), false)
            else
                eb2ab02(fe23e3861(cc0768a9), false)
            end
        end});
        d36155bc:Divider();
        d36155bc:Dropdown({Title = "文字颜色", Values = {"默认", "青色", "粉色", "紫色", "橙色", "红色", "绿色", "蓝色", "黄色", "白色", "彩虹"}, Value = "默认", Callback = function(fc4a8e)
            bb389dcc8 = fc4a8e
        end});
        d36155bc:Button({Title = "确认应用文字颜色", Icon = "check", Callback = function()
            local b464f = d2f6601.GetThemes();
            if not b464f or not b464f.Dark then
                return
            end;
            if db34c2bd then
                db34c2bd:Disconnect();
                db34c2bd = nil
            end;
            if bb389dcc8 == "彩虹" then
                db34c2bd = a9edc33.Heartbeat:Connect(function()
                    local e912f2 = f6d22ea3(5);
                    b464f.Dark.Text = e912f2;
                    b464f.Dark.Placeholder = e912f2;
                    b464f.Dark.Button = e912f2;
                    b464f.Dark.TabTitle = e912f2;
                    d2f6601:SetTheme("Dark")
                end)
            elseif bb389dcc8 and bb389dcc8 ~= "默认" then
                local db05ac98 = fe23e3861(bb389dcc8);
                b464f.Dark.Text = db05ac98;
                b464f.Dark.Placeholder = db05ac98;
                b464f.Dark.Button = db05ac98;
                b464f.Dark.TabTitle = db05ac98;
                d2f6601:SetTheme("Dark")
            else
                d2f6601:SetTheme("Dark")
            end
        end});
        local f505d2 =(tostring(game.PlaceId) == "104841616983113");
        if not f505d2 then
            local fc7b01a6c, ba5d2be8 = pcall(function()
                return game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name
            end);
            if fc7b01a6c and ba5d2be8 then
                local fdc373 = string.lower(tostring(ba5d2be8));
                if string.find(fdc373, "aurelio") or string.find(tostring(ba5d2be8), "圣奥里") then
                    f505d2 = true
                end
            end
        end;
        local a1e0389 = b8e695:Section({Title = "功能", Opened = true});
        local fc2557df3 = a1e0389:Tab({Title = "主要功能", Icon = "sliders-h"});
        fc2557df3:Toggle({Title = "无限体力", Default = false, Callback = function(e953870ed) d52d79719.stamina = e953870ed
        end});
        fc2557df3:Toggle({Title = "无限饥饿", Default = false, Callback = function(ba8002d33) d52d79719.food = ba8002d33
        end});
        fc2557df3:Toggle({Title = "隐身", Default = false, Callback = f49e5f});
        fc2557df3:Toggle({Title = "显示隐身悬浮窗", Default = false, Callback = function(fc77e344) d3ae9918d = fc77e344;
            if fc77e344 then
                b41a8f5c()
            else
                a629464697()
            end
        end});
        fc2557df3:Toggle({Title = "锁定隐身悬浮窗位置", Default = false, Callback = function(ed0034ef) fe42640 = ed0034ef;
            if a345844 then
                a345844.Active = not ed0034ef;
                a345844.Draggable = not ed0034ef
            end
        end});
        fc2557df3:Toggle({Title = "自动捡钱", Default = false, Callback = function(ea22a37ec) d52d79719.autoMoney = ea22a37ec
        end});
        fc2557df3:Toggle({Title = "无限子弹", Default = false, Callback = function(d69fc) d52d79719.infiniteAmmo = d69fc
        end});
        fc2557df3:Toggle({Title = "防摔伤", Default = false, Callback = function(e64e9) d52d79719.noFallDamage = e64e9
        end});
        fc2557df3:Toggle({Title = "防布娃娃", Default = false, Callback = function(e7e6926e6d) d52d79719.noRagdoll = e7e6926e6d
        end});
        fc2557df3:Toggle({Title = "防越狱拉回", Default = false, Callback = d920316f});
        fc2557df3:Toggle({Title = "战斗拦截", Default = false, Callback = ea7f9cf846});
        fc2557df3:Toggle({Title = "快速射击", Default = false, Callback = function(eadf8a6) d52d79719.rapidFire = eadf8a6;
            if eadf8a6 then
                df00e()
            end
        end});
        local e02a8331f = a1e0389:Tab({Title = "战斗", Icon = "crosshairs"});
        e02a8331f:Toggle({Title = "杀戮光环", Default = false, Callback = function(d6e054) a6988a0.auraEnabled = d6e054
        end});
        e02a8331f:Toggle({Title = "只攻击警察", Default = false, Callback = function(f8e181) a6988a0.auraOnlyPolice = f8e181;
            if f8e181 then
                a6988a0.auraOnlyCivilian = false
            end
        end});
        e02a8331f:Toggle({Title = "只攻击平民", Default = false, Callback = function(e35348dd42) a6988a0.auraOnlyCivilian = e35348dd42;
            if e35348dd42 then
                a6988a0.auraOnlyPolice = false
            end
        end});
        e02a8331f:Toggle({Title = "战斗检测", Default = false, Callback = function(c0fedc) a6988a0.auraCombatCheck = c0fedc
        end});
        e02a8331f:Slider({Title = "攻击范围", Value = {Min = 10, Max = 500, Default = 50}, Callback = function(ede5c) a6988a0.auraRange = ede5c
        end});
        e02a8331f:Slider({Title = "伤害倍率", Value = {Min = 1, Max = 100, Default = 5}, Callback = function(c03c95a1) a6988a0.auraDamage = c03c95a1
        end});
        local a95015 = a1e0389:Tab({Title = "自瞄", Icon = "crosshairs"});
        a95015:Toggle({Title = "开启/关闭自瞄", Default = false, Callback = function(eeb8aed3cd) f710f2e0ad.enabled = eeb8aed3cd
        end});
        a95015:Toggle({Title = "显示Fov圈", Default = false, Callback = function(fdd16) f710f2e0ad.showFov = fdd16
        end});
        a95015:Toggle({Title = "显示准心", Default = false, Callback = function(c21338bc) f710f2e0ad.showCrosshair = c21338bc
        end});
        a95015:Toggle({Title = "显示追踪线", Default = false, Callback = function(ed6f92b) f710f2e0ad.showTracer = ed6f92b
        end});
        a95015:Toggle({Title = "队伍检测", Default = false, Callback = function(c8c8e) f710f2e0ad.teamCheck = c8c8e
        end});
        a95015:Toggle({Title = "好友检测", Default = false, Callback = function(cbdbadec9f) f710f2e0ad.friendCheck = cbdbadec9f
        end});
        a95015:Toggle({Title = "墙壁检测", Default = false, Callback = function(d0a15dc1) f710f2e0ad.wallCheck = d0a15dc1
        end});
        a95015:Toggle({Title = "预判自瞄", Default = false, Callback = function(c3b5c8a9) f710f2e0ad.prediction = c3b5c8a9
        end});
        a95015:Toggle({Title = "只自瞄警察", Default = false, Callback = function(cbb916) f710f2e0ad.onlyPolice = cbb916;
            if cbb916 then
                f710f2e0ad.onlyCivilian = false
            end
        end});
        a95015:Toggle({Title = "只自瞄平民", Default = false, Callback = function(e56c63ff6) f710f2e0ad.onlyCivilian = e56c63ff6;
            if e56c63ff6 then
                f710f2e0ad.onlyPolice = false
            end
        end});
        a95015:Toggle({Title = "战斗检测", Default = false, Callback = function(dc7927bd5) f710f2e0ad.combatCheck = dc7927bd5
        end});
        a95015:Dropdown({Title = "优先锁定模式", Values = {"准心最近", "距离最近", "血量最低"}, Value = "准心最近", Callback = function(d9409cbf1) f710f2e0ad.targetMode = d9409cbf1
        end});
        a95015:Dropdown({Title = "瞄准身体部位", Values = {"头", "胸", "左手", "右手", "左腿", "右腿"}, Value = "头", Callback = function(e6e264bb97) f710f2e0ad.targetPart = e6e264bb97
        end});
        a95015:Slider({Title = "Fov圈大小", Value = {Min = 1, Max = 500, Default = 50}, Callback = function(f766db1d) f710f2e0ad.fov = f766db1d
        end});
        a95015:Slider({Title = "自瞄平滑度", Value = {Min = 1, Max = 10, Default = 10}, Callback = function(d84d4c) f710f2e0ad.smoothness = d84d4c / 10
        end});
        a95015:Slider({Title = "Fov圈厚度", Value = {Min = 1, Max = 5, Default = 2}, Callback = function(bc3988a) f710f2e0ad.fovThickness = bc3988a
        end});
        a95015:Dropdown({Title = "颜色选择", Values = {"红色", "黄色", "绿色", "蓝色", "紫色", "白色", "黑色", "彩虹色"}, Value = "红色", Callback = function(df535d4fad) f710f2e0ad.color = df535d4fad
        end});
        local a69290d3b = a1e0389:Tab({Title = "Ragebot", Icon = "bot"});
        a69290d3b:Toggle({Title = "Ragebot", Default = false, Callback = function(bfdc3eb) f04e5f1ad1.enabled = bfdc3eb
        end});
        a69290d3b:Slider({Title = "攻击距离", Value = {Min = 10, Max = 500, Default = 150}, Step = 1, Callback = function(fb3f1ebf) f04e5f1ad1.range = fb3f1ebf
        end});
        a69290d3b:Slider({Title = "攻击间隔", Value = {Min = 0.01, Max = 1, Default = 0.05}, Step = 0.01, Callback = function(e9b4c) f04e5f1ad1.interval = e9b4c
        end});
        a69290d3b:Dropdown({Title = "攻击部位", Values = {"头部", "躯干", "左臂", "右臂", "左腿", "右腿"}, Value = "头部", Callback = function(b897df) f04e5f1ad1.bodyPart = d52defa[b897df] or "Head"
        end});
        a69290d3b:Toggle({Title = "职业检测", Default = false, Callback = function(edee83f) f04e5f1ad1.jobCheck = edee83f
        end});
        a69290d3b:Toggle({Title = "墙壁检测", Default = false, Callback = function(cba45a) f04e5f1ad1.wallCheck = cba45a
        end});
        a69290d3b:Toggle({Title = "活体检测", Default = false, Callback = function(a1a9d2a27) f04e5f1ad1.aliveCheck = a1a9d2a27
        end});
        a69290d3b:Toggle({Title = "战斗状态检测", Default = false, Callback = function(eacbfbed) f04e5f1ad1.combatCheck = eacbfbed
        end});
        a69290d3b:Toggle({Title = "锁定警察", Default = false, Callback = function(ac78f) f04e5f1ad1.policeLock = ac78f;
            if ac78f then
                f04e5f1ad1.civilianLock = false
            end
        end});
        a69290d3b:Toggle({Title = "锁定平民", Default = false, Callback = function(c91d38399) f04e5f1ad1.civilianLock = c91d38399;
            if c91d38399 then
                f04e5f1ad1.policeLock = false
            end
        end});
        a69290d3b:Toggle({Title = "弹道显示", Default = false, Callback = function(f7bba7d8) f04e5f1ad1.beam = f7bba7d8
        end});
        local faa02dfd = a1e0389:Tab({Title = "范围", Icon = "bullseye"});
        faa02dfd:Toggle({Title = "开启/关闭范围", Default = false, Callback = function(e499832) a27a4.active = e499832;
            if not e499832 then
                for a9dc43f5e3, c463f11b in ipairs(cf1c4d:GetPlayers()) do
                    if c463f11b.Character then
                        fd705bb4e(c463f11b.Character)
                    end
                end
            end
        end});
        faa02dfd:Input({Title = "范围大小设置", Value = "10", Callback = function(b60f20)
            local c81fbc89 = tonumber(b60f20);
            if c81fbc89 and c81fbc89 > 0 then
                a27a4.size = c81fbc89
            end
        end});
        faa02dfd:Input({Title = "范围透明度设置(0-1)", Value = "0.7", Callback = function(fd7175c)
            local d3f98d9fc = tonumber(fd7175c);
            if d3f98d9fc and d3f98d9fc >= 0 and d3f98d9fc <= 1 then
                a27a4.transparency = d3f98d9fc
            end
        end});
        faa02dfd:Dropdown({Title = "选择范围颜色", Values = {"红色", "蓝色", "黄色", "绿色", "青色", "橙色", "紫色", "白色", "黑色", "彩虹色"}, Value = "红色", Callback = function(c92932e)
            a27a4.color = c92932e;
            a27a4.rainbow =(c92932e == "彩虹色")
        end});
        faa02dfd:Dropdown({Title = "选择范围材质", Values = {"Neon", "Plastic", "Wood", "Slate", "Concrete", "Metal", "SmoothPlastic"}, Value = "Neon", Callback = function(b8f00bd)
            a27a4.material = b8f00bd
        end});
        faa02dfd:Toggle({Title = "NPC范围", Default = false, Callback = function(b8b2e8) a27a4.affectNPC = b8b2e8
        end});
        faa02dfd:Toggle({Title = "队伍检测", Default = false, Callback = function(b98df4c8) a27a4.teamCheck = b98df4c8
        end});
        faa02dfd:Toggle({Title = "活体检测", Default = false, Callback = function(c8c8eb144) a27a4.checkCorpses = c8c8eb144
        end});
        faa02dfd:Toggle({Title = "显示轮廓", Default = false, Callback = function(ca07509f11) a27a4.outline = ca07509f11
        end});
        faa02dfd:Toggle({Title = "启用/禁用碰撞", Default = false, Callback = function(cd27c90338) a27a4.collision = cd27c90338
        end});
        faa02dfd:Toggle({Title = "发光效果", Default = false, Callback = function(d38c594) a27a4.glow = d38c594
        end});
        faa02dfd:Toggle({Title = "脉动效果", Default = false, Callback = function(df0e545) a27a4.pulse = df0e545
        end});
        local db0474fc47 = a1e0389:Tab({Title = "玩家", Icon = "user"});
        db0474fc47:Toggle({Title = "开启/关闭跳跃", Default = false, Callback = function(f529649de) e6db424cc.jumpEnabled = f529649de;
            if f529649de then
                b694298()
            else
                f26e4314()
            end
        end});
        db0474fc47:Slider({Title = "设置跳跃高度", Value = {Min = 50, Max = 400, Default = 50}, Callback = function(d921677) e6db424cc.jumpPower = d921677
        end});
        db0474fc47:Slider({Title = "设置跳跃倍数", Value = {Min = 1, Max = 10, Default = 1}, Callback = function(a183536f43) e6db424cc.jumpMultiplier = a183536f43
        end});
        db0474fc47:Toggle({Title = "无限跳跃", Default = false, Callback = function(af042d1d) e6db424cc.infiniteJump = af042d1d
        end});
        local c4b3d96e5a = db0474fc47:Toggle({Title = "飞行", Default = false, Callback = function(c953b)
            if c953b then
                if tostring(game.PlaceId) == "104841616983113" then
                    pcall(function() ddfb66d0("圣奥里有服务端反作弊，飞行属于高风险，建议小号，速度别拉满", 8)
                    end)
                end;
                bb868a62f1()
            else
                f287da9()
            end
        end});
        f13a1f965 = c4b3d96e5a;
        db0474fc47:Dropdown({Title = "飞行模式", Values = {"物理", "传送"}, Value = "物理", Callback = function(bba4a) e6db424cc.flyMode = bba4a;
            if e6db424cc.flyEnabled then
                f287da9();
                task.defer(function() bb868a62f1()
                end)
            end
        end});
        db0474fc47:Slider({Title = "飞行速度", Value = {Min = 5, Max = 120, Default = 12}, Step = 1, Callback = function(b9f687ee9b) e6db424cc.flySpeed = b9f687ee9b
        end});
        db0474fc47:Toggle({Title = "悬浮飞行按钮", Default = false, Callback = function(b269c7cb3) c2c6c7 = b269c7cb3;
            b1503()
        end});
        db0474fc47:Toggle({Title = "走路加速", Default = false, Callback = function(cd50bdffbc) e6db424cc.walkEnabled = cd50bdffbc;
            if cd50bdffbc then
                ecb244()
            else
                c30415b249()
            end
        end});
        db0474fc47:Slider({Title = "走路速度", Value = {Min = 16, Max = 500, Default = 200}, Step = 1, Callback = function(a21c13fb7) e6db424cc.walkSpeed = a21c13fb7
        end});
        db0474fc47:Toggle({Title = "穿墙", Default = false, Callback = function(a77346530) e6db424cc.noclip = a77346530;
            if a77346530 then
                a1cdc17044()
            else
                c22b2fa()
            end
        end});
        db0474fc47:Toggle({Title = "载具飞行（飞车）", Default = false, Callback = function(a1db49b1e5)
            if a1db49b1e5 then
                e7d1b9dcc6()
            else
                ae621c74()
            end
        end});
        db0474fc47:Toggle({Title = "悬浮飞车按钮", Default = false, Callback = function(a8e5d8) b2d2688d6 = a8e5d8;
            f8ba5da()
        end});
        if f505d2 then
            local b5d21ee26 = a1e0389:Tab({Title = "警察功能", Icon = "handcuffs"});
            b5d21ee26:Toggle({Title = "自动铐", Default = false, Callback = function(d8ff3) d52d79719.autoCuff = d8ff3;
                if d8ff3 then
                    e8ed7addd()
                end
            end});
            b5d21ee26:Toggle({Title = "自动传送", Default = false, Callback = function(d0ab80e) dbc933.teleport = d0ab80e
            end});
            b5d21ee26:Toggle({Title = "战斗检测", Default = false, Callback = function(bf67910f28) dbc933.combatCheck = bf67910f28
            end});
            b5d21ee26:Slider({Title = "范围", Value = {Min = 10, Max = 500, Default = 200}, Step = 5, Callback = function(e0606c) dbc933.range = e0606c
            end});
            b5d21ee26:Slider({Title = "间隔", Value = {Min = 0.1, Max = 3, Default = 0.5}, Step = 0.1, Callback = function(e3debe25) dbc933.delay = e3debe25
            end})
        end;
        local bc9bb6c8 = a1e0389:Tab({Title = "ESP", Icon = "eye"});
        bc9bb6c8:Toggle({Title = "玩家透视总开关", Default = false, Callback = function(a12f1f07b) ca7c43d7e8.enabled = a12f1f07b;
            if not a12f1f07b then
                for a0be73c993 in pairs(ca7c43d7e8.trackers) do
                    cf5cc71(a0be73c993)
                end
            else
                ee375a()
            end
        end});
        bc9bb6c8:Toggle({Title = "显示名字", Default = true, Callback = function(dde8253dc) ca7c43d7e8.name = dde8253dc
        end});
        bc9bb6c8:Toggle({Title = "显示距离", Default = true, Callback = function(cb9f55) ca7c43d7e8.distance = cb9f55
        end});
        bc9bb6c8:Toggle({Title = "显示血量", Default = true, Callback = function(c894b3) ca7c43d7e8.health = c894b3
        end});
        bc9bb6c8:Toggle({Title = "显示高亮", Default = true, Callback = function(bdeaa631) ca7c43d7e8.highlight = bdeaa631
        end});
        bc9bb6c8:Toggle({Title = "显示追踪线", Default = false, Callback = function(e5f3a9) ca7c43d7e8.tracer = e5f3a9
        end});
        bc9bb6c8:Dropdown({Title = "追踪线起点", Values = {"屏幕底部", "屏幕中心", "屏幕顶部"}, Value = "屏幕底部", Callback = function(ee554d6) ca7c43d7e8.tracerOrigin = ee554d6
        end});
        local a23b9e = {"逃犯", "厨师", "平民", "配送员", "农民", "消防员", "警察", "医护人员", "囚犯", "道路服务", "交通"};
        bc9bb6c8:Dropdown({Title = "选择透视队伍", Values = a23b9e, Value = a23b9e, Multi = true, AllowNone = true, Callback = function(b6c681a5c9)
            for e236f35982 in pairs(ca7c43d7e8.selectedTeams) do
                ca7c43d7e8.selectedTeams[e236f35982] = false
            end;
            ca7c43d7e8.showFugitive = false;
            for f246a6f7, a80e4a in ipairs(b6c681a5c9) do
                if a80e4a == "逃犯" then
                    ca7c43d7e8.showFugitive = true
                else
                    for d0311ae, f1835444 in pairs(da837b37) do
                        if f1835444 == a80e4a then
                            ca7c43d7e8.selectedTeams[d0311ae] = true
                        end
                    end
                end
            end;
            ee375a()
        end});
        b8e695:OnClose(function() f8541201f6 = false;
            b8e695 = nil
        end);
        b8e695:OnDestroy(function() f8541201f6 = false;
            b8e695 = nil
        end)
    end;
    do
        local fb53182 = c895ab();
        if fb53182.__NF_SPLASHED then
            e939ab()
        else
            fb53182.__NF_SPLASHED = true;
            local d9ae7580 = nil;
            pcall(function() d9ae7580 = gethui()
            end);
            if not d9ae7580 then
                d9ae7580 = game:GetService("CoreGui")
            end;
            local e7037627b = Instance.new("ScreenGui");
            e7037627b.Name = "NFSplash";
            e7037627b.IgnoreGuiInset = true;
            e7037627b.ResetOnSpawn = false;
            e7037627b.DisplayOrder = 200;
            pcall(function() e7037627b.Parent = d9ae7580
            end);
            if not e7037627b.Parent then
                pcall(function() e7037627b.Parent = c4c90d546:FindFirstChild("PlayerGui")
                end)
            end;
            if not e7037627b.Parent then
                pcall(function() e7037627b:Destroy()
                end);
                e939ab();
                ddfb66d0("界面库加载完成", 4);
                return
            end;
            local ef58859f98 = Instance.new("Frame");
            ef58859f98.Size = UDim2.new(0, 660, 0, 480);
            ef58859f98.Position = UDim2.new(0.5, 0, 0.42, 0);
            ef58859f98.AnchorPoint = Vector2.new(0.5, 0.5);
            ef58859f98.BackgroundColor3 = Color3.fromRGB(9, 9, 11);
            ef58859f98.BackgroundTransparency = 0;
            ef58859f98.BorderSizePixel = 0;
            ef58859f98.Parent = e7037627b;
            local d1b690bad8 = Instance.new("UICorner");
            d1b690bad8.CornerRadius = UDim.new(0, 18);
            d1b690bad8.Parent = ef58859f98;
            local cdc528b44 = Instance.new("UIStroke");
            cdc528b44.Color = Color3.fromRGB(34, 34, 40);
            cdc528b44.Thickness = 1;
            cdc528b44.Parent = ef58859f98;
            local b0923db3 = Instance.new("TextLabel");
            b0923db3.Size = UDim2.new(0, 420, 0, 30);
            b0923db3.Position = UDim2.new(0, 24, 0, 26);
            b0923db3.BackgroundTransparency = 1;
            b0923db3.Text = c5cb55210e;
            b0923db3.TextXAlignment = Enum.TextXAlignment.Left;
            b0923db3.Font = Enum.Font.GothamBlack;
            b0923db3.TextSize = 24;
            b0923db3.TextColor3 = Color3.fromRGB(238, 127, 180);
            b0923db3.Parent = ef58859f98;
            local feb837cd = Instance.new("TextLabel");
            feb837cd.Size = UDim2.new(0, 420, 0, 20);
            feb837cd.Position = UDim2.new(0, 24, 0, 58);
            feb837cd.BackgroundTransparency = 1;
            feb837cd.Text = "脚本加载器 · 冰蓝版";
            feb837cd.TextXAlignment = Enum.TextXAlignment.Left;
            feb837cd.Font = Enum.Font.GothamMedium;
            feb837cd.TextSize = 13;
            feb837cd.TextColor3 = Color3.fromRGB(138, 140, 148);
            feb837cd.Parent = ef58859f98;
            local df9b65ea = Instance.new("TextLabel");
            df9b65ea.Size = UDim2.new(0, 612, 0, 150);
            df9b65ea.Position = UDim2.new(0, 24, 0, 112);
            df9b65ea.BackgroundTransparency = 1;
            df9b65ea.RichText = true;
            df9b65ea.TextXAlignment = Enum.TextXAlignment.Left;
            df9b65ea.TextYAlignment = Enum.TextYAlignment.Top;
            df9b65ea.Font = Enum.Font.GothamMedium;
            df9b65ea.TextSize = 17;
            df9b65ea.TextWrapped = true;
            df9b65ea.TextColor3 = Color3.fromRGB(236, 238, 243);
            local ba7e1b = tostring(NFB_USER or(c4c90d546 and c4c90d546.DisplayName) or "玩家");
            local f7c2b068 = tostring(aa862b12.ver or "2026.11.29df");
            df9b65ea.Text = "尊敬的用户 <font color='#9ED8F5'>" .. ba7e1b .. "</font>\n您使用的 " .. c5cb55210e .. " 当前版本号是: <font color='#9ED8F5'>" .. f7c2b068 .. "</font>\n<font color='#8B8F98'>脚本已就绪！</font>";
            df9b65ea.Parent = ef58859f98;
            local d7763469e = Instance.new("TextButton");
            d7763469e.Size = UDim2.new(0, 96, 0, 40);
            d7763469e.Position = UDim2.new(0, 416, 0, 416);
            d7763469e.BackgroundColor3 = Color3.fromRGB(30, 30, 34);
            d7763469e.BorderSizePixel = 0;
            d7763469e.Text = "取消";
            d7763469e.Font = Enum.Font.GothamMedium;
            d7763469e.TextSize = 14;
            d7763469e.TextColor3 = Color3.fromRGB(228, 230, 236);
            d7763469e.AutoButtonColor = true;
            d7763469e.Parent = ef58859f98;
            local c872922f2 = Instance.new("UICorner");
            c872922f2.CornerRadius = UDim.new(0, 10);
            c872922f2.Parent = d7763469e;
            local ae66479c6 = Instance.new("TextButton");
            ae66479c6.Size = UDim2.new(0, 112, 0, 40);
            ae66479c6.Position = UDim2.new(0, 524, 0, 416);
            ae66479c6.BackgroundColor3 = Color3.fromRGB(62, 62, 68);
            ae66479c6.BorderSizePixel = 0;
            ae66479c6.Text = "→  执行";
            ae66479c6.Font = Enum.Font.GothamMedium;
            ae66479c6.TextSize = 14;
            ae66479c6.TextColor3 = Color3.fromRGB(244, 246, 250);
            ae66479c6.AutoButtonColor = true;
            ae66479c6.Parent = ef58859f98;
            local f74fc8 = Instance.new("UICorner");
            f74fc8.CornerRadius = UDim.new(0, 10);
            f74fc8.Parent = ae66479c6;
            task.delay(9, function()
                if e7037627b.Parent then
                    pcall(function() e7037627b:Destroy()
                    end);
                    pcall(function() e939ab()
                    end);
                    ddfb66d0("脚本已就绪", 5)
                end
            end);
            ae66479c6.MouseButton1Click:Connect(function() pcall(function() e7037627b:Destroy()
                end);
                e939ab();
                ddfb66d0("欢迎 " .. ba7e1b .. "，脚本已就绪", 6)
            end);
            d7763469e.MouseButton1Click:Connect(function() pcall(function() e7037627b:Destroy()
                end);
                pcall(function() b8e695 = nil;
                    b72201:Destroy()
                end)
            end)
        end
    end
end;
function d042cd77(b63f9ce6f, a861c)
    local d802d = c0bf81;
    local fc84da741 = {minutes = "∞", role = "创作者", color = "青色", animate = true, roleH = 27, minSize = 24};
    local f19dd674 = {purple = {a = Color3.fromRGB(18, 75, 140), b = Color3.fromRGB(103, 167, 240), c = Color3.fromRGB(210, 229, 250), stroke = Color3.fromRGB(128,
        181, 242), shine = Color3.fromRGB(223, 237, 252)}, gold = {a = Color3.fromRGB(117, 79, 13), b = Color3.fromRGB(251, 190, 84), c = Color3.fromRGB(253, 231,
        192), stroke = Color3.fromRGB(250, 182, 65), shine = Color3.fromRGB(254, 242, 221)}, red = {a = Color3.fromRGB(120, 10, 20), b = Color3.fromRGB(255, 70, 90)
        , c = Color3.fromRGB(212, 239, 243), stroke = Color3.fromRGB(255, 90, 110), shine = Color3.fromRGB(232, 246, 248)}, cyan = {a = Color3.fromRGB(0, 90, 120),
        b = Color3.fromRGB(60, 220, 255), c = Color3.fromRGB(200, 250, 255), stroke = Color3.fromRGB(90, 230, 255), shine = Color3.fromRGB(220, 252, 255)}, white = {
        a = Color3.fromRGB(141, 148, 159), b = Color3.fromRGB(255, 255, 255), c = Color3.fromRGB(255, 255, 255), stroke = Color3.fromRGB(217, 219, 223), shine = Color3.fromRGB(255,
        255, 255)}};
    local function e6c9df()
        return f19dd674[fc84da741.color] or f19dd674.purple
    end;
    local function d20a65f(c4efea)
        return ColorSequence.new({ColorSequenceKeypoint.new(0, c4efea.a), ColorSequenceKeypoint.new(0.25, c4efea.b), ColorSequenceKeypoint.new(0.5, c4efea.c),
            ColorSequenceKeypoint.new(0.75, c4efea.b), ColorSequenceKeypoint.new(1, c4efea.a)})
    end;
    local function fa389()
        local b0ebb0 = d802d.Character;
        local fe1885e67 = b0ebb0 and b0ebb0:FindFirstChild("Head");
        local adaee = fe1885e67 and fe1885e67:FindFirstChild("CustomOverheadTag");
        return adaee and adaee:FindFirstChild("Container")
    end;
    local function bd9532()
        for b20575fec1, e7f63cfa in ipairs(a3ac5d63c5:GetPlayers()) do
            if e7f63cfa ~= d802d and e7f63cfa.Character and e7f63cfa.Character:FindFirstChild("Head") then
                local fe24ef178 = e7f63cfa.Character.Head:FindFirstChild("CustomOverheadTag");
                local d06e7ce6cb = fe24ef178 and fe24ef178:FindFirstChild("Container");
                local d8f60b40 = d06e7ce6cb and d06e7ce6cb:FindFirstChild("Role");
                if d8f60b40 and d8f60b40:FindFirstChild("StyleFx") and d8f60b40.StyleFx:FindFirstChild("Glow") then
                    return d8f60b40
                end
            end
        end
    end;
    local function f7380d(d57d8, c51a030796, e5727fea)
        if d57d8:IsA("UIGradient") then
            d57d8.Color = e5727fea
        end;
        if d57d8:IsA("UIStroke") then
            d57d8.Color = c51a030796.stroke
        end;
        if d57d8:IsA("ImageLabel") and d57d8.Image ~= "" then
            d57d8.ImageColor3 = c51a030796.b
        end;
        for dca4ab22d, ac725 in ipairs(d57d8:GetChildren()) do
            f7380d(ac725, c51a030796, e5727fea)
        end
    end;
    local function fae1b7(cb3a8e576)
        local ca45f751d = cb3a8e576:FindFirstChild("Role");
        if ca45f751d and not(ca45f751d:FindFirstChild("StyleFx") and ca45f751d.StyleFx:FindFirstChild("Glow")) then
            local e70f910876 = bd9532();
            if e70f910876 then
                ca45f751d:Destroy();
                ca45f751d = nil
            end
        end;
        if not ca45f751d then
            local bc645 = bd9532();
            if bc645 then
                ca45f751d = bc645:Clone();
                ca45f751d.Parent = cb3a8e576
            else
                ca45f751d = Instance.new("TextLabel");
                ca45f751d.Name = "Role";
                ca45f751d.BackgroundTransparency = 1;
                ca45f751d.BorderSizePixel = 0;
                ca45f751d.Font = Enum.Font.FredokaOne;
                ca45f751d.TextScaled = true;
                ca45f751d.TextColor3 = Color3.new(1, 1, 1);
                ca45f751d.ZIndex = 2;
                ca45f751d.Parent = cb3a8e576;
                local e43661911a = Instance.new("Frame");
                e43661911a.Name = "StyleFx";
                e43661911a.BackgroundTransparency = 1;
                e43661911a.Size = UDim2.fromScale(1, 1);
                e43661911a.Position = UDim2.fromScale(0.5, 0.5);
                e43661911a.AnchorPoint = Vector2.new(0.5, 0.5);
                e43661911a.Parent = ca45f751d;
                for f3462faab, cd4ed7ce in ipairs({"Outer", "Main", "Shine"}) do
                    local bd84b5bdc = Instance.new("TextLabel");
                    bd84b5bdc.Name = cd4ed7ce;
                    bd84b5bdc.BackgroundTransparency = 1;
                    bd84b5bdc.BorderSizePixel = 0;
                    bd84b5bdc.Font = Enum.Font.FredokaOne;
                    bd84b5bdc.TextScaled = true;
                    bd84b5bdc.Size = UDim2.fromScale(1, 1);
                    bd84b5bdc.Position = UDim2.fromScale(0.5, 0.5);
                    bd84b5bdc.AnchorPoint = Vector2.new(0.5, 0.5);
                    bd84b5bdc.ZIndex = 4 + f3462faab;
                    bd84b5bdc.Parent = e43661911a;
                    local d60b967 = Instance.new("UIStroke");
                    d60b967.Parent = bd84b5bdc;
                    d60b967.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
                end
            end
        end;
        ca45f751d.LayoutOrder = - 5;
        local f03266e4c5 = tonumber(fc84da741.roleH) or 27;
        ca45f751d.Size = UDim2.fromOffset(math.floor(f03266e4c5 * 11.1 + 0.5), f03266e4c5);
        ca45f751d.Position = UDim2.fromScale(0.5, 0);
        ca45f751d.AnchorPoint = Vector2.new(0.5, 0);
        return ca45f751d
    end;
    local function ba4b6d(c7a3c)
        local b96fb = e6c9df();
        local c665c = d20a65f(b96fb);
        c7a3c.Text = fc84da741.role;
        local e6d902e741 = c7a3c:FindFirstChild("UIGradient");
        if not e6d902e741 then
            e6d902e741 = Instance.new("UIGradient");
            e6d902e741.Parent = c7a3c
        end;
        e6d902e741.Color = c665c;
        local a5c6d = c7a3c:FindFirstChild("StyleFx");
        if a5c6d then
            pcall(f7380d, c7a3c, b96fb, c665c);
            for bfb1d53, f1528 in ipairs({"Outer", "Main", "Shine"}) do
                local f32c074 = a5c6d:FindFirstChild(f1528);
                if f32c074 then
                    f32c074.Text = fc84da741.role;
                    f32c074.TextColor3 =(f1528 == "Outer") and b96fb.stroke or Color3.new(1, 1, 1)
                end
            end
        end
    end;
    local function d6afbb1a5e()
        if type(getgenv) == "function" then
            return getgenv()
        end;
        return _G
    end;
    local d18739 =((d6afbb1a5e().__NF_HEADTAG or 0) + 1);
    d6afbb1a5e().__NF_HEADTAG = d18739;
    task.spawn(function()
        local ad30c = os.clock();
        local b5c225456b;
        while d6afbb1a5e().__NF_HEADTAG == d18739 do
            local ae726 = fa389();
            if ae726 then
                local a34d0f14bf = ae726:FindFirstChild("Minutes");
                if a34d0f14bf and a34d0f14bf:IsA("TextLabel") then
                    local b708b =(fc84da741.minutes == "∞" or fc84da741.minutes == "") and "∞ MINUTES" or(tostring(fc84da741.minutes) .. " MINUTES");
                    if a34d0f14bf.Text ~= b708b then
                        a34d0f14bf.Text = b708b
                    end;
                    if a34d0f14bf.TextScaled then
                        a34d0f14bf.TextScaled = false
                    end;
                    if a34d0f14bf.TextSize ~= fc84da741.minSize then
                        a34d0f14bf.TextSize = fc84da741.minSize
                    end;
                    if a34d0f14bf.AutomaticSize ~= Enum.AutomaticSize.X then
                        a34d0f14bf.AutomaticSize = Enum.AutomaticSize.X
                    end;
                    if a34d0f14bf.TextXAlignment ~= Enum.TextXAlignment.Center then
                        a34d0f14bf.TextXAlignment = Enum.TextXAlignment.Center
                    end;
                    local ceffdd4508 = a34d0f14bf:FindFirstChildOfClass("UITextSizeConstraint");
                    if ceffdd4508 and ceffdd4508.MaxTextSize < fc84da741.minSize then
                        ceffdd4508.MaxTextSize = fc84da741.minSize + 4
                    end
                end;
                local fe7d76ee = fae1b7(ae726);
                local d23e06d = fc84da741.role .. "|" .. fc84da741.color .. "|" .. tostring(fc84da741.roleH) .. "|" .. tostring(fc84da741.minSize);
                if fe7d76ee and d23e06d ~= b5c225456b then
                    b5c225456b = d23e06d;
                    pcall(ba4b6d, fe7d76ee)
                end;
                if fe7d76ee and fc84da741.animate then
                    local dab4f14df8 = os.clock() - ad30c;
                    local ddcd080 = fe7d76ee:FindFirstChild("UIGradient");
                    if ddcd080 then
                        ddcd080.Rotation =(dab4f14df8 * 70) % 360
                    end;
                    local d2fc10f5fd = fe7d76ee:FindFirstChild("StyleFx");
                    if d2fc10f5fd then
                        local d658b1615, d2d95a4edc, f9ce7d8093 = d2fc10f5fd:FindFirstChild("Main"), d2fc10f5fd:FindFirstChild("Shine"), d2fc10f5fd:FindFirstChild("Outer")
                            ;
                        local c5dae8d43 = e6c9df();
                        if d658b1615 then
                            local ff06612a9 = d658b1615:FindFirstChild("UIGradient");
                            if ff06612a9 then
                                ff06612a9.Rotation =(- dab4f14df8 * 55) % 360
                            end;
                            local b30e5a9a7d = d658b1615:FindFirstChild("UIStroke");
                            if b30e5a9a7d then
                                b30e5a9a7d.Transparency = 0.05 + 0.25 *(0.5 + 0.5 * math.sin(dab4f14df8 * 2.4))
                            end
                        end;
                        if d2d95a4edc then
                            local a6802600 = d2d95a4edc:FindFirstChild("UIGradient");
                            if a6802600 then
                                a6802600.Offset = Vector2.new(math.sin(dab4f14df8 * 1.8) * 0.7, 0)
                            end;
                            d2d95a4edc.TextTransparency = 0.15 + 0.35 *(0.5 + 0.5 * math.sin(dab4f14df8 * 3.2))
                        end;
                        if f9ce7d8093 then
                            local ebc0906 = f9ce7d8093:FindFirstChild("UIStroke");
                            if ebc0906 then
                                ebc0906.Thickness = 2 + math.sin(dab4f14df8 * 2.6) * 0.6
                            end
                        end
                    end
                end
            end;
            f464e8603.RenderStepped:Wait()
        end
    end);
    local e34a2a7afe = {["紫色"] = "purple",["红色"] = "red",["金色"] = "gold",["青色"] = "cyan",["白色"] = "white"};
    local f107d = b63f9ce6f:Tab({Title = "头顶标签", Icon = "tag", Locked = false});
    f107d:Paragraph({Title = "头顶称号", Desc = "改完即时生效，游戏里自带称号的服才生效", Image = "tag", ImageSize = 28});
    f107d:Input({Title = "称号文字", Value = "创作者", PlaceholderText = "输入称号文字", Callback = function(a28c251e90)
        if type(a28c251e90) == "string" and a28c251e90 ~= "" then
            fc84da741.role = a28c251e90
        end
    end});
    f107d:Input({Title = "显示时长", Value = "∞", PlaceholderText = "∞ 或数字", Callback = function(df39fb) fc84da741.minutes =(type(df39fb) == "string" and df39fb ~= "")
        and df39fb or "∞"
    end});
    f107d:Slider({Title = "称号字号", Value = {Min = 12, Max = 60, Default = 27}, Callback = function(aca3194) fc84da741.roleH = math.floor(aca3194 + 0.5)
    end});
    f107d:Slider({Title = "时长字号", Value = {Min = 10, Max = 48, Default = 24}, Callback = function(cce39cac) fc84da741.minSize = math.floor(cce39cac + 0.5)
    end});
    f107d:Dropdown({Title = "配色", Values = {"紫色", "金色", "红色", "青色", "白色"}, Value = "紫色", Callback = function(d5e75c) fc84da741.color = e34a2a7afe[d5e75c] or "purple"
    end});
    f107d:Toggle({Title = "流光动画", Default = true, Callback = function(cadad6df) fc84da741.animate = cadad6df
    end});
    f107d:Button({Title = "恢复默认称号", Icon = "clock", Callback = function() fc84da741.role = "创作者";
        fc84da741.minutes = "∞";
        fc84da741.color = "青色";
        fc84da741.roleH = 27;
        fc84da741.minSize = 24;
        ddfb66d0("头顶标签已恢复默认")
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
function b974c26(d5a58b, b50391cd)
    local bc903b5f =(type(getgenv) == "function" and getgenv()) or _G;
    local function c3549()
        if bc903b5f.__NF_XA_RUNNING then
            ddfb66d0("NF 面板已经启动过了");
            return
        end;
        bc903b5f.__NF_XA_RUNNING = true;
        if type(setfenv) == "function" then
            pcall(setfenv, NFXa, bc903b5f)
        end;
        local fc65acc9c, f01803a35 = pcall(NFXa);
        if not fc65acc9c then
            bc903b5f.__NF_XA_RUNNING = false;
            ddfb66d0("NF 模块报错: " .. tostring(f01803a35), 8)
        end
    end;
    bc903b5f.__NF_XA_LAUNCH = c3549;
    local a3c060c = d5a58b:Tab({Title = "NF 模块", Icon = "sparkles", Locked = false});
    a3c060c:Paragraph({Title = "NF", Desc = "NF 定制版，独立面板，按需启动", Image = "sparkles", ImageSize = 30});
    a3c060c:Toggle({Title = "开机自动启动 NF 面板", Default = false, Callback = function(fc342) bc903b5f.__NF_XA_AUTO = fc342;
        if fc342 and not bc903b5f.__NF_XA_RUNNING then
            task.defer(c3549)
        end
    end});
    a3c060c:Button({Title = "启动 NF 面板", Icon = "play", Callback = c3549});
    a3c060c:Divider();
    a3c060c:Paragraph({Title = "说明", Desc = "NF 面板会另开一个窗口，自带开关和快捷键", Image = "sparkles", ImageSize = 26})
end;
function InstallSATab(cf521dfd4, d482bce5)
    local f092f3 =(type(getgenv) == "function" and getgenv()) or _G;
    local f56c01 = game:GetService("Players");
    local bb69a4932d = game:GetService("HttpService");
    local b046da7a35 = "https://xiaodaili.top/pycard/api/v1";
    local e080a1606 = "";
    pcall(function() e080a1606 = tostring(game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name)
    end);
    local function d8b74ed7e0(f0823895, ed84a8e13)
        local ae1321 = bb69a4932d:JSONEncode(ed84a8e13);
        local f168626ae, b7cbb8a15d = pcall(function()
            if type(syn) == "table" and syn.request then
                return syn.request({Url = f0823895, Method = "POST", Headers = {["Content-Type"] = "application/json"}, Body = ae1321}).Body
            end;
            if type(http) == "table" and http.request then
                return http.request({Url = f0823895, Method = "POST", Headers = {["Content-Type"] = "application/json"}, Body = ae1321}).Body
            end;
            if type(request) == "function" then
                return request({Url = f0823895, Method = "POST", Headers = {["Content-Type"] = "application/json"}, Body = ae1321}).Body
            end;
            return nil
        end);
        if f168626ae then
            return b7cbb8a15d
        end;
        return nil
    end;
    local d68474e = cf521dfd4:Tab({Title = "服务器", Icon = "shield", Locked = false});
    d68474e:Paragraph({Title = "当前游戏", Desc = tostring(e080a1606 ~= "" and e080a1606 or "未知") .. "  |  PlaceId " .. tostring(game.PlaceId), Image = "gamepad-2",
        ImageSize = 30});
    local d593a1 = d68474e:Paragraph({Title = "服务器", Desc = "读取中...", Image = "users", ImageSize = 28});
    local a6270 = d68474e:Paragraph({Title = "同脚本在线", Desc = "点下面刷新", Image = "radar", ImageSize = 28});
    local f57f071250 = d68474e:Paragraph({Title = "最新公告", Desc = "暂无", Image = "megaphone", ImageSize = 28});
    local function a0a4a(c975659f4d, e7f06589fe) pcall(function()
            if type(c975659f4d.SetDesc) == "function" then
                c975659f4d:SetDesc(e7f06589fe);
                return
            end;
            if type(c975659f4d.Set) == "function" then
                c975659f4d:Set({Desc = e7f06589fe})
            end
        end)
    end;
    local function e012df7()
        local a0043 = 0;
        for ba59e, c3bc50401 in ipairs(f56c01:GetPlayers()) do
            a0043 = a0043 + 1
        end;
        local e425b1589 = f56c01.LocalPlayer;
        local e608b6 = e425b1589 and tostring(e425b1589.Name) or "?";
        a0a4a(d593a1, "玩家 " .. tostring(a0043) .. " 人 | 我是 " .. e608b6);
        local ede0b45 = d8b74ed7e0(b046da7a35 .. "/game/hb", {uid = tostring(e425b1589 and e425b1589.UserId or 0), name = e608b6, place = tostring(game.PlaceId)
            , place_name = e080a1606, ver = "nf"});
        if type(ede0b45) ~= "string" then
            a0a4a(a6270, "上报失败，检查网络");
            return
        end;
        local e2e65, f59afa = pcall(function()
            return bb69a4932d:JSONDecode(ede0b45)
        end);
        if not e2e65 or type(f59afa) ~= "table" then
            a0a4a(a6270, "数据解析失败");
            return
        end;
        local ce782 = {};
        for f83ee839bf, e1b441df in ipairs(f59afa.peers or {}) do
            table.insert(ce782, tostring(e1b441df.name))
        end;
        a0a4a(a6270, # ce782 > 0 and("共 " .. tostring(# ce782) .. " 人：" .. table.concat(ce782, "、")) or "当前只有你");
        local d7762ac2 = "";
        for e1b96cb69f, c472db in ipairs(f59afa.ann or {}) do
            d7762ac2 = tostring(c472db.text or "")
        end;
        a0a4a(f57f071250, d7762ac2 ~= "" and d7762ac2 or "暂无")
    end;
    d68474e:Button({Title = "刷新服务器信息", Icon = "refresh-cw", Callback = function() e012df7();
        ddfb66d0("已刷新")
    end});
    d68474e:Toggle({Title = "每 60 秒自动刷新", Default = false, Callback = function(c31b147a17) f092f3.__NF_SA_AUTO = c31b147a17;
        if not c31b147a17 then
            f092f3.__NF_SA_LOOP_S = false;
            return
        end;
        if f092f3.__NF_SA_LOOP_S then
            return
        end;
        f092f3.__NF_SA_LOOP_S = true;
        task.spawn(function()
            while f092f3.__NF_SA_AUTO and f092f3.__NF_SA_LOOP_S do
                pcall(e012df7);
                task.wait(60)
            end;
            f092f3.__NF_SA_LOOP_S = false
        end)
    end});
    d68474e:Button({Title = "复制服务器链接", Icon = "link", Callback = function()
        local b54f1 = pcall(function() setclipboard("https://www.roblox.com/games/" .. tostring(game.PlaceId))
        end);
        ddfb66d0(b54f1 and "链接已复制" or "复制失败")
    end});
    d68474e:Divider();
    d68474e:Button({Title = "性能优化", Icon = "zap", Callback = function() pcall(function()
            local db63da0e98 = game:GetService("Lighting");
            db63da0e98.GlobalShadows = false;
            local cd4d15a = settings();
            cd4d15a.Rendering.QualityLevel = Enum.QualityLevel.Level01;
            cd4d15a.Rendering.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Level01
        end);
        ddfb66d0("已切低画质，帧数会好点")
    end});
    d68474e:Button({Title = "恢复默认画质", Icon = "rotate-ccw", Callback = function() pcall(function()
            local e3efedd = game:GetService("Lighting");
            e3efedd.GlobalShadows = true;
            local f6e2c096 = settings();
            f6e2c096.Rendering.QualityLevel = Enum.QualityLevel.Level07
        end);
        ddfb66d0("已恢复")
    end});
    d68474e:Paragraph({Title = "说明", Desc = "这里显示当前服务器人数、同脚本在线和后台公告，任意游戏都能用；脚本进服会按 PlaceId 自动切对应版本", Image = "info", ImageSize = 26});
    f092f3.__NF_SA_AUTO = true;
    f092f3.__NF_SA_LOOP_S = true;
    task.spawn(function()
        while f092f3.__NF_SA_AUTO and f092f3.__NF_SA_LOOP_S do
            pcall(e012df7);
            task.wait(30)
        end;
        f092f3.__NF_SA_LOOP_S = false
    end);
    local aaa71e6 = cf521dfd4:Tab({Title = "圣奥里特色", Icon = "star", Locked = false});
    aaa71e6:Paragraph({Title = "说明", Desc = "从旧版圣奥里脚本里挑出来的特色，界面还是 NF 原来的；传送、换队、躲警察都算高风险，主号别开", Image = "triangle-exclamation", ImageSize = 26});
    local eeda2c4 = f56c01.LocalPlayer;
    local b66e571 = game:GetService("ReplicatedStorage");
    local function f56562()
        local a57143cd = eeda2c4.Character;
        return a57143cd and a57143cd:FindFirstChild("HumanoidRootPart")
    end;
    local function ff0f402f(a2948)
        local cde8f0e = f56562();
        if not cde8f0e or not a2948 then
            return
        end;
        pcall(function() eeda2c4:RequestStreamAroundAsync(a2948, 4)
        end);
        cde8f0e.CFrame = CFrame.new(a2948);
        cde8f0e.AssemblyLinearVelocity = Vector3.zero;
        cde8f0e.AssemblyAngularVelocity = Vector3.zero
    end;
    local ed1364c = {["警察局"] = Vector3.new(3376.82, - 337.46, - 485.25),["医院"] = Vector3.new(3915.84, - 337.12, - 140.36),["消防局"] = Vector3.new(3582.2, - 314.66,
        609.29),["转运中心"] = Vector3.new(4163.8, - 337.5, 906.93),["配送中心"] = Vector3.new(4398.52, 3.04, 1608.58),["道路服务"] = Vector3.new(4257.18, - 337.44, 1189.34)};
    local fad2c763af = "警察局";
    aaa71e6:Divider({Text = "地图导航"});
    aaa71e6:Dropdown({Title = "选择地点", Values = {"警察局", "医院", "消防局", "转运中心", "配送中心", "道路服务"}, Value = "警察局", Callback = function(cfa1b) fad2c763af = cfa1b
    end});
    aaa71e6:Button({Title = "传送到选择地点", Icon = "location-arrow", Callback = function()
        local b43a6c = ed1364c[fad2c763af];
        if b43a6c then
            ff0f402f(b43a6c);
            ddfb66d0("已传送到" .. fad2c763af, 4)
        end
    end});
    aaa71e6:Divider({Text = "自动躲警察"});
    local acae37 = false;
    local ca03c68858 = 25;
    local f4d252db67 = 40;
    local bb73b32210 = false;
    aaa71e6:Toggle({Title = "自动躲警察", Default = false, Callback = function(f42f9c05bd) acae37 = f42f9c05bd
    end});
    aaa71e6:Slider({Title = "触发距离", Value = {Min = 5, Max = 120, Default = 25}, Step = 1, Callback = function(ebebab7) ca03c68858 = ebebab7
    end});
    aaa71e6:Slider({Title = "弹开距离", Value = {Min = 10, Max = 200, Default = 40}, Step = 1, Callback = function(fcb7aa7dfe) f4d252db67 = fcb7aa7dfe
    end});
    aaa71e6:Toggle({Title = "墙体检测", Default = false, Callback = function(ece60fe1d) bb73b32210 = ece60fe1d
    end});
    local function a24bee2(b6ea1, ae2f8a)
        local d23030de = RaycastParams.new();
        d23030de.FilterType = Enum.RaycastFilterType.Exclude;
        d23030de.FilterDescendantsInstances = {eeda2c4.Character};
        local a559345 = workspace:Raycast(b6ea1, ae2f8a - b6ea1, d23030de);
        return a559345 and a559345.Instance
    end;
    task.spawn(function()
        while true do
            task.wait(0.2);
            if not acae37 then
                continue
            end;
            local ed65cfe = f56562();
            if not ed65cfe then
                continue
            end;
            local b272b8cf8, e59409e8 = nil, nil;
            for fd2090, e41f51 in ipairs(f56c01:GetPlayers()) do
                if e41f51 ~= eeda2c4 and e41f51.Team and(e41f51.Team.Name == "Police" or e41f51.Team.Name == "Police Department") and e41f51.Character then
                    local ff381 = e41f51.Character:FindFirstChildOfClass("Humanoid");
                    local ee4ab = e41f51.Character:FindFirstChild("HumanoidRootPart");
                    if ff381 and ff381.Health > 0 and ee4ab then
                        local ed066 =(ee4ab.Position - ed65cfe.Position).Magnitude;
                        if ed066 <= ca03c68858 and(not bb73b32210 or not a24bee2(ed65cfe.Position, ee4ab.Position)) then
                            if not e59409e8 or ed066 < e59409e8 then
                                b272b8cf8 = ee4ab;
                                e59409e8 = ed066
                            end
                        end
                    end
                end
            end;
            if b272b8cf8 then
                local bc186762 = ed65cfe.Position - b272b8cf8.Position;
                bc186762 = Vector3.new(bc186762.X, 0, bc186762.Z);
                if bc186762.Magnitude < 0.01 then
                    bc186762 = Vector3.new(1, 0, 0)
                end;
                bc186762 = bc186762.Unit;
                local a0fd611ad = ed65cfe.Position + bc186762 * f4d252db67;
                local ab051 = RaycastParams.new();
                ab051.FilterType = Enum.RaycastFilterType.Exclude;
                ab051.FilterDescendantsInstances = {eeda2c4.Character};
                local b26f4 = workspace:Raycast(a0fd611ad + Vector3.new(0, 8, 0), Vector3.new(0, - 80, 0), ab051);
                if b26f4 then
                    a0fd611ad = Vector3.new(a0fd611ad.X, b26f4.Position.Y + 3, a0fd611ad.Z)
                end;
                ed65cfe.CFrame = CFrame.new(a0fd611ad) *(ed65cfe.CFrame - ed65cfe.CFrame.Position);
                ed65cfe.AssemblyLinearVelocity = Vector3.zero;
                ed65cfe.AssemblyAngularVelocity = Vector3.zero
            end
        end
    end);
    aaa71e6:Divider({Text = "远程换队"});
    local cfdb2991 = {["警察"] = {pos = Vector3.new(3376.82, - 337.46, - 485.25), root = "Gameplay", name = "Police Department"},["医生"] = {pos = Vector3.new(3915.84,
        - 337.12, - 140.36), root = "Gameplay", name = "Hospital"},["消防"] = {pos = Vector3.new(3582.2, - 314.66, 609.29), root = "Gameplay", name = "Fire Department"}
        ,["转运"] = {pos = Vector3.new(4163.8, - 337.5, 906.93), root = "Gameplay", name = "Transit Center"},["配送"] = {pos = Vector3.new(4398.52, 3.04, 1608.58), root = "World",
        name = "Delivery Center", nested = "ScriptedPersistent"},["道路服务"] = {pos = Vector3.new(4257.18, - 337.44, 1189.34), root = "Gameplay", name = "Road Service"}
        };
    local e4a4c52b4b = "警察";
    aaa71e6:Dropdown({Title = "选择队伍", Values = {"警察", "医生", "消防", "转运", "配送", "道路服务"}, Value = "警察", Callback = function(b5bd8) e4a4c52b4b = b5bd8
    end});
    local function e4b11bb(fb08894d)
        local b433216a;
        if fb08894d.root == "World" then
            b433216a = workspace:FindFirstChild("World");
            b433216a = b433216a and b433216a:FindFirstChild("Important")
        else
            b433216a = workspace:FindFirstChild("Gameplay")
        end;
        local ffc38 = b433216a and b433216a:FindFirstChild(fb08894d.name);
        if ffc38 and fb08894d.nested then
            ffc38 = ffc38:FindFirstChild(fb08894d.nested)
        end;
        return ffc38
    end;
    aaa71e6:Button({Title = "更换指定队伍", Icon = "users", Callback = function()
        local c866a6ff4 = cfdb2991[e4a4c52b4b];
        if not c866a6ff4 then
            return
        end;
        local ae8ed47f = f56562();
        if not ae8ed47f then
            return
        end;
        local ad94c7f375 = ae8ed47f.CFrame;
        ae8ed47f.CFrame = CFrame.new(c866a6ff4.pos);
        task.wait(0.2);
        pcall(function()
            local fa94c5;
            for d99fdaa4 = 1, 20 do
                fa94c5 = e4b11bb(c866a6ff4);
                if fa94c5 and fa94c5:FindFirstChild("_TeamChangeWithEntrance") then
                    break
                end;
                task.wait(0.03)
            end;
            if fa94c5 and fa94c5:FindFirstChild("_TeamChangeWithEntrance") then
                b66e571.Remote.PlayerFunc:InvokeServer("selectTeam", fa94c5._TeamChangeWithEntrance._Interaction.TeamChange)
            end
        end);
        task.wait(0.9);
        local bbef6 = f56562();
        if bbef6 then
            bbef6.CFrame = ad94c7f375
        end;
        ddfb66d0("已尝试换到" .. e4a4c52b4b .. "，没成功就再点一次", 5)
    end});
    aaa71e6:Button({Title = "退出当前队伍", Icon = "sign-out-alt", Callback = function()
        local f8945b5 = pcall(function() b66e571.Remote.PlayerFunc:InvokeServer("selectTeam", "LeaveTeam")
        end);
        ddfb66d0(f8945b5 and "已请求退出队伍" or "退出失败，检查 Remote", 4)
    end});
    aaa71e6:Divider({Text = "车辆"});
    aaa71e6:Button({Title = "生成林肯 LS 2002", Icon = "car", Callback = function()
        local b25c0ea = b66e571:FindFirstChild("Stuff");
        b25c0ea = b25c0ea and b25c0ea:FindFirstChild("Vehicles");
        b25c0ea = b25c0ea and b25c0ea:FindFirstChild("Civilian");
        b25c0ea = b25c0ea and b25c0ea:FindFirstChild("1");
        b25c0ea = b25c0ea and b25c0ea:FindFirstChild("Lincoln LS 2002");
        local b385c18a38 = workspace:FindFirstChild("World");
        b385c18a38 = b385c18a38 and b385c18a38:FindFirstChild("Interactive");
        b385c18a38 = b385c18a38 and b385c18a38:FindFirstChild("Main Civilian Spawn");
        b385c18a38 = b385c18a38 and b385c18a38:FindFirstChild("VehicleSpawns");
        local c53a03 = b385c18a38 and b385c18a38:GetChildren()[1];
        if not b25c0ea or not c53a03 then
            ddfb66d0("没找到车辆模型或出生点，这个服可能改结构了", 5);
            return
        end;
        local c45ae92 = workspace:FindFirstChild("Gameplay");
        c45ae92 = c45ae92 and c45ae92:FindFirstChild("Vehicles");
        local ecaed7 = {};
        if c45ae92 then
            for a18d626a6, a91dcd5e8 in ipairs(c45ae92:GetChildren()) do
                ecaed7[a91dcd5e8] = true
            end
        end;
        local df9cd97 = pcall(function() b66e571.Remote.PlayerFunc:InvokeServer("spawnVehicle", b25c0ea, c53a03)
        end);
        if not df9cd97 then
            ddfb66d0("生成车辆请求失败", 4);
            return
        end;
        task.spawn(function()
            local af2a5498 = os.clock() + 3;
            local e2a00 = nil;
            while os.clock() < af2a5498 do
                c45ae92 = workspace:FindFirstChild("Gameplay");
                c45ae92 = c45ae92 and c45ae92:FindFirstChild("Vehicles");
                if c45ae92 then
                    for e3f774748, f832763 in ipairs(c45ae92:GetChildren()) do
                        if f832763:IsA("Model") and f832763.Name == "Lincoln LS 2002" and not ecaed7[f832763] then
                            e2a00 = f832763;
                            break
                        end
                    end
                end;
                if e2a00 then
                    break
                end;
                task.wait(0.03)
            end;
            if not e2a00 then
                ddfb66d0("车生成了但没找到，去出生点看看", 4);
                return
            end;
            local f669df79 = f56562();
            if not f669df79 then
                return
            end;
            local daf6cd = workspace.CurrentCamera;
            local df7368544e = daf6cd and Vector3.new(daf6cd.CFrame.LookVector.X, 0, daf6cd.CFrame.LookVector.Z) or Vector3.new(0, 0, - 1);
            if df7368544e.Magnitude < 0.001 then
                df7368544e = Vector3.new(0, 0, - 1)
            end;
            local f2ec1a771b = RaycastParams.new();
            f2ec1a771b.FilterType = Enum.RaycastFilterType.Exclude;
            f2ec1a771b.FilterDescendantsInstances = {eeda2c4.Character, e2a00};
            local b0f72af38b = workspace:Raycast(f669df79.Position + Vector3.new(0, 6, 0), Vector3.new(0, - 80, 0), f2ec1a771b);
            local db27bb6 = b0f72af38b and b0f72af38b.Position.Y + 3 or f669df79.Position.Y;
            local e6bc06ef6d = Vector3.new(f669df79.Position.X, db27bb6, f669df79.Position.Z);
            pcall(function()
                if e2a00:IsA("Model") then
                    e2a00:PivotTo(CFrame.lookAt(e6bc06ef6d, e6bc06ef6d + df7368544e.Unit))
                else
                    e2a00.CFrame = CFrame.lookAt(e6bc06ef6d, e6bc06ef6d + df7368544e.Unit)
                end;
                for ae0fe5, a317dc6dd8 in ipairs(e2a00:GetDescendants()) do
                    if a317dc6dd8:IsA("BasePart") then
                        a317dc6dd8.AssemblyLinearVelocity = Vector3.zero;
                        a317dc6dd8.AssemblyAngularVelocity = Vector3.zero
                    end
                end
            end);
            ddfb66d0("车已经拉到你面前", 4)
        end)
    end});
    aaa71e6:Divider({Text = "医生"});
    aaa71e6:Button({Title = "修复 MT 急救包", Icon = "medkit", Callback = function()
        local cceb6 = pcall(function() b66e571.Remote.PlayerFunc:InvokeServer("repairReplenishItem", "MT First Aid Kit")
        end);
        ddfb66d0(cceb6 and "修复成功" or "修复失败，确认自己是医生", 4)
    end});
    e012df7()
end;
function InstallGameKit(f2aa4f2aea, a6a89eb36) pcall(function()
        if not f2aa4f2aea or type(f2aa4f2aea.Tab) ~= "function" then
            return
        end;
        local deb09bc9f = tostring((a850e and a850e.SCRIPT_NAME) or "nf_merged");
        local e1833 = tostring(game.PlaceId);
        local af5c1a1 = a3ac5d63c5.LocalPlayer;
        local c444212 = workspace.CurrentCamera;
        local e01b1 = nil;
        pcall(function() e01b1 = game:GetService("VirtualInputManager")
        end);
        local e1de6d1 = {nf = {"全量包", "box", {{"spd", "移动速度"}, {"jmp", "跳跃高度"}, {"vis", "玩家描边"}, {"nm", "玩家名字"}, {"mon", "怪物描边"}, {"itm", "物品描边", {"coin",
            "cash", "egg", "item", "crate", "gem"}}, {"itm2", "宝箱描边", {"chest", "box", "loot"}}, {"itm3", "传送门描边", {"portal", "gate", "door"}}, {"prm", "自动交互"}, {
            "aura", "杀戮光环"}, {"clk", "自动点按物件"}, {"btn", "自动点按钮", {"sell", "buy", "collect", "claim"}}, {"btn2", "自动领每日奖励", {"daily", "reward", "claim"}}, {"btn4",
            "自动交任务", {"submit", "complete", "deliver"}}, {"tpo", "传到最近目标", {"coin", "cash", "crate", "chest"}}, {"tpo2", "传到最近宝箱", {"chest", "loot"}}, {"tpo3",
            "传到最近任务点", {"task", "quest", "mission"}}, {"aim", "视角对准最近敌人"}, {"rad", "雷达"}, {"god", "无敌锁血"}, {"heal", "残血回满"}, {"fly", "飞行"}, {"noc", "穿墙"}, {"night",
            "夜视"}, {"tpp", "传送到随机玩家"}, {"tps", "往天上抬"}, {"slow", "锁住速度"}, {"anti", "防摔保护"}, {"invis", "隐身"}, {"itm5", "门出口描边", {"door", "exit", "portal"}}, {"anm",
            "物品名字标签", {"coin", "cash"}}, {"btn6", "自动买补给", {"buy", "shop", "supply"}}, {"hop", "跳到人少的服务器"}, {"save", "记点/回点"}, {"re", "重进本服"}, {"dodge", "危险靠近自动撤离"}
            , {"itm4", "任务点描边", {"quest", "task", "mission"}}, {"tpo4", "传到最近任务点", {"quest", "task", "mission"}}, {"btn5", "自动领成就奖励", {"achievement", "reward",
            "claim"}}, {"upd", "查看更新内容"}, {"fps", "帧率显示"}, {"alert", "危险靠近提醒"}, {"nomad", "自动漫游防挂机"}, {"afk", "反挂机微动（3~6分钟）"}, {"hitter", "自动反击（被打自动还手）"}, {
            "hitinfo", "受击提示"}, {"env", "环境信息（注入器/账号/服务器）"}, {"cosHat", "装饰·发光帽子"}, {"cosTrail", "装饰·拖尾"}, {"cosGlow", "装饰·角色光"}, {"cosRing", "装饰·脚下光圈"}}}, nf_cs = {
            "CS 战斗包", "crosshair", {{"vis", "敌人描边"}, {"nm", "玩家名字"}, {"rad", "雷达"}, {"aim", "视角对准最近敌人"}, {"spd", "移动速度"}, {"jmp", "跳跃高度"}, {"tpp", "传送到随机玩家"}, {
            "tps", "往天上抬"}, {"noc", "穿墙"}, {"save", "记点/回点"}, {"re", "重进本服"}, {"god", "无敌锁血"}, {"heal", "残血回满"}, {"dmg", "武器伤害拉满"}, {"rate", "射速拉满"}, {"atk", "自动开火"}
            , {"itm", "武器描边", {"gun", "rifle", "weapon"}}, {"itm2", "道具描边", {"grenade", "flash", "smoke", "item"}}, {"itm3", "拆包点描边", {"bomb", "site", "plant",
            "defuse"}}, {"mon", "敌人描边"}, {"prm", "自动捡武器", {"pick", "weapon", "gun"}}, {"clk", "自动点按物件"}, {"btn", "自动买武器", {"buy", "weapon"}}, {"btn2", "自动买防具", {
            "armor", "vest", "buy"}}, {"btn3", "自动买道具", {"grenade", "flash", "smoke", "buy"}}, {"tpo", "传到最近武器", {"gun", "weapon"}}, {"tpo2", "传到拆包点", {"bomb",
            "site"}}, {"tpo3", "传到补给", {"ammo", "supply"}}, {"fly", "飞行"}, {"night", "夜视"}, {"slow", "锁住速度"}, {"anti", "防摔保护"}, {"invis", "隐身"}, {"dodge",
            "危险靠近自动撤离"}, {"anm", "敌人名字标签"}, {"infjump", "自动跳（防卡）"}, {"hop", "跳到人少的服务器"}, {"aura", "杀戮光环"}, {"btn4", "自动换弹", {"reload", "refill", "ammo"}}, {"tpo4",
            "传到敌方据点", {"spawn", "base", "site"}}, {"upd", "查看更新内容"}, {"fps", "帧率显示"}, {"alert", "危险靠近提醒"}, {"nomad", "自动漫游防挂机"}, {"afk", "反挂机微动（3~6分钟）"}, {"hitter",
            "自动反击（被打自动还手）"}, {"hitinfo", "受击提示"}, {"env", "环境信息（注入器/账号/服务器）"}, {"cosHat", "装饰·发光帽子"}, {"cosTrail", "装饰·拖尾"}, {"cosGlow", "装饰·角色光"}, {"cosRing",
            "装饰·脚下光圈"}}}, nf_ink = {"墨水工具包", "brush", {{"spd", "移动速度"}, {"jmp", "跳跃高度"}, {"slow", "锁住速度（防减速）"}, {"anti", "防摔保护"}, {"vis", "角色描边"}, {"mon", "守卫描边"},
            {"itm", "钥匙描边", {"key"}}, {"itm2", "出口门描边", {"door", "exit", "gate"}}, {"itm3", "道具/墨点描边", {"ink", "paint", "item"}}, {"btn", "自动点小游戏按钮", {"tap",
            "click", "slide", "hold", "qte", "confirm"}}, {"btn2", "自动开始下一关", {"next", "start", "continue"}}, {"btn3", "自动领奖励", {"reward", "claim"}}, {"qte",
            "自动拔河 QTE"}, {"stand", "站起来（修复断腿）"}, {"nocrawl", "防爬行"}, {"redstop", "红灯自动停"}, {"glass", "玻璃桥透视（红绿）"}, {"prm", "自动交互"}, {"prm2", "自动捡道具", {"item", "key",
            "ink", "paint"}}, {"clk", "自动点按物件"}, {"tpo", "传到最近出口", {"door", "exit", "gate"}}, {"tpo2", "传到最近机关", {"switch", "lever", "button"}}, {"tpo3", "传到出生点", {
            "spawn", "start"}}, {"aim", "视角对准最近守卫"}, {"god", "无敌锁血"}, {"heal", "残血回满"}, {"night", "夜视"}, {"rad", "雷达"}, {"noc", "穿墙"}, {"fly", "飞行"}, {"tpp",
            "传送到随机玩家"}, {"tps", "往天上抬"}, {"invis", "隐身"}, {"dodge", "危险靠近自动撤离"}, {"anm", "守卫名字标签"}, {"btn5", "自动领过关奖励", {"reward", "claim", "complete"}}, {"hop",
            "跳到人少的服务器"}, {"save", "记点/回点"}, {"re", "重进本服"}, {"btn4", "自动跳过小游戏", {"skip", "pass"}}, {"tpo4", "传到最近墨水池", {"ink", "paint", "pool"}}, {"itm4", "陷阱障碍描边",
            {"trap", "spike", "obstacle"}}, {"prm3", "自动捡墨点", {"ink", "paint", "dot"}}, {"upd", "查看更新内容"}, {"nm", "玩家名字"}, {"fps", "帧率显示"}, {"alert", "危险靠近提醒"}, {
            "nomad", "自动漫游防挂机"}, {"afk", "反挂机微动（3~6分钟）"}, {"hitter", "自动反击（被打自动还手）"}, {"hitinfo", "受击提示"}, {"env", "环境信息（注入器/账号/服务器）"}, {"cosHat", "装饰·发光帽子"}, {
            "cosTrail", "装饰·拖尾"}, {"cosGlow", "装饰·角色光"}, {"cosRing", "装饰·脚下光圈"}}}, nf_demo = {"恶魔学包", "skull", {{"spd", "移动速度"}, {"jmp", "跳跃高度"}, {"itm", "祭品/工具描边",
            {"candle", "chalk", "book", "orb", "altar", "totem", "rune", "emf", "salt", "box"}}, {"itm2", "证据描边", {"emf", "orb", "print", "writing", "salt", "box",
            "laser", "flower"}}, {"itm3", "藏身处描边", {"closet", "locker", "hide", "corner"}}, {"mon", "鬼/恶魔描边"}, {"prm", "自动交互"}, {"prm2", "自动放灵盒灵书", {"spirit", "box",
            "book", "writing"}}, {"prm3", "自动撒盐", {"salt"}}, {"prm4", "自动点蜡烛法阵", {"candle", "circle", "lighter", "ritual"}}, {"clk", "自动点按物件"}, {"btn", "自动读温度计", {
            "thermometer", "temp", "read"}}, {"btn2", "自动开 EMF", {"emf", "reader", "scan"}}, {"btn3", "自动拍证据照片", {"photo", "camera", "picture", "capture"}}, {"btn4",
            "自动查日记锁鬼", {"journal", "book", "ghost", "identify", "evidence"}}, {"btn5", "自动接任务", {"contract", "mission", "accept"}}, {"btn6", "自动领奖励", {"reward",
            "claim", "pay"}}, {"tpo", "传到最近祭品", {"altar", "candle", "totem"}}, {"tpo2", "传到卡车/出口", {"truck", "exit", "van"}}, {"tpo3", "传到藏身处", {"closet", "locker",
            "hide"}}, {"aim", "视角对准鬼"}, {"rad", "雷达"}, {"vis", "队友描边"}, {"nm", "玩家名字"}, {"god", "无敌锁血"}, {"heal", "残血回满"}, {"fly", "飞行"}, {"tpp", "传送到随机玩家"}, {"noc",
            "穿墙"}, {"night", "夜视"}, {"slow", "锁住速度"}, {"anti", "防摔保护"}, {"invis", "隐身"}, {"dodge", "危险靠近自动撤离"}, {"anm", "鬼名字标签", {"ghost", "demon", "spirit"}}, {
            "btn7", "自动锁鬼提交", {"guess", "identify", "submit", "name"}}, {"hop", "跳到人少的服务器"}, {"save", "记点/回点"}, {"re", "重进本服"}, {"upd", "查看更新内容"}, {"fps", "帧率显示"},
            {"alert", "危险靠近提醒"}, {"nomad", "自动漫游防挂机"}, {"afk", "反挂机微动（3~6分钟）"}, {"hitter", "自动反击（被打自动还手）"}, {"hitinfo", "受击提示"}, {"env", "环境信息（注入器/账号/服务器）"}, {
            "cosHat", "装饰·发光帽子"}, {"cosTrail", "装饰·拖尾"}, {"cosGlow", "装饰·角色光"}, {"cosRing", "装饰·脚下光圈"}}}, nf_nico = {"Nico 包", "bot", {{"spd", "移动速度"}, {"jmp",
            "跳跃高度"}, {"mon", "nextbot 描边"}, {"nm", "玩家名字"}, {"rad", "雷达"}, {"god", "无敌锁血"}, {"heal", "残血回满"}, {"fly", "飞行"}, {"noc", "穿墙"}, {"tpp", "传送到随机玩家"}, {
            "tps", "往天上抬"}, {"prm", "自动开电箱", {"power", "box", "switch"}}, {"prm2", "自动关卷帘门", {"switch", "shutter", "door", "gate"}}, {"prm3", "自动开门", {"door",
            "open"}}, {"clk", "自动点按物件"}, {"btn", "自动领存活奖励", {"reward", "claim", "time", "survive"}}, {"btn2", "自动买道具", {"buy", "item", "utility"}}, {"btn4",
            "自动复活重开", {"respawn", "restart", "retry"}}, {"btn4", "自动接任务", {"quest", "mission", "accept"}}, {"itm", "门/开关描边", {"door", "switch", "lever", "gate"}}, {
            "itm2", "安全区描边", {"safe", "spawn", "zone"}}, {"itm3", "道具描边", {"item", "utility", "medkit", "battery", "cola"}}, {"vis", "玩家描边"}, {"tpo", "传到最近门", {
            "door", "gate"}}, {"tpo2", "传到安全区", {"safe", "spawn"}}, {"tpo3", "传到电箱", {"power", "box"}}, {"aim", "视角对准最近 nextbot"}, {"night", "夜视"}, {"slow", "锁住速度"}
            , {"anti", "防摔保护"}, {"invis", "隐身"}, {"dodge", "危险靠近自动撤离"}, {"anm", "nextbot 名字标签"}, {"tpo4", "传到最近出口", {"exit", "escape", "gate"}}, {"hop", "跳到人少的服务器"}
            , {"save", "记点/回点"}, {"re", "重进本服"}, {"upd", "查看更新内容"}, {"prm3", "自动捡电池补给", {"battery", "item", "supply"}}, {"btn5", "自动买加速道具", {"speed", "cola", "buy"}
            }, {"fps", "帧率显示"}, {"alert", "危险靠近提醒"}, {"nomad", "自动漫游防挂机"}, {"afk", "反挂机微动（3~6分钟）"}, {"hitter", "自动反击（被打自动还手）"}, {"hitinfo", "受击提示"}, {"env",
            "环境信息（注入器/账号/服务器）"}, {"cosHat", "装饰·发光帽子"}, {"cosTrail", "装饰·拖尾"}, {"cosGlow", "装饰·角色光"}, {"cosRing", "装饰·脚下光圈"}}}, nf_dd = {"黑暗欺骗包", "eye", {{"spd",
            "移动速度"}, {"jmp", "跳跃高度"}, {"itm", "碎片/戒指描边", {"shard", "ring", "soul", "memory", "gem", "orb"}}, {"itm2", "门/开关描边", {"door", "switch", "gate", "lever"}}
            , {"itm3", "传送门/出口描边", {"portal", "exit", "gate"}}, {"mon", "怪物描边"}, {"prm", "自动捡碎片", {"shard", "soul", "ring", "gem", "memory"}}, {"prm2", "自动开关门", {
            "door", "switch", "lever"}}, {"clk", "自动点按物件"}, {"btn", "自动关门躲怪", {"close", "shut", "switch"}}, {"btn2", "自动领奖励", {"reward", "claim"}}, {"btn5",
            "自动买能力升级", {"upgrade", "power", "ability"}}, {"btn4", "自动开始关卡", {"level", "chapter", "start"}}, {"tpo", "传到最近碎片", {"shard", "soul", "ring"}}, {"tpo2",
            "传到出口", {"portal", "exit"}}, {"tpo3", "传到最近门", {"door", "gate"}}, {"aim", "视角对准最近怪物"}, {"vis", "玩家描边"}, {"nm", "玩家名字"}, {"rad", "雷达"}, {"god", "无敌锁血"},
            {"heal", "残血回满"}, {"noc", "穿墙"}, {"night", "夜视"}, {"fly", "飞行"}, {"tpp", "传送到随机玩家"}, {"tps", "往天上抬"}, {"slow", "锁住速度"}, {"anti", "防摔保护"}, {"invis", "隐身"}
            , {"dodge", "危险靠近自动撤离"}, {"anm", "怪物名字标签"}, {"itm4", "陷阱描边", {"spike", "trap", "bomb", "trapdoor"}}, {"hop", "跳到人少的服务器"}, {"save", "记点/回点"}, {"re",
            "重进本服"}, {"prm3", "自动捡全部碎片", {"shard", "soul", "ring"}}, {"itm5", "出口钥匙描边", {"key", "exit", "portal"}}, {"btn6", "自动领通关奖励", {"reward", "claim",
            "complete"}}, {"upd", "查看更新内容"}, {"fps", "帧率显示"}, {"alert", "危险靠近提醒"}, {"nomad", "自动漫游防挂机"}, {"afk", "反挂机微动（3~6分钟）"}, {"hitter", "自动反击（被打自动还手）"}, {
            "hitinfo", "受击提示"}, {"env", "环境信息（注入器/账号/服务器）"}, {"cosHat", "装饰·发光帽子"}, {"cosTrail", "装饰·拖尾"}, {"cosGlow", "装饰·角色光"}, {"cosRing", "装饰·脚下光圈"}}}, nf_chain = {
            "链包", "link", {{"spd", "移动速度"}, {"jmp", "跳跃高度"}, {"mon", "追捕者描边"}, {"god", "无敌锁血"}, {"heal", "残血回满"}, {"fly", "飞行"}, {"noc", "穿墙"}, {"night", "夜视"}, {
            "tpp", "传送到随机玩家"}, {"tps", "往天上抬"}, {"prm", "自动开发电机", {"generator", "power", "start"}}, {"prm2", "自动交互"}, {"clk", "自动点按物件"}, {"btn", "自动点开关", {"switch",
            "button", "lever"}}, {"btn2", "自动领奖励", {"reward", "claim"}}, {"btn4", "自动交任务", {"submit", "complete", "finish"}}, {"itm", "钥匙/门描边", {"key", "door",
            "lock"}}, {"itm2", "发电机描边", {"generator", "power"}}, {"itm3", "藏身处描边", {"hide", "closet", "corner"}}, {"tpo", "传到最近目标", {"door", "exit", "key", "lever"}
            }, {"tpo2", "传到发电机", {"generator", "power"}}, {"tpo3", "传到藏身处", {"hide", "closet"}}, {"qte", "自动 QTE 躲避"}, {"aim", "视角对准追捕者"}, {"vis", "玩家描边"}, {"nm",
            "玩家名字"}, {"rad", "雷达"}, {"slow", "锁住速度"}, {"anti", "防摔保护"}, {"invis", "隐身"}, {"dodge", "危险靠近自动撤离"}, {"anm", "追捕者名字标签"}, {"itm4", "逃生路线描边", {"escape",
            "exit", "route", "path"}}, {"hop", "跳到人少的服务器"}, {"save", "记点/回点"}, {"re", "重进本服"}, {"tpo4", "传到最近藏身处", {"hide", "closet", "locker"}}, {"prm3", "自动开密码锁",
            {"code", "lock", "keypad", "password"}}, {"itm5", "密码本描边", {"code", "note", "clue", "paper"}}, {"upd", "查看更新内容"}, {"fps", "帧率显示"}, {"alert", "危险靠近提醒"},
            {"nomad", "自动漫游防挂机"}, {"afk", "反挂机微动（3~6分钟）"}, {"hitter", "自动反击（被打自动还手）"}, {"hitinfo", "受击提示"}, {"env", "环境信息（注入器/账号/服务器）"}, {"cosHat", "装饰·发光帽子"}, {
            "cosTrail", "装饰·拖尾"}, {"cosGlow", "装饰·角色光"}, {"cosRing", "装饰·脚下光圈"}}}, nf_egg = {"偷蛋包", "egg", {{"prm", "自动偷蛋（按 E 抓）", {"nest", "egg", "steal", "grab",
            "pick"}}, {"tpo", "自动送蛋回基地", {"base", "garden", "pad"}}, {"prm2", "自动放蛋孵化", {"incubator", "hatch", "place"}}, {"prm3", "自动收宠物进围栏", {"pen", "collect",
            "park"}}, {"prm4", "自动练跑步机速度", {"treadmill", "run", "train", "speed"}}, {"btn2", "自动升级跑步机", {"upgrade", "treadmill"}}, {"btn3", "自动升级基地", {"upgrade",
            "base", "garden"}}, {"btn4", "自动领图鉴奖励", {"index", "discover", "claim", "reward"}}, {"btn5", "自动卖蛋台", {"sell", "stand"}}, {"btn9", "自动上锁基地", {"lock",
            "base"}}, {"btn6", "自动合成宠物", {"fuse", "merge", "combine"}}, {"btn7", "自动领每日奖励", {"daily", "reward", "claim"}}, {"itm", "蛋描边", {"egg"}}, {"itm2", "稀有蛋高亮",
            {"divine", "eternal", "secret", "mythic", "legend"}}, {"itm3", "变异蛋高亮", {"rainbow", "diamond", "lava", "shadow", "mutat"}}, {"itm4", "巨型蛋高亮", {"huge",
            "mega", "colossal", "giant"}}, {"mon", "野宠/守护者描边", {"guardian", "pet", "animal", "chicken", "dragon"}}, {"vis", "玩家描边"}, {"anm", "宠物名字标签", {"pet",
            "animal"}}, {"rada", "稀有蛋雷达"}, {"tpo2", "传到最近蛋", {"nest", "egg"}}, {"tpo3", "传到基地", {"base", "garden"}}, {"tpo4", "传到孵化器", {"incubator", "hatch"}}, {
            "tpo5", "传到跑步机", {"treadmill"}}, {"tpo6", "传到商店", {"shop", "store"}}, {"tpo7", "传到卖蛋台", {"sell", "stand"}}, {"tpp", "传送到随机玩家"}, {"info", "现金/速度/宠物数"}, {
            "dex", "图鉴进度"}, {"nomad", "夜晚稀有蛋提醒"}, {"anti", "防摔保护"}, {"slow", "锁住速度"}, {"hop", "跳到人少的服务器"}, {"infjump", "自动跳（防卡）"}, {"scan", "相机自动扫视"}, {"afk",
            "自动挂机防踢"}, {"alert", "附近玩家报警"}, {"chat", "自动喊话卖宠物（默认关）"}, {"btn8", "自动完成每日任务", {"task", "quest", "complete"}}, {"itm5", "孵化器描边", {"incubator", "hatch"}}
            , {"spd", "移动速度"}, {"jmp", "跳跃高度"}, {"fly", "飞行"}, {"noc", "穿墙"}, {"god", "无敌锁血"}, {"heal", "残血回满"}, {"night", "夜视"}, {"rad", "雷达"}, {"tps", "往天上抬"}, {
            "save", "记点/回点"}, {"re", "重进本服"}, {"aim", "视角对准最近宠物"}, {"pos", "显示我的坐标"}, {"fov", "视野大小"}, {"sz", "角色大小"}, {"ping", "显示网络延迟"}, {"invis", "隐身"}, {"prm",
            "自动交互"}, {"btn", "自动点界面按钮"}, {"rareSel", "按稀有度筛选蛋"}, {"upd", "查看更新内容"}, {"nm", "玩家名字"}, {"fps", "帧率显示"}, {"hitter", "自动反击（被打自动还手）"}, {"hitinfo", "受击提示"}
            , {"env", "环境信息（注入器/账号/服务器）"}, {"cosHat", "装饰·发光帽子"}, {"cosTrail", "装饰·拖尾"}, {"cosGlow", "装饰·角色光"}, {"cosRing", "装饰·脚下光圈"}}}, nf_wt = {"通缉包", "star", {{
            "spd", "移动速度"}, {"jmp", "跳跃高度"}, {"god", "无敌锁血"}, {"heal", "残血回满"}, {"sit", "导航到奥菲的价值兑换", {p = {- 2907.688, 37.1, 1444.748}}}, {"sit", "导航到绿洲银行", {p = {
            - 431.537, 39.611, - 1400.083}}}, {"sit", "导航到绿洲城警察", {p = {2578.024, 119.169, - 718.58}}}, {"sit", "导航到金库", {p = {- 400.492, 163.152, - 1242.726}}}, {
            "sit", "导航到犯罪基地", {p = {- 5981.506, 37.268, 1245.22}}}, {"sit", "导航到烈焰要塞", {p = {- 1494.585, 41.165, 3364.561}}}, {"prm", "自动拾取金条宝石", {"gold", "bar",
            "ingot", "sapphire", "gift", "present"}}, {"prm2", "自动捡现金袋", {"cash", "bag", "money"}}, {"clk", "自动点按物件"}, {"btn", "自动收银/ATM", {"atm", "register",
            "cash", "bank", "collect"}}, {"bank", "自动抢银行（走到钱堆按E）"}, {"reg", "自动收银机（找收银台按E）"}, {"btn2", "自动存钱", {"atm", "deposit", "bank"}}, {"btn3", "自动买武器", {"gun",
            "weapon", "ammo", "buy"}}, {"btn4", "自动买载具", {"car", "vehicle", "buy"}}, {"btn5", "自动领警察工资", {"salary", "paycheck", "claim"}}, {"btn6", "自动领任务奖励", {
            "reward", "mission", "claim"}}, {"itm", "钱袋描边", {"cash", "bag", "money"}}, {"itm2", "载具描边", {"car", "vehicle", "bike"}}, {"itm3", "商店描边", {"shop",
            "store", "jewelry", "mall"}}, {"mon", "警察/罪犯描边"}, {"vis", "玩家描边"}, {"aim", "视角对准最近敌人"}, {"rad", "雷达"}, {"tpo", "传到最近商店", {"shop", "store", "mall"}}, {
            "tpo2", "传到最近载具", {"car", "vehicle"}}, {"tpo3", "传到珠宝店", {"jewelry", "diamond"}}, {"dmg", "武器伤害拉满"}, {"atk", "自动开火"}, {"noc", "穿墙"}, {"night", "夜视"}, {
            "pull", "把最近载具拉过来"}, {"slow", "锁住速度"}, {"anti", "防摔保护"}, {"invis", "隐身"}, {"infjump", "自动跳（防卡）"}, {"hop", "跳到人少的服务器"}, {"save", "记点/回点"}, {"re", "重进本服"}
            , {"upd", "查看更新内容"}, {"nm", "玩家名字"}, {"fly", "飞行"}, {"tpp", "传送到随机玩家"}, {"fps", "帧率显示"}, {"alert", "危险靠近提醒"}, {"nomad", "自动漫游防挂机"}, {"afk",
            "反挂机微动（3~6分钟）"}, {"hitter", "自动反击（被打自动还手）"}, {"hitinfo", "受击提示"}, {"env", "环境信息（注入器/账号/服务器）"}, {"cosHat", "装饰·发光帽子"}, {"cosTrail", "装饰·拖尾"}, {"cosGlow",
            "装饰·角色光"}, {"cosRing", "装饰·脚下光圈"}}}, nf_gb = {"花园包", "leaf", {{"prm", "自动收菜", {"harvest", "collect", "crop", "plant"}}, {"prm2", "自动浇水", {"water",
            "plant", "crop"}}, {"prm3", "自动播种", {"plant", "seed", "sow"}}, {"prm4", "自动施肥", {"fertilize", "soil"}}, {"clk", "自动点按物件"}, {"btn", "自动卖果实", {"sell"}}, {
            "btn2", "自动买种子", {"buy", "seed"}}, {"btn3", "自动买工具", {"buy", "tool", "shovel", "watering"}}, {"btn4", "自动升级土地", {"upgrade", "plot", "land"}}, {"btn5",
            "自动领每日奖励", {"daily", "reward", "claim"}}, {"btn6", "自动完成订单", {"order", "deliver", "quest"}}, {"itm", "果实/种子描边", {"fruit", "seed", "crop", "plant"}}, {
            "itm2", "作物描边", {"crop", "plant", "tree", "bush"}}, {"itm3", "金币/宝箱描边", {"coin", "cash", "chest"}}, {"mon", "动物描边"}, {"tpo", "传到最近作物", {"plant", "crop",
            "fruit"}}, {"tpo2", "传到商店", {"shop", "store", "market"}}, {"tpo3", "传到水源", {"water", "well", "pond"}}, {"spd", "移动速度"}, {"jmp", "跳跃高度"}, {"vis", "玩家描边"}
            , {"nm", "玩家名字"}, {"aim", "视角对准最近动物"}, {"rad", "雷达"}, {"god", "无敌锁血"}, {"heal", "残血回满"}, {"fly", "飞行"}, {"noc", "穿墙"}, {"night", "夜视"}, {"tpp",
            "传送到随机玩家"}, {"tps", "往天上抬"}, {"slow", "锁住速度"}, {"anti", "防摔保护"}, {"invis", "隐身"}, {"dodge", "危险靠近自动撤离"}, {"anm", "动物名字标签", {"animal", "pet"}}, {"btn8",
            "自动完成订单结算", {"order", "deliver", "submit"}}, {"hop", "跳到人少的服务器"}, {"save", "记点/回点"}, {"re", "重进本服"}, {"tpo4", "传到最近宝箱", {"chest", "box"}}, {"itm4",
            "宝箱描边", {"chest", "box", "loot"}}, {"btn7", "自动领在线奖励", {"playtime", "gift", "claim"}}, {"prm5", "自动除虫", {"bug", "pest", "spray"}}, {"upd", "查看更新内容"}, {
            "fps", "帧率显示"}, {"alert", "危险靠近提醒"}, {"nomad", "自动漫游防挂机"}, {"afk", "反挂机微动（3~6分钟）"}, {"hitter", "自动反击（被打自动还手）"}, {"hitinfo", "受击提示"}, {"env",
            "环境信息（注入器/账号/服务器）"}, {"cosHat", "装饰·发光帽子"}, {"cosTrail", "装饰·拖尾"}, {"cosGlow", "装饰·角色光"}, {"cosRing", "装饰·脚下光圈"}}}, nf_sd = {"圣地亚哥包", "car", {{"spd",
            "移动速度"}, {"jmp", "跳跃高度"}, {"vis", "玩家描边"}, {"itm", "车辆描边", {"car", "vehicle", "truck", "bike", "boat"}}, {"itm2", "钱/道具描边", {"money", "cash", "item",
            "bag"}}, {"itm3", "工作点描边", {"job", "work", "office"}}, {"aura", "杀戮光环"}, {"tpp", "传送到随机玩家"}, {"tpo", "传到最近车", {"car", "vehicle"}}, {"tpo2", "传到银行", {
            "bank", "atm"}}, {"tpo3", "传到工作点", {"job", "work", "office"}}, {"pull", "把最近载具拉过来"}, {"prm", "自动交互"}, {"prm2", "自动上班打卡", {"work", "punch", "shift",
            "clock"}}, {"clk", "自动点按物件"}, {"btn", "自动领工资", {"salary", "paycheck", "claim", "collect"}}, {"btn2", "自动存钱", {"atm", "bank", "deposit"}}, {"btn3",
            "自动买印钞机", {"printer", "buy"}}, {"btn4", "自动领任务奖励", {"reward", "claim"}}, {"btn5", "自动交任务结算", {"turn in", "submit", "complete", "finish", "deliver"}}, {
            "fly", "飞行"}, {"night", "夜视"}, {"aim", "视角对准最近敌人"}, {"rad", "雷达"}, {"god", "无敌锁血"}, {"heal", "残血回满"}, {"noc", "穿墙"}, {"slow", "锁住速度"}, {"anti", "防摔保护"},
            {"invis", "隐身"}, {"dodge", "危险靠近自动撤离"}, {"anm", "现金名字标签", {"cash", "money"}}, {"infjump", "自动跳（防卡）"}, {"tps", "往天上抬"}, {"save", "记点/回点"}, {"re", "重进本服"}
            , {"hop", "跳到人少的服务器"}, {"upd", "查看更新内容"}, {"btn6", "自动接任务", {"task", "mission", "accept"}}, {"tpo4", "传到加油站", {"gas", "fuel", "station"}}, {"nm", "玩家名字"}
            , {"fps", "帧率显示"}, {"alert", "危险靠近提醒"}, {"nomad", "自动漫游防挂机"}, {"afk", "反挂机微动（3~6分钟）"}, {"hitter", "自动反击（被打自动还手）"}, {"hitinfo", "受击提示"}, {"env",
            "环境信息（注入器/账号/服务器）"}, {"cosHat", "装饰·发光帽子"}, {"cosTrail", "装饰·拖尾"}, {"cosGlow", "装饰·角色光"}, {"cosRing", "装饰·脚下光圈"}}}, nf_sa = {"圣奥里包", "money", {{"spd",
            "移动速度"}, {"jmp", "跳跃高度"}, {"prm", "自动交互"}, {"prm2", "自动送外卖", {"pizza", "deliver", "food", "order"}}, {"prm3", "自动送报纸信件", {"newspaper", "mail", "letter",
            "deliver"}}, {"clk", "自动点按物件"}, {"btn", "自动领工资", {"paycheck", "salary", "wage", "claim", "collect"}}, {"btn2", "自动存钱", {"atm", "bank", "deposit"}}, {
            "btn3", "自动取钱", {"withdraw", "atm"}}, {"btn4", "自动买印钞机", {"printer", "money", "buy"}}, {"itm", "钱/道具描边", {"money", "cash", "coin", "item"}}, {"itm2",
            "外卖/食物描边", {"pizza", "burger", "food", "order"}}, {"itm3", "车辆描边", {"car", "vehicle", "bike", "bus"}}, {"aura", "杀戮光环"}, {"vis", "玩家描边"}, {"nm", "玩家名字"}
            , {"pinfo", "玩家信息（队伍/血量/距离）"}, {"tpp", "传送到随机玩家"}, {"tpo", "传到最近目标", {"money", "cash", "job", "task"}}, {"tpo2", "传到银行", {"bank", "atm"}}, {"tpo3",
            "传到餐厅", {"pizza", "restaurant", "burger"}}, {"pull", "把最近载具拉过来"}, {"loc", "地点传送（游戏内地点表）"}, {"aim", "视角对准最近敌人"}, {"rad", "雷达"}, {"god", "无敌锁血"}, {"heal",
            "残血回满"}, {"fly", "飞行"}, {"noc", "穿墙"}, {"night", "夜视"}, {"slow", "锁住速度"}, {"anti", "防摔保护"}, {"invis", "隐身"}, {"dodge", "危险靠近自动撤离"}, {"anm", "现金名字标签", {
            "money", "cash"}}, {"infjump", "自动跳（防卡）"}, {"hop", "跳到人少的服务器"}, {"save", "记点/回点"}, {"re", "重进本服"}, {"btn5", "自动交任务结算", {"turn in", "submit", "complete",
            "finish", "deliver"}}, {"upd", "查看更新内容"}, {"fps", "帧率显示"}, {"alert", "危险靠近提醒"}, {"nomad", "自动漫游防挂机"}, {"afk", "反挂机微动（3~6分钟）"}, {"hitter", "自动反击（被打自动还手）"}
            , {"hitinfo", "受击提示"}, {"env", "环境信息（注入器/账号/服务器）"}, {"cosHat", "装饰·发光帽子"}, {"cosTrail", "装饰·拖尾"}, {"cosGlow", "装饰·角色光"}, {"cosRing", "装饰·脚下光圈"}}},
            nf_vio = {"暴力区包", "sword", {{"itm", "发电机描边", {"generator", "gen", "fuse", "repair", "machine"}}, {"prm", "自动修发电机", {"generator", "gen", "fuse", "repair"}
            }, {"itm2", "出口大门描边", {"gate", "exit", "door", "lever", "switch", "power"}}, {"prm2", "自动开大门", {"gate", "exit", "lever", "switch", "power"}}, {"itm3",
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
        local d042f1 = e1de6d1[deb09bc9f];
        if d042f1 and(deb09bc9f == "nf" or deb09bc9f == "nf_gen") then
            local aa0a7 = nil;
            for ff6de86b, f562df46 in pairs(bd6960) do
                for e8e6ca, cf5aed00d1 in ipairs(f562df46.ids or {}) do
                    if e1833 == tostring(cf5aed00d1) then
                        aa0a7 = ff6de86b;
                        break
                    end
                end;
                if aa0a7 then
                    break
                end
            end;
            if aa0a7 and e1de6d1[aa0a7] then
                d042f1 = e1de6d1[aa0a7]
            end
        end;
        if not d042f1 then
            if e1833 == "301549746" or e1833 == "114234929420007" then
                d042f1 = e1de6d1.nf_cs
            elseif e1833 == "104841616983113" then
                d042f1 = e1de6d1.nf_sa
            elseif e1833 == "136020512003847" then
                d042f1 = e1de6d1.nf_sd
            else
                d042f1 = e1de6d1.nf_gen
            end
        end;
        local d49198 = d042f1[3];
        local ae9beb = f2aa4f2aea:Tab({Title = d042f1[1], Icon = d042f1[2], Locked = false});
        local c5a97f16cf = {ae9beb};
        if deb09bc9f == "nf_ink" then
            pcall(function() ae9beb:Paragraph({Title = "先看这条", Desc = "这个服公告写明作弊永久封，传送、飞行、无敌都属于高风险，建议只开描边和自动 QTE，别在主号试", Image = "triangle-exclamation",
                ImageSize = 26})
            end)
        end;
        if deb09bc9f == "nf_wt" then
            pcall(function() ae9beb:Paragraph({Title = "通缉提示", Desc = "这个服直接瞬移会秒封，固定点已经改成自动寻路走过去，路上卡住就点一下跳跃", Image = "triangle-exclamation", ImageSize = 26})
            end)
        end;
        local ddb41 = math.ceil(# d042f1[3] / 20);
        for bbd824 = 2, ddb41 do
            pcall(function() c5a97f16cf[bbd824] = f2aa4f2aea:Tab({Title = d042f1[1] .. " · " .. tostring(bbd824), Icon =(bbd824 == ddb41) and "cog" or "star",
                Locked = false})
            end)
        end;
        local function acdb805d98(ee21a7de31)
            local ff04b = math.floor((ee21a7de31 - 1) / 20) + 1;
            return c5a97f16cf[ff04b] or c5a97f16cf[# c5a97f16cf] or ae9beb
        end;
        local eea4b5 = {};
        local b17f28e3 = true;
        local e895f37e = 3;
        local d6e7b = 0;
        local e6f4e37 = true;
        local d2c59f8bc3 = true;
        local fbcfa7a6 = {};
        local fa5179f03 = 0;
        local d4ed80db4a = true;
        local ce1adf = 140;
        local c4f76c9 = {t = 0, list = {}};
        local cd6d2c90 = {t = 0, list = {}};
        local ffbdcf = "";
        local fc9aa40a = 0;
        local c4928c916 = 0;
        local e51caba = 0;
        local f609feaff = 0;
        local dd23bc818 = 60;
        local fe4f54f3af = false;
        local e79840b = {};
        local a21604149d = false;
        local d10e39bda2 = nil;
        local ee4c9 = nil;
        local d557bdca5 = true;
        local b9c0aade8d = 420;
        local fca76 = true;
        local function d670a26(d6571dc, a9045f7065)
            for e6f9903 = 1, d6571dc do
                local dc4780 = pcall(a9045f7065);
                if dc4780 then
                    return true
                end;
                task.wait(0.25)
            end;
            return false
        end;
        local d2ac7cdf1 = true;
        local b1967 = 0;
        local function b7ad8da877(d2bac8732) task.wait(d2bac8732 +(b17f28e3 and math.random() * 0.22 or 0))
        end;
        local function b0b6fed1e()
            if e895f37e > 0 and(os.clock() - d6e7b) < e895f37e then
                return false
            end;
            d6e7b = os.clock();
            return true
        end;
        local function cdd5f()
            return "NF/resume_" .. tostring(game.PlaceId) .. ".txt"
        end;
        local function f74c69() pcall(function()
                if not d2c59f8bc3 then
                    return
                end;
                if not isfolder("NF") then
                    makefolder("NF")
                end;
                local b5b34 = {};
                for f25a8, adecd in pairs(eea4b5) do
                    if type(f25a8) == "number" then
                        if adecd == true or adecd == false then
                            b5b34[# b5b34 + 1] = "#" .. tostring(f25a8) .. "|" ..(adecd and "1" or "0")
                        end
                    elseif f25a8 ~= "spdVal" and f25a8 ~= "followKws" then
                        if adecd == true or adecd == false then
                            b5b34[# b5b34 + 1] = tostring(f25a8) .. "|" ..(adecd and "1" or "0")
                        end
                    end
                end;
                writefile(cdd5f(), table.concat(b5b34, "\n"))
            end)
        end;
        local function be54b1() pcall(function()
                if not isfile(cdd5f()) then
                    return
                end;
                local e352bf = readfile(cdd5f());
                for cf808 in string.gmatch(e352bf, "[^\n]+") do
                    local aba6ec, ac79f6 = string.match(cf808, "^([^|]+)|(.+)$");
                    if aba6ec and ac79f6 then
                        fbcfa7a6[aba6ec] =(ac79f6 == "1")
                    end
                end
            end)
        end;
        pcall(be54b1);
        local function a3ba0b() pcall(function()
                local a2daa83 = workspace.CurrentCamera;
                if a2daa83 then
                    a2daa83.CFrame = a2daa83.CFrame * CFrame.Angles(0, math.rad(math.random(- 14, 14)), 0)
                end
            end);
            pcall(function()
                local c870108f2 = charParts();
                if c870108f2 then
                    c870108f2:Move(Vector3.new(math.random(- 1, 1), 0, math.random(- 1, 1)), false);
                    task.wait(0.26);
                    c870108f2:Move(Vector3.zero, false)
                end
            end)
        end;
        local function db858652() pcall(function()
                local f1354 = game:GetService("Players").LocalPlayer;
                local b2eb19b0 = f1354.Character;
                if not b2eb19b0 then
                    return
                end;
                for e321580, d0c77b11 in ipairs(b2eb19b0:GetDescendants()) do
                    if d0c77b11:IsA("BillboardGui") or d0c77b11:IsA("TextLabel") and d0c77b11.Parent and d0c77b11.Parent:IsA("BillboardGui") then
                        pcall(function() d0c77b11.Enabled = false
                        end)
                    end
                end
            end)
        end;
        local a9d5ce = nil;
        local a4e09a788e = nil;
        local adea10 = nil;
        local f0183afea = nil;
        local e61025a8d = nil;
        local ea2b4c7ca = nil;
        local b27907 = 0;
        local b363504 = 0;
        local aa880a2e = 0;
        local aa2892d = nil;
        local c461bea326 = 0;
        local d995c239 = nil;
        local a9b902e = nil;
        local b53658645 = false;
        local c8ad4b1 = false;
        local df6b5631 = nil;
        local f55e0e1a9 = nil;
        local function c492a18536()
            local c7662 = af5c1a1.Character;
            if not c7662 then
                return nil
            end;
            local e3f7a = c7662:FindFirstChildOfClass("Humanoid");
            local f0e90 = c7662:FindFirstChild("HumanoidRootPart");
            if e3f7a and f0e90 then
                return e3f7a, f0e90
            end;
            return nil
        end;
        local fb26794 = setmetatable({}, {__mode = "k"});
        local b84cd = {};
        local db88cc3401 = 0;
        local function c3681a(fe787, f163b8)
            if not f163b8 or # f163b8 == 0 then
                return true
            end;
            local edb9a2bf = b84cd[fe787];
            if not edb9a2bf then
                edb9a2bf = string.lower(tostring(fe787));
                if db88cc3401 > 900 then
                    b84cd = {};
                    db88cc3401 = 0
                end;
                b84cd[fe787] = edb9a2bf;
                db88cc3401 = db88cc3401 + 1
            end;
            local b414cf845 = fb26794[f163b8];
            if not b414cf845 then
                b414cf845 = {};
                for b0914e = 1, # f163b8 do
                    b414cf845[b0914e] = string.lower(f163b8[b0914e])
                end;
                fb26794[f163b8] = b414cf845
            end;
            for df54af5 = 1, # b414cf845 do
                if string.find(edb9a2bf, b414cf845[df54af5], 1, true) then
                    return true
                end
            end;
            return false
        end;
        local function e0c4e(b448b608)
            return "NFK_" .. tostring(b448b608)
        end;
        local da997 = {};
        local function ff350e6(c0f53f9)
            if da997[c0f53f9] then
                pcall(function() da997[c0f53f9]:Destroy()
                end);
                da997[c0f53f9] = nil
            end
        end;
        local function d3dd314() pcall(function()
                local d42744280 = af5c1a1.Character;
                local e5e85074d = d42744280 and d42744280:FindFirstChild("HumanoidRootPart");
                local bd8cac = d42744280 and d42744280:FindFirstChild("Head");
                if not d42744280 or not e5e85074d then
                    return
                end;
                if eea4b5.cosHat and bd8cac then
                    if da997.hat and da997.hat.Parent ~= d42744280 then
                        ff350e6("hat")
                    end;
                    if not da997.hat then
                        local c7d3efc4bb = Instance.new("Part");
                        c7d3efc4bb.Name = "NFHat";
                        c7d3efc4bb.Size = Vector3.new(2.2, 0.4, 2.2);
                        c7d3efc4bb.Color = Color3.fromHSV(math.random(), 0.7, 1);
                        c7d3efc4bb.Material = Enum.Material.Neon;
                        c7d3efc4bb.CanCollide = false;
                        c7d3efc4bb.Massless = true;
                        c7d3efc4bb.TopSurface = Enum.SurfaceType.Smooth;
                        c7d3efc4bb.BottomSurface = Enum.SurfaceType.Smooth;
                        c7d3efc4bb.Parent = d42744280;
                        c7d3efc4bb.CFrame = bd8cac.CFrame * CFrame.new(0, 1.1, 0);
                        local dade725 = Instance.new("WeldConstraint");
                        dade725.Part0 = c7d3efc4bb;
                        dade725.Part1 = bd8cac;
                        dade725.Parent = c7d3efc4bb;
                        da997.hat = c7d3efc4bb
                    end
                else
                    ff350e6("hat")
                end;
                if eea4b5.cosRing then
                    if da997.ring and da997.ring.Parent ~= d42744280 then
                        ff350e6("ring")
                    end;
                    if not da997.ring then
                        local f9a365 = Instance.new("Part");
                        f9a365.Name = "NFRing";
                        f9a365.Shape = Enum.PartType.Cylinder;
                        f9a365.Size = Vector3.new(0.12, 7, 7);
                        f9a365.Color = Color3.fromRGB(120, 210, 255);
                        f9a365.Material = Enum.Material.Neon;
                        f9a365.Transparency = 0.35;
                        f9a365.CanCollide = false;
                        f9a365.Massless = true;
                        f9a365.Parent = d42744280;
                        f9a365.CFrame = e5e85074d.CFrame * CFrame.new(0, - 3, 0) * CFrame.Angles(0, 0, math.rad(90));
                        local bfc3570 = Instance.new("WeldConstraint");
                        bfc3570.Part0 = f9a365;
                        bfc3570.Part1 = e5e85074d;
                        bfc3570.Parent = f9a365;
                        da997.ring = f9a365
                    end
                else
                    ff350e6("ring")
                end;
                if eea4b5.cosGlow then
                    if da997.glow and da997.glow.Parent ~= e5e85074d then
                        ff350e6("glow")
                    end;
                    if not da997.glow then
                        local e8add43 = Instance.new("PointLight");
                        e8add43.Name = "NFGlow";
                        e8add43.Color = Color3.fromRGB(120, 210, 255);
                        e8add43.Range = 14;
                        e8add43.Brightness = 1.6;
                        e8add43.Parent = e5e85074d;
                        da997.glow = e8add43
                    end
                else
                    ff350e6("glow")
                end;
                if eea4b5.cosTrail then
                    if da997.trail and da997.trail.Parent ~= e5e85074d then
                        ff350e6("trail");
                        ff350e6("tr1");
                        ff350e6("tr2")
                    end;
                    if not da997.trail then
                        local c5ef3ad = Instance.new("Attachment");
                        c5ef3ad.Name = "NFTr0";
                        c5ef3ad.Position = Vector3.new(0, 0.9, 0);
                        c5ef3ad.Parent = e5e85074d;
                        local c8c5b90 = Instance.new("Attachment");
                        c8c5b90.Name = "NFTr1";
                        c8c5b90.Position = Vector3.new(0, - 0.9, 0);
                        c8c5b90.Parent = e5e85074d;
                        local e4baaa329 = Instance.new("Trail");
                        e4baaa329.Name = "NFTrail";
                        e4baaa329.Attachment0 = c5ef3ad;
                        e4baaa329.Attachment1 = c8c5b90;
                        e4baaa329.Lifetime = 0.55;
                        e4baaa329.MinLength = 0.1;
                        e4baaa329.LightEmission = 0.6;
                        e4baaa329.Color = ColorSequence.new(Color3.fromRGB(120, 210, 255), Color3.fromRGB(210, 120, 255));
                        e4baaa329.Parent = e5e85074d;
                        da997.trail = e4baaa329;
                        da997.tr1 = c5ef3ad;
                        da997.tr2 = c8c5b90
                    end
                else
                    ff350e6("trail");
                    ff350e6("tr1");
                    ff350e6("tr2")
                end
            end)
        end;
        local cdc2c67a69 = setmetatable({}, {__mode = "k"});
        local function d9fd17(b18aebd)
            local ab412 = af5c1a1.Character;
            local bc59f3 = ab412 and ab412:FindFirstChild("HumanoidRootPart");
            if not bc59f3 or not b18aebd.Parent then
                return false
            end;
            local ab390441, eeae377 = pcall(function()
                return b18aebd.Position
            end);
            if not ab390441 or not eeae377 then
                return false
            end;
            return(eeae377 - bc59f3.Position).Magnitude > b9c0aade8d
        end;
        local function e1aceb7d8c(a5db2c, bff7b4, f08436f5)
            if d9fd17(a5db2c) then
                local bf7802d = a5db2c:FindFirstChild(f08436f5);
                if bf7802d then
                    bf7802d:Destroy()
                end;
                return
            end;
            if a5db2c:FindFirstChild(f08436f5) then
                return
            end;
            local ab67e = Instance.new("Highlight");
            ab67e.Name = f08436f5;
            ab67e.FillColor = bff7b4;
            ab67e.FillTransparency = 0.5;
            ab67e.OutlineColor = bff7b4;
            ab67e.Parent = a5db2c;
            cdc2c67a69[a5db2c] = f08436f5
        end;
        local function b5876()
            for f801320a0a, cc243 in pairs(cdc2c67a69) do
                if not f801320a0a.Parent then
                    cdc2c67a69[f801320a0a] = nil
                elseif d9fd17(f801320a0a) then
                    local df1a700c = f801320a0a:FindFirstChild(cc243);
                    if df1a700c then
                        df1a700c:Destroy()
                    end;
                    cdc2c67a69[f801320a0a] = nil
                end
            end
        end;
        local function c644494(b6f3bc, a5dc56022c)
            local d6b9ec22b = b6f3bc:FindFirstChild(a5dc56022c);
            if d6b9ec22b then
                d6b9ec22b:Destroy()
            end
        end;
        local function d783e(ebe83ee755)
            return ebe83ee755.Character
        end;
        local c8740 = {};
        local function c0704d5(ccf35a65, ec868)
            local c555f53 = c8740[ccf35a65];
            if c555f53 then
                pcall(function() c555f53:Disconnect()
                end);
                c8740[ccf35a65] = nil
            end;
            local function eb2b7()
                for a4c24ee, bfd9da87c in ipairs(a3ac5d63c5:GetPlayers()) do
                    pcall(function()
                        local ae99a64 = bfd9da87c.Character;
                        local cea63 = ae99a64 and(ae99a64:FindFirstChild("Head") or ae99a64:FindFirstChild("HumanoidRootPart"));
                        if cea63 then
                            local aba309a832 = cea63:FindFirstChild(ccf35a65);
                            if aba309a832 then
                                aba309a832:Destroy()
                            end
                        end
                    end)
                end
            end;
            if not ec868 then
                eb2b7();
                return
            end;
            local b7c3c = 0;
            local function e8b7fbd()
                for c5889f4, d4e4bef52a in ipairs(a3ac5d63c5:GetPlayers()) do
                    if d4e4bef52a ~= af5c1a1 then
                        pcall(function()
                            local de2271e1 = d4e4bef52a.Character;
                            if not de2271e1 then
                                return
                            end;
                            local ab938a090 = de2271e1:FindFirstChild("Head") or de2271e1:FindFirstChild("HumanoidRootPart");
                            if not ab938a090 then
                                return
                            end;
                            local dd2e76 = ab938a090:FindFirstChild(ccf35a65);
                            if not dd2e76 then
                                dd2e76 = Instance.new("BillboardGui");
                                dd2e76.Name = ccf35a65;
                                dd2e76.Size = UDim2.new(0, 170, 0, 34);
                                dd2e76.StudsOffset = Vector3.new(0, 2.2, 0);
                                dd2e76.AlwaysOnTop = true;
                                dd2e76.Parent = ab938a090;
                                local f723d79aef = Instance.new("TextLabel");
                                f723d79aef.Size = UDim2.new(1, 0, 1, 0);
                                f723d79aef.BackgroundTransparency = 1;
                                f723d79aef.TextColor3 = Color3.fromRGB(140, 230, 255);
                                f723d79aef.TextStrokeTransparency = 0.55;
                                f723d79aef.TextScaled = true;
                                f723d79aef.Font = Enum.Font.GothamBold;
                                f723d79aef.Parent = dd2e76
                            end;
                            local a47fd = dd2e76:FindFirstChildOfClass("TextLabel");
                            if not a47fd then
                                return
                            end;
                            local c9c4670b = de2271e1:FindFirstChildOfClass("Humanoid");
                            local e54264f = d4e4bef52a.Team and d4e4bef52a.Team.Name or "无队伍";
                            local c4bbe4 = c9c4670b and math.floor(c9c4670b.Health) or 0;
                            local a83ac9b6e4 = af5c1a1.Character and af5c1a1.Character:FindFirstChild("HumanoidRootPart");
                            local d5800e = a83ac9b6e4 and math.floor((a83ac9b6e4.Position - ab938a090.Position).Magnitude) or 0;
                            a47fd.Text = e54264f .. " | " .. c4bbe4 .. "% | " .. d5800e .. "m"
                        end)
                    end
                end
            end;
            e8b7fbd();
            c8740[ccf35a65] = f464e8603.Heartbeat:Connect(function()
                if os.clock() - b7c3c < 0.5 then
                    return
                end;
                b7c3c = os.clock();
                e8b7fbd()
            end)
        end;
        local function b906ed347()
            if os.clock() - c4f76c9.t > 3 or # c4f76c9.list == 0 then
                c4f76c9.t = os.clock();
                local c15768605 = {};
                local a2806abd9c = 0;
                for db4f80467, cfec72 in ipairs(workspace:GetDescendants()) do
                    a2806abd9c = a2806abd9c + 1;
                    if a2806abd9c > 2200 then
                        break
                    end;
                    c15768605[# c15768605 + 1] = cfec72
                end;
                c4f76c9.list = c15768605
            end;
            return c4f76c9.list
        end;
        local function ccfde55d()
            if d4ed80db4a then
                local e3ef40c089 = # d49198;
                if e3ef40c089 == 0 then
                    return
                end;
                local c888494a = 0;
                while c888494a < 2 do
                    c4928c916 =(c4928c916 % e3ef40c089) + 1;
                    c888494a = c888494a + 1;
                    local d79f39c8a5 = d49198[c4928c916];
                    local a613fd0 = c4928c916;
                    local a0757 = d79f39c8a5[1];
                    if a0757 ~= "vis" and a0757 ~= "nm" and a0757 ~= "mon" and a0757 ~= "itm" and a0757 ~= "itm2" and a0757 ~= "itm3" and a0757 ~= "itm4" and a0757 ~= "itm5" then
                        local f163e6287 = false;
                        for ec81c6a66c = 1, e3ef40c089 do
                            if ec81c6a66c ~= a613fd0 then
                                local f15aedfa48 = d49198[ec81c6a66c][1];
                                if f15aedfa48 == "vis" or f15aedfa48 == "nm" or f15aedfa48 == "mon" or f15aedfa48 == "itm" or f15aedfa48 == "itm2" or f15aedfa48 == "itm3" or f15aedfa48 == "itm4" or f15aedfa48 == "itm5" then
                                    f163e6287 = true;
                                    break
                                end
                            end
                        end;
                        if not f163e6287 then
                            return
                        end
                    else
                        local c5b92eb098 = d79f39c8a5[3];
                        local cacfd299c1 = e0c4e(a613fd0);
                        local e0d0f9f7a = eea4b5[a613fd0];
                        local f43b1f = 0;
                        if a0757 == "vis" or a0757 == "nm" then
                            for ac6ca0ee7, e14f9257 in ipairs(a3ac5d63c5:GetPlayers()) do
                                if e14f9257 ~= af5c1a1 and f43b1f < ce1adf then
                                    f43b1f = f43b1f + 1;
                                    pcall(function()
                                        local e252b6 = d783e(e14f9257);
                                        if not e252b6 then
                                            return
                                        end;
                                        if a0757 == "vis" then
                                            if e0d0f9f7a then
                                                e1aceb7d8c(e252b6, Color3.fromRGB(255, 70, 90), cacfd299c1)
                                            else
                                                c644494(e252b6, cacfd299c1)
                                            end
                                        else
                                            local c7d086d7a = e252b6:FindFirstChild("Head") or e252b6:FindFirstChild("HumanoidRootPart");
                                            if c7d086d7a then
                                                local c57623ecdc = c7d086d7a:FindFirstChild(cacfd299c1);
                                                if e0d0f9f7a and not c57623ecdc then
                                                    local aa1726c047 = Instance.new("BillboardGui");
                                                    aa1726c047.Name = cacfd299c1;
                                                    aa1726c047.Size = UDim2.new(0, 120, 0, 28);
                                                    aa1726c047.StudsOffset = Vector3.new(0, 2, 0);
                                                    aa1726c047.AlwaysOnTop = true;
                                                    aa1726c047.Parent = c7d086d7a;
                                                    local c5629f7 = Instance.new("TextLabel");
                                                    c5629f7.Size = UDim2.new(1, 0, 1, 0);
                                                    c5629f7.BackgroundTransparency = 1;
                                                    c5629f7.Text = e14f9257.Name;
                                                    c5629f7.TextColor3 = Color3.fromRGB(120, 230, 255);
                                                    c5629f7.TextStrokeTransparency = 0.6;
                                                    c5629f7.TextScaled = true;
                                                    c5629f7.Font = Enum.Font.GothamBold;
                                                    c5629f7.Parent = aa1726c047
                                                elseif not e0d0f9f7a and c57623ecdc then
                                                    c57623ecdc:Destroy()
                                                end
                                            end
                                        end
                                    end)
                                end
                            end
                        else
                            pcall(function()
                                for bb4423964, d20d8a56de in ipairs(b906ed347()) do
                                    if f43b1f >= ce1adf then
                                        break
                                    end;
                                    if a0757 == "mon" then
                                        if d20d8a56de:IsA("Model") and d20d8a56de:FindFirstChildOfClass("Humanoid") then
                                            if a3ac5d63c5:GetPlayerFromCharacter(d20d8a56de) == nil then
                                                f43b1f = f43b1f + 1;
                                                if e0d0f9f7a then
                                                    e1aceb7d8c(d20d8a56de, Color3.fromRGB(120, 220, 255), cacfd299c1)
                                                else
                                                    c644494(d20d8a56de, cacfd299c1)
                                                end
                                            end
                                        end
                                    elseif d20d8a56de:IsA("BasePart") and c3681a(d20d8a56de.Name, c5b92eb098) then
                                        f43b1f = f43b1f + 1;
                                        if e0d0f9f7a then
                                            e1aceb7d8c(d20d8a56de, Color3.fromRGB(255, 215, 90), cacfd299c1)
                                        else
                                            c644494(d20d8a56de, cacfd299c1)
                                        end
                                    end
                                end
                            end)
                        end
                    end
                end;
                return
            end;
            for ea8ee166e, b36274 in ipairs(d49198) do
                local efb1fc = b36274[1];
                local a2006b = b36274[3];
                local adc6c22390 = e0c4e(ea8ee166e);
                local ce036d372 = eea4b5[ea8ee166e];
                if efb1fc == "vis" or efb1fc == "nm" then
                    for d49d01, ed412 in ipairs(a3ac5d63c5:GetPlayers()) do
                        if ed412 ~= af5c1a1 then
                            pcall(function()
                                local a0fe8aa8 = d783e(ed412);
                                if not a0fe8aa8 then
                                    return
                                end;
                                if efb1fc == "vis" then
                                    if ce036d372 then
                                        e1aceb7d8c(a0fe8aa8, Color3.fromRGB(255, 70, 90), adc6c22390)
                                    else
                                        c644494(a0fe8aa8, adc6c22390)
                                    end
                                else
                                    local e5d06a = a0fe8aa8:FindFirstChild("Head") or a0fe8aa8:FindFirstChild("HumanoidRootPart");
                                    if e5d06a then
                                        local ade2b79e7 = e5d06a:FindFirstChild(adc6c22390);
                                        if ce036d372 and not ade2b79e7 then
                                            local ef8fff93 = Instance.new("BillboardGui");
                                            ef8fff93.Name = adc6c22390;
                                            ef8fff93.Size = UDim2.new(0, 120, 0, 28);
                                            ef8fff93.StudsOffset = Vector3.new(0, 2, 0);
                                            ef8fff93.AlwaysOnTop = true;
                                            ef8fff93.Parent = e5d06a;
                                            local b5d5091873 = Instance.new("TextLabel");
                                            b5d5091873.Size = UDim2.new(1, 0, 1, 0);
                                            b5d5091873.BackgroundTransparency = 1;
                                            b5d5091873.Text = ed412.Name;
                                            b5d5091873.TextColor3 = Color3.fromRGB(120, 230, 255);
                                            b5d5091873.TextStrokeTransparency = 0.6;
                                            b5d5091873.TextScaled = true;
                                            b5d5091873.Font = Enum.Font.GothamBold;
                                            b5d5091873.Parent = ef8fff93
                                        elseif not ce036d372 and ade2b79e7 then
                                            ade2b79e7:Destroy()
                                        end
                                    end
                                end
                            end)
                        end
                    end
                elseif efb1fc == "mon" or efb1fc == "itm" or efb1fc == "itm2" or efb1fc == "itm3" or efb1fc == "itm4" or efb1fc == "itm5" then
                    pcall(function()
                        local efdc24 = 0;
                        for bf157377cd, fdd13d in ipairs(b906ed347()) do
                            efdc24 = efdc24 + 1;
                            if efdc24 > 2600 then
                                break
                            end;
                            if efb1fc == "mon" then
                                if fdd13d:IsA("Model") and fdd13d:FindFirstChildOfClass("Humanoid") then
                                    if a3ac5d63c5:GetPlayerFromCharacter(fdd13d) == nil then
                                        if ce036d372 then
                                            e1aceb7d8c(fdd13d, Color3.fromRGB(120, 220, 255), adc6c22390)
                                        else
                                            c644494(fdd13d, adc6c22390)
                                        end
                                    end
                                end
                            elseif efb1fc == "itm" or efb1fc == "itm2" or efb1fc == "itm3" or efb1fc == "itm4" or efb1fc == "itm5" then
                                if fdd13d:IsA("BasePart") and c3681a(fdd13d.Name, a2006b) then
                                    if ce036d372 then
                                        e1aceb7d8c(fdd13d, Color3.fromRGB(255, 215, 90), adc6c22390)
                                    else
                                        c644494(fdd13d, adc6c22390)
                                    end
                                end
                            end
                        end
                    end)
                end
            end
        end;
        local function a82dad()
            for d7539, be897 in pairs(cdc2c67a69) do
                pcall(function()
                    local f84450 = d7539:FindFirstChild(be897);
                    if f84450 then
                        f84450:Destroy()
                    end
                end);
                cdc2c67a69[d7539] = nil
            end
        end;
        local function bd202() pcall(function()
                for c98126d42, c39ad in ipairs(workspace:GetDescendants()) do
                    for b141847 = 1, # d49198 do
                        c644494(c39ad, e0c4e(b141847))
                    end
                end
            end);
            for e36538b393, b819a7c in ipairs(a3ac5d63c5:GetPlayers()) do
                pcall(function()
                    local b4d422c = b819a7c.Character;
                    if b4d422c then
                        for ca9ecce7 = 1, # d49198 do
                            c644494(b4d422c, e0c4e(ca9ecce7))
                        end;
                        local cc5b6 = b4d422c:FindFirstChild("Head") or b4d422c:FindFirstChild("HumanoidRootPart");
                        if cc5b6 then
                            for c3c5e04 = 1, # d49198 do
                                local d8a389fc = cc5b6:FindFirstChild(e0c4e(c3c5e04));
                                if d8a389fc and d8a389fc:IsA("BillboardGui") then
                                    d8a389fc:Destroy()
                                end
                            end
                        end
                    end
                end)
            end
        end;
        local function d2ecd3aa2(b1bd511a2c)
            local b1319f678f, caf02ce = c492a18536();
            if not caf02ce then
                return nil
            end;
            local f6b3040412, a5e6a = nil, 9999;
            local cd04ff3a21 = 0;
            for b39f5f46, e27fe1 in ipairs(workspace:GetDescendants()) do
                cd04ff3a21 = cd04ff3a21 + 1;
                if cd04ff3a21 > 2600 then
                    break
                end;
                if e27fe1:IsA("BasePart") and c3681a(e27fe1.Name, b1bd511a2c) then
                    local f2d870 =(e27fe1.Position - caf02ce.Position).Magnitude;
                    if f2d870 < a5e6a then
                        f6b3040412, a5e6a = e27fe1, f2d870
                    end
                end
            end;
            return f6b3040412
        end;
        local function ef1f942(e5ed967)
            if not e5ed967 then
                return
            end;
            local dd07b = false;
            pcall(function()
                if type(firesignal) == "function" and e5ed967.MouseButton1Click then
                    firesignal(e5ed967.MouseButton1Click);
                    dd07b = true
                end
            end);
            if dd07b then
                return
            end;
            if not e01b1 then
                return
            end;
            local aaaf7 = e5ed967.AbsolutePosition + e5ed967.AbsoluteSize * 0.5;
            pcall(function() e01b1:SendMouseButtonEvent(math.floor(aaaf7.X), math.floor(aaaf7.Y), 0, true, game, 1);
                task.wait(0.03);
                e01b1:SendMouseButtonEvent(math.floor(aaaf7.X), math.floor(aaaf7.Y), 0, false, game, 1)
            end)
        end;
        local function a1823f(ca1fe)
            local c5569c = ca1fe.Parent;
            while c5569c do
                if c5569c:IsA("GuiObject") and not c5569c.Visible then
                    return false
                end;
                c5569c = c5569c.Parent
            end;
            return true
        end;
        local function d5306fd()
            if not e79840b.btn then
                return
            end;
            local cc65ad6 = {};
            for bf1e48c3, bdfa854b1 in ipairs(d49198) do
                if string.sub(bdfa854b1[1], 1, 3) == "btn" and eea4b5[bf1e48c3] then
                    cc65ad6[# cc65ad6 + 1] = bdfa854b1[3]
                end
            end;
            if # cc65ad6 == 0 then
                return
            end;
            local eebc6836a9 = af5c1a1:FindFirstChildOfClass("PlayerGui");
            if not eebc6836a9 then
                return
            end;
            if os.clock() - cd6d2c90.t > 1.2 or # cd6d2c90.list == 0 then
                cd6d2c90.t = os.clock();
                local b781fb = {};
                local d80562b00 = 0;
                for b4da2, d93a8d8 in ipairs(eebc6836a9:GetDescendants()) do
                    d80562b00 = d80562b00 + 1;
                    if d80562b00 > 1600 then
                        break
                    end;
                    b781fb[# b781fb + 1] = d93a8d8
                end;
                cd6d2c90.list = b781fb
            end;
            for afdf1c05, e79833f in ipairs(cd6d2c90.list) do
                if(e79833f:IsA("TextButton") or e79833f:IsA("ImageButton")) and a1823f(e79833f) then
                    local ec240d5 = e79833f.Text or e79833f.Name or "";
                    for d9d1dc18 = 1, # cc65ad6 do
                        if c3681a(ec240d5, cc65ad6[d9d1dc18]) then
                            ef1f942(e79833f);
                            break
                        end
                    end
                end
            end
        end;
        local e796c583 = {};
        local function a2f2a2f4b(d0df3f4c)
            local fc4f27e7 = d0df3f4c.Parent;
            if fc4f27e7 and fc4f27e7:IsA("BasePart") then
                return fc4f27e7
            end;
            if fc4f27e7 and fc4f27e7:IsA("Attachment") and fc4f27e7.Parent and fc4f27e7.Parent:IsA("BasePart") then
                return fc4f27e7.Parent
            end;
            if fc4f27e7 and fc4f27e7:IsA("Model") then
                return fc4f27e7.PrimaryPart or fc4f27e7:FindFirstChildWhichIsA("BasePart")
            end;
            return nil
        end;
        local function ed838437(d9555bd)
            local efdc152 = a2f2a2f4b(d9555bd);
            if efdc152 then
                return efdc152.Position
            end;
            local b1ebd2 = d9555bd.Parent;
            if b1ebd2 and b1ebd2:IsA("Attachment") then
                return b1ebd2.WorldPosition
            end;
            return nil
        end;
        local function f6e0a7665(ab4d92)
            local ef350b79e = a2f2a2f4b(ab4d92);
            local a536376ad = ef350b79e and ef350b79e.Name or "";
            local b3f093fa18 = ab4d92.Parent;
            if b3f093fa18 and b3f093fa18:IsA("Model") then
                a536376ad = a536376ad .. " " .. b3f093fa18.Name
            end;
            if b3f093fa18 and b3f093fa18:IsA("Attachment") and b3f093fa18.Parent then
                a536376ad = a536376ad .. " " .. b3f093fa18.Parent.Name
            end;
            if a536376ad == "" then
                a536376ad = ab4d92.Name
            end;
            return a536376ad
        end;
        local function eb66b28c44()
            if not e79840b.prm then
                return
            end;
            local c92092225 = false;
            for a85cbb06, e9e24 in ipairs(d49198) do
                if string.sub(e9e24[1], 1, 3) == "prm" and eea4b5[a85cbb06] then
                    c92092225 = true;
                    break
                end
            end;
            if not c92092225 then
                return
            end;
            pcall(function()
                local fcb9f9e577, ca11e0b2 = c492a18536();
                if not ca11e0b2 then
                    return
                end;
                local e16bc, e48e42 = nil, 80;
                for a197a, f177aeaefc in ipairs(b906ed347()) do
                    if f177aeaefc:IsA("ProximityPrompt") and f177aeaefc.Enabled then
                        local f13c8e0dd6 = ed838437(f177aeaefc);
                        if f13c8e0dd6 and not(e796c583[f177aeaefc] and os.clock() - e796c583[f177aeaefc] < 0.6) then
                            local eb9c1 =(f13c8e0dd6 - ca11e0b2.Position).Magnitude;
                            if eb9c1 < e48e42 then
                                local a0a13e53 = f6e0a7665(f177aeaefc);
                                for f9f685c, a26dc in ipairs(d49198) do
                                    if string.sub(a26dc[1], 1, 3) == "prm" and eea4b5[f9f685c] and c3681a(a0a13e53, a26dc[3]) then
                                        e16bc, e48e42 = f177aeaefc, eb9c1;
                                        break
                                    end
                                end
                            end
                        end
                    end
                end;
                if e16bc then
                    e796c583[e16bc] = os.clock();
                    local e40be34c = tonumber(e16bc.HoldDuration) or 0;
                    e16bc:InputHoldBegin();
                    task.delay(math.max(0.12, e40be34c + 0.08), function() pcall(function() e16bc:InputHoldEnd()
                        end)
                    end)
                end
            end)
        end;
        local function c9b552d()
            if not e79840b.clk then
                return
            end;
            local a71f83a91 = false;
            for d304ad, f3615eb34 in ipairs(d49198) do
                if f3615eb34[1] == "clk" and eea4b5[d304ad] then
                    a71f83a91 = true;
                    break
                end
            end;
            if not a71f83a91 then
                return
            end;
            pcall(function()
                local b9ddd, baeab41ec1 = c492a18536();
                if not baeab41ec1 then
                    return
                end;
                for abdfb79c2, abcc5f in ipairs(b906ed347()) do
                    if abcc5f:IsA("ClickDetector") then
                        local b5a3618 = abcc5f.Parent;
                        if b5a3618 and b5a3618:IsA("BasePart") then
                            for db43e5978, e68937992b in ipairs(d49198) do
                                if e68937992b[1] == "clk" and eea4b5[db43e5978] then
                                    if c3681a(b5a3618.Name, e68937992b[3]) then
                                        pcall(function()
                                            if type(fireclickdetector) == "function" then
                                                fireclickdetector(abcc5f)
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
        local function ce93fcafe3() pcall(function()
                local f1e305b516 = af5c1a1:FindFirstChildOfClass("PlayerGui");
                if not f1e305b516 then
                    return
                end;
                for d8a32ad, a5ac4 in ipairs(f1e305b516:GetDescendants()) do
                    if a5ac4.Name == "Arrow" then
                        local d87f911e = a5ac4.Parent;
                        local a437406c08 = d87f911e and d87f911e:FindFirstChild("Medium");
                        if a437406c08 then
                            local ec305083 = d87f911e:FindFirstChild("TextButton") or d87f911e:FindFirstChildWhichIsA("TextButton");
                            local d96f95c4c4 = math.abs((a437406c08.Rotation - a5ac4.Rotation + 180) % 360 - 180);
                            if ec305083 and d96f95c4c4 <= 26 then
                                ef1f942(ec305083)
                            end
                        end
                    end
                end
            end)
        end;
        local function da5e7e03e(ef261b5fb) d670a26(3, function() af5c1a1:RequestStreamAroundAsync(ef261b5fb, 5)
            end)
        end;
        local function d75dbe(c976c73) task.spawn(function()
                local f91c8, e0a14, fbf56d20 = c492a18536();
                if not e0a14 or not fbf56d20 then
                    return
                end;
                local c5fc7, b89fc47d = pcall(function()
                    local ad17caf3 = game:GetService("PathfindingService");
                    local f637a1add4 = ad17caf3:CreatePath({AgentRadius = 2, AgentHeight = 5, AgentCanJump = true, AgentJumpHeight = 7, AgentMaxSlope = 45});
                    f637a1add4:ComputeAsync(fbf56d20.Position, c976c73);
                    return f637a1add4
                end);
                if c5fc7 and b89fc47d and b89fc47d.Status == Enum.PathStatus.Success then
                    for a85ac8e8, f13ff55 in ipairs(b89fc47d:GetWaypoints()) do
                        if not fbf56d20.Parent or not e0a14.Parent then
                            break
                        end;
                        e0a14:MoveTo(f13ff55.Position);
                        if f13ff55.Action == Enum.PathWaypointAction.Jump then
                            e0a14.Jump = true
                        end;
                        local ee1b21c3 = os.clock();
                        while os.clock() - ee1b21c3 < 1.2 do
                            if not fbf56d20.Parent or(fbf56d20.Position - f13ff55.Position).Magnitude < 4 then
                                break
                            end;
                            task.wait(0.1)
                        end
                    end;
                    if fbf56d20.Parent then
                        e0a14:MoveTo(c976c73)
                    end
                else
                    e0a14:MoveTo(c976c73)
                end
            end)
        end;
        local function ab034(ab8259b) d557bdca5 = ab8259b;
            if d10e39bda2 then
                d10e39bda2.Enabled = ab8259b
            end
        end;
        local function bb272b() pcall(function() d10e39bda2 = Instance.new("ScreenGui");
                d10e39bda2.Name = "NFKitHud";
                d10e39bda2.ResetOnSpawn = false;
                d10e39bda2.IgnoreGuiInset = true;
                d10e39bda2.Parent =(type(gethui) == "function" and gethui()) or game:GetService("CoreGui");
                ee4c9 = Instance.new("TextLabel");
                ee4c9.Size = UDim2.new(0, 240, 0, 22);
                ee4c9.Position = UDim2.new(0, 10, 1, - 32);
                ee4c9.BackgroundColor3 = Color3.fromRGB(10, 16, 26);
                ee4c9.BackgroundTransparency = 0.35;
                ee4c9.BorderSizePixel = 0;
                ee4c9.Font = Enum.Font.Code;
                ee4c9.TextSize = 13;
                ee4c9.TextColor3 = Color3.fromRGB(120, 210, 255);
                ee4c9.TextXAlignment = Enum.TextXAlignment.Left;
                ee4c9.Text = "NF | FPS -- | 内存 -- | 报错 0";
                ee4c9.Parent = d10e39bda2;
                d10e39bda2.Enabled = d557bdca5
            end)
        end;
        local function ca5be() e79840b.prm =(type(fireproximityprompt) == "function") or(type(getconnections) == "function");
            e79840b.clk =(type(getconnections) == "function");
            e79840b.btn =(type(firesignal) == "function") or(type(getconnections) == "function");
            if not a21604149d then
                a21604149d = true;
                local c29e01 = {};
                if not e79840b.clk then
                    table.insert(c29e01, "自动点按钮")
                end;
                if not e79840b.prm then
                    table.insert(c29e01, "自动对话抓取")
                end;
                if not e79840b.btn then
                    table.insert(c29e01, "自动按界面键")
                end;
                if # c29e01 > 0 then
                    ddfb66d0("当前执行器缺能力，已自动跳过：" .. table.concat(c29e01, "、"), 8)
                end
            end
        end;
        local function b77fb285f() d4ed80db4a = true;
            ce1adf = 70;
            b9c0aade8d = 220;
            pcall(a82dad)
        end;
        local function ae747b04a() ce1adf = 140;
            b9c0aade8d = 420
        end;
        local function f2f278e7()
            local f43002, e884b52fa6 = pcall(function()
                return game:HttpGet("https://games.roblox.com/v1/games/" .. tostring(game.PlaceId) .. "/servers/Public?sortOrder=Asc&limit=100")
            end);
            local d5e7d7b0 = {};
            if f43002 and type(e884b52fa6) == "string" then
                local cbad8b, c646dd = pcall(function()
                    return game:GetService("HttpService"):JSONDecode(e884b52fa6)
                end);
                if cbad8b and type(c646dd) == "table" and type(c646dd.data) == "table" then
                    for b2d04bccd8, eadbc7b9a in ipairs(c646dd.data) do
                        if type(eadbc7b9a) == "table" and eadbc7b9a.id and eadbc7b9a.playing and eadbc7b9a.maxPlayers and eadbc7b9a.playing < eadbc7b9a.maxPlayers - 2 then
                            table.insert(d5e7d7b0, eadbc7b9a)
                        end
                    end
                end
            end;
            if # d5e7d7b0 > 0 then
                table.sort(d5e7d7b0, function(abadd3, e957277)
                    return(abadd3.playing or 0) <(e957277.playing or 0)
                end);
                pcall(function() game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, d5e7d7b0[1].id, af5c1a1)
                end);
                return
            end;
            pcall(function() game:GetService("TeleportService"):Teleport(game.PlaceId, af5c1a1)
            end)
        end;
        local function f1a4b(f8e6d)
            local a8f3b = game:GetService("ReplicatedStorage");
            local a7fc31c6f = string.split(tostring(f8e6d), ".");
            for a0d5513, f77e341 in ipairs(a7fc31c6f) do
                if not a8f3b then
                    return nil
                end;
                a8f3b = a8f3b:FindFirstChild(f77e341)
            end;
            return a8f3b
        end;
        local function c7588()
            local adfd2e35, d1e876c68 = c492a18536();
            if not d1e876c68 then
                return
            end;
            local ab76dd07e, fcc8df6c6 = nil, 400;
            local ae85446d = 0;
            for b78a1, eb46bb2ed4 in ipairs(workspace:GetDescendants()) do
                ae85446d = ae85446d + 1;
                if ae85446d > 2600 then
                    break
                end;
                if eb46bb2ed4:IsA("Model") and(eb46bb2ed4:FindFirstChildOfClass("VehicleSeat") or c3681a(eb46bb2ed4.Name, {"car", "vehicle", "truck", "bike",
                    "boat"})) then
                    local f594a = eb46bb2ed4.PrimaryPart or eb46bb2ed4:FindFirstChildWhichIsA("BasePart");
                    if f594a then
                        local dcefc2 =(f594a.Position - d1e876c68.Position).Magnitude;
                        if dcefc2 < fcc8df6c6 then
                            ab76dd07e, fcc8df6c6 = eb46bb2ed4, dcefc2
                        end
                    end
                end
            end;
            if ab76dd07e then
                local f5066833 = d1e876c68.CFrame * CFrame.new(0, 1, - 14);
                pcall(function() ab76dd07e:PivotTo(f5066833)
                end)
            end
        end;
        local function f38947(b5b3ab137)
            local d112022d09 = {af5c1a1.Character, af5c1a1:FindFirstChildOfClass("Backpack")};
            for e47ab, f55d1220f9 in ipairs(d112022d09) do
                if f55d1220f9 then
                    for ac6f0, fbb2f573a0 in ipairs(f55d1220f9:GetChildren()) do
                        if fbb2f573a0:IsA("Tool") then
                            for ba79bd0, e849df1 in ipairs(fbb2f573a0:GetDescendants()) do
                                pcall(function()
                                    if e849df1:IsA("NumberValue") then
                                        local d76926b5 = string.lower(e849df1.Name);
                                        if b5b3ab137 == "dmg" then
                                            if string.find(d76926b5, "damage", 1, true) or string.find(d76926b5, "dmg", 1, true) then
                                                e849df1.Value = 9999
                                            end
                                        elseif string.find(d76926b5, "firerate", 1, true) or string.find(d76926b5, "cooldown", 1, true) or string.find(d76926b5,
                                            "rate", 1, true) or string.find(d76926b5, "reload", 1, true) then
                                            e849df1.Value = 0.01
                                        end
                                    end
                                end)
                            end
                        end
                    end
                end
            end
        end;
        local function edfbc75()
            local a43c73d = af5c1a1.Character;
            local d84e532620 = a43c73d and a43c73d:FindFirstChildOfClass("Tool");
            if d84e532620 then
                pcall(function() d84e532620:Activate()
                end)
            end
        end;
        local function ea96e0(e2e983cf0)
            local cd6cf520f, a8432 = c492a18536();
            if not a8432 then
                return nil
            end;
            local b7db861, fc5172355 = nil, e2e983cf0;
            for ec3fd7bb, cabcc14bf in ipairs(a3ac5d63c5:GetPlayers()) do
                if cabcc14bf ~= af5c1a1 then
                    local c5be9058 = cabcc14bf.Character;
                    local d626761 = c5be9058 and c5be9058:FindFirstChildOfClass("Humanoid");
                    local a4a261 = c5be9058 and c5be9058:FindFirstChild("HumanoidRootPart");
                    if d626761 and a4a261 and d626761.Health > 0 then
                        local a735ea9 =(a4a261.Position - a8432.Position).Magnitude;
                        if a735ea9 < fc5172355 then
                            b7db861, fc5172355 = a4a261, a735ea9
                        end
                    end
                end
            end;
            return b7db861
        end;
        local function ee4ff9e23()
            local c38e454b58, a97ff = c492a18536();
            if not a97ff then
                return
            end;
            local aa349 = ea96e0(32);
            if not aa349 then
                return
            end;
            pcall(function() a97ff.CFrame = CFrame.new(a97ff.Position, Vector3.new(aa349.Position.X, a97ff.Position.Y, aa349.Position.Z))
            end);
            pcall(edfbc75);
            if e01b1 then
                pcall(function() e01b1:SendMouseButtonEvent(0, 0, 0, true, game, 1);
                    e01b1:SendMouseButtonEvent(0, 0, 0, false, game, 1)
                end)
            end
        end;
        local function cef55c()
            local f73153768, b2bc7f7d4 = c492a18536();
            if not b2bc7f7d4 then
                return
            end;
            local b6eb0df0 = ea96e0(26);
            if not b6eb0df0 then
                return
            end;
            pcall(function()
                if a9d5ce then
                    b2bc7f7d4.CFrame = a9d5ce
                else
                    b2bc7f7d4.CFrame = b2bc7f7d4.CFrame + Vector3.new(math.random(- 80, 80), 6, math.random(- 80, 80))
                end;
                b2bc7f7d4.AssemblyLinearVelocity = Vector3.zero
            end)
        end;
        local function c20b85() pcall(function()
                local e3d49ee2 = af5c1a1:FindFirstChildOfClass("PlayerGui");
                if not e3d49ee2 then
                    return
                end;
                if os.clock() - cd6d2c90.t > 1.2 or # cd6d2c90.list == 0 then
                    cd6d2c90.t = os.clock();
                    local b490c0d3 = {};
                    local dfd87260 = 0;
                    for aebfea01d, b2559c4a43 in ipairs(e3d49ee2:GetDescendants()) do
                        dfd87260 = dfd87260 + 1;
                        if dfd87260 > 1600 then
                            break
                        end;
                        b490c0d3[# b490c0d3 + 1] = b2559c4a43
                    end;
                    cd6d2c90.list = b490c0d3
                end;
                for bbe208e, b87e8 in ipairs(cd6d2c90.list) do
                    if(b87e8:IsA("TextLabel") or b87e8:IsA("TextButton")) and a1823f(b87e8) then
                        local db2b2, c8b2b86d = pcall(function()
                            return b87e8.Text
                        end);
                        if db2b2 and type(c8b2b86d) == "string" and string.find(c8b2b86d, "+20", 1, true) then
                            ef1f942(b87e8);
                            return
                        end
                    end
                end
            end)
        end;
        local function d82320191d() pcall(function()
                local aed64c5f98 = af5c1a1:FindFirstChildOfClass("Backpack");
                local fdd588d265, ad1ca396 = nil, - 1;
                if aed64c5f98 then
                    for da9aeb972, f14958 in ipairs(aed64c5f98:GetChildren()) do
                        if f14958:IsA("Tool") then
                            local e9cfb95780 = tonumber(string.match(f14958.Name, "%d+")) or 0;
                            if e9cfb95780 > ad1ca396 then
                                fdd588d265, ad1ca396 = f14958, e9cfb95780
                            end
                        end
                    end
                end;
                local fc27ed4 = c492a18536();
                if fdd588d265 and fc27ed4 then
                    fc27ed4:EquipTool(fdd588d265)
                end
            end)
        end;
        local function ee12a5dd5()
            if not b0b6fed1e() then
                return
            end;
            pcall(function()
                local eae135ea, b7a8b6019d = c492a18536();
                if not b7a8b6019d then
                    return
                end;
                local c8dc659, f0c5f2 = nil, 90;
                local f705d54 = 0;
                for ca85902b3, b7b238 in ipairs(workspace:GetDescendants()) do
                    f705d54 = f705d54 + 1;
                    if f705d54 > 2600 then
                        break
                    end;
                    if b7b238:IsA("Model") and c3681a(b7b238.Name, {"animal", "pet"}) then
                        local bc9d17bd4 = b7b238.PrimaryPart or b7b238:FindFirstChildWhichIsA("BasePart");
                        if bc9d17bd4 then
                            local e184fce5 =(bc9d17bd4.Position - b7a8b6019d.Position).Magnitude;
                            if e184fce5 < f0c5f2 then
                                c8dc659, f0c5f2 = bc9d17bd4, e184fce5
                            end
                        end
                    end
                end;
                if c8dc659 then
                    b7a8b6019d.CFrame = CFrame.new(c8dc659.Position + Vector3.new(0, 3, 5))
                end
            end);
            pcall(edfbc75)
        end;
        local function f6c882b1f3()
            if not b0b6fed1e() then
                return
            end;
            pcall(function()
                local d36b8 = {"rainbow", "ruby", "emerald", "diamond", "gold"};
                local b76fda, b7b252a9a = c492a18536();
                if not b7b252a9a then
                    return
                end;
                local b801bfab, fc5e2 = nil, 99;
                local f1cf97e6aa = 0;
                for ce85faf1, ae519 in ipairs(workspace:GetDescendants()) do
                    f1cf97e6aa = f1cf97e6aa + 1;
                    if f1cf97e6aa > 2600 then
                        break
                    end;
                    if ae519:IsA("Model") then
                        local d814b6945 = string.lower(ae519.Name);
                        for f5f5f, ed35d in ipairs(d36b8) do
                            if string.find(d814b6945, ed35d, 1, true) then
                                local a0825005 = ae519.PrimaryPart or ae519:FindFirstChildWhichIsA("BasePart");
                                if a0825005 and f5f5f < fc5e2 then
                                    b801bfab, fc5e2 = a0825005, f5f5f
                                end;
                                break
                            end
                        end
                    end
                end;
                if b801bfab then
                    da5e7e03e(b801bfab.Position);
                    b7b252a9a.CFrame = CFrame.new(b801bfab.Position + Vector3.new(0, 3, 3))
                end
            end)
        end;
        local function b8cd473b53() pcall(function()
                local b659e1f3e5 = {"rainbow", "ruby", "emerald", "diamond", "gold"};
                local ff2d0d, bb6741 = c492a18536();
                if not bb6741 then
                    return
                end;
                local dd6b359 = {};
                local e34e7e71 = 0;
                for bc5df, ea33a3 in ipairs(workspace:GetDescendants()) do
                    e34e7e71 = e34e7e71 + 1;
                    if e34e7e71 > 2600 then
                        break
                    end;
                    if ea33a3:IsA("Model") then
                        local bf2e9 = string.lower(ea33a3.Name);
                        for dd93a066e, a0803a71 in ipairs(b659e1f3e5) do
                            if string.find(bf2e9, a0803a71, 1, true) then
                                local e7b70b3523 = ea33a3.PrimaryPart or ea33a3:FindFirstChildWhichIsA("BasePart");
                                if e7b70b3523 then
                                    local ff63ebc2b =(e7b70b3523.Position - bb6741.Position).Magnitude;
                                    table.insert(dd6b359, string.format("%s %dm", string.sub(ea33a3.Name, 1, 14), math.floor(ff63ebc2b)))
                                end;
                                break
                            end
                        end
                    end
                end;
                if # dd6b359 == 0 then
                    ddfb66d0("附近没扫到稀有动物", 4)
                else
                    ddfb66d0(table.concat(dd6b359, " | ", 1, math.min(# dd6b359, 4)), 6)
                end
            end)
        end;
        local function cb875() pcall(function()
                local a4b41ea = 0;
                local ee0e8c4 = 0;
                for f41d20, dcf31d96b8 in ipairs(workspace:GetDescendants()) do
                    ee0e8c4 = ee0e8c4 + 1;
                    if ee0e8c4 > 2600 then
                        break
                    end;
                    if dcf31d96b8:IsA("Model") and c3681a(dcf31d96b8.Name, {"animal", "pet"}) then
                        a4b41ea = a4b41ea + 1
                    end
                end;
                ddfb66d0("当前地图动物模型：" .. a4b41ea .. " 个", 4)
            end)
        end;
        local function afd1d() pcall(function()
                local ebb361d36 = {};
                local d1b591 = af5c1a1:FindFirstChild("leaderstats");
                if d1b591 then
                    for d9b45f0, c71d1a in ipairs(d1b591:GetChildren()) do
                        if c71d1a:IsA("ValueBase") then
                            table.insert(ebb361d36, c71d1a.Name .. "=" .. tostring(c71d1a.Value))
                        end
                    end
                end;
                for c49b8, fb23197370 in ipairs(af5c1a1:GetChildren()) do
                    if fb23197370:IsA("ValueBase") and # ebb361d36 < 8 then
                        table.insert(ebb361d36, fb23197370.Name .. "=" .. tostring(fb23197370.Value))
                    end
                end;
                ddfb66d0(# ebb361d36 > 0 and table.concat(ebb361d36, "  ") or "没读到数据（这游戏可能没有 leaderstats）", 6)
            end)
        end;
        local function a5b5320e1() pcall(function()
                local e8ac17, d300ad = 0, 0;
                local dea94be = 0;
                for fa4e4911b, c890f9ae in ipairs(workspace:GetDescendants()) do
                    dea94be = dea94be + 1;
                    if dea94be > 2600 then
                        break
                    end;
                    if c890f9ae:IsA("Model") and c3681a(c890f9ae.Name, {"zone", "area", "portal", "gate"}) then
                        e8ac17 = e8ac17 + 1;
                        local b1f73 = c890f9ae.PrimaryPart or c890f9ae:FindFirstChildWhichIsA("BasePart");
                        if b1f73 then
                            d300ad = math.max(d300ad, math.floor(b1f73.Position.Z))
                        end
                    end
                end;
                ddfb66d0("区域物件 " .. e8ac17 .. " 个，最远 Z=" .. d300ad, 5)
            end)
        end;
        local function f4f64(e827c3) pcall(function()
                for b6238, ba42ff7a94 in ipairs(workspace:GetDescendants()) do
                    if ba42ff7a94:IsA("Model") and c3681a(ba42ff7a94.Name, {"animal", "pet"}) then
                        local d8c1e054 = ba42ff7a94:FindFirstChild("NFKA");
                        if e827c3 and not d8c1e054 then
                            local d4a592 = Instance.new("BillboardGui");
                            d4a592.Name = "NFKA";
                            d4a592.Size = UDim2.new(0, 130, 0, 26);
                            d4a592.StudsOffset = Vector3.new(0, 4, 0);
                            d4a592.AlwaysOnTop = true;
                            d4a592.Parent = ba42ff7a94;
                            local c3c3f = Instance.new("TextLabel");
                            c3c3f.Size = UDim2.new(1, 0, 1, 0);
                            c3c3f.BackgroundTransparency = 1;
                            c3c3f.Text = ba42ff7a94.Name;
                            c3c3f.TextColor3 = Color3.fromRGB(255, 215, 90);
                            c3c3f.TextStrokeTransparency = 0.6;
                            c3c3f.TextScaled = true;
                            c3c3f.Font = Enum.Font.GothamBold;
                            c3c3f.Parent = d4a592
                        elseif not e827c3 and d8c1e054 then
                            d8c1e054:Destroy()
                        end
                    end
                end
            end)
        end;
        local ccbe4263c6 = "NF/cfg_" .. deb09bc9f .. ".txt";
        local function b658be() pcall(function()
                if type(writefile) ~= "function" then
                    return
                end;
                local cb8bac3f56 = {};
                for b3af2 = 1, # d49198 do
                    if eea4b5[b3af2] then
                        cb8bac3f56[# cb8bac3f56 + 1] = tostring(b3af2)
                    end
                end;
                writefile(ccbe4263c6, table.concat(cb8bac3f56, ","));
                ddfb66d0("已保存 " .. # cb8bac3f56 .. " 个已开启的功能", 4)
            end)
        end;
        local function ff3b4c() pcall(function()
                if type(isfile) ~= "function" or type(readfile) ~= "function" then
                    return
                end;
                if not isfile(ccbe4263c6) then
                    ddfb66d0("还没保存过配置", 4);
                    return
                end;
                local cc1bf9 = tostring(readfile(ccbe4263c6));
                local c791eea = 0;
                for a8e51 in string.gmatch(cc1bf9, "%d+") do
                    local d74ec = tonumber(a8e51);
                    if d74ec and d49198[d74ec] then
                        eea4b5[d74ec] = true;
                        c791eea = c791eea + 1
                    end
                end;
                ddfb66d0("已载入 " .. c791eea .. " 项（功能已生效，界面勾选可能不同步）", 5)
            end)
        end;
        local function a8d1d2() pcall(function()
                if type(isfile) ~= "function" then
                    return
                end;
                local dc04b3 = "NF/dex_" .. deb09bc9f .. ".txt";
                local c4229f900, ac1b28d1b3 = {}, {};
                if isfile(dc04b3) then
                    for f9d7136331 in string.gmatch(tostring(readfile(dc04b3)), "[^\r\n]+") do
                        if f9d7136331 ~= "" and not ac1b28d1b3[f9d7136331] then
                            ac1b28d1b3[f9d7136331] = true;
                            c4229f900[# c4229f900 + 1] = f9d7136331
                        end
                    end
                end;
                local b8c15ad, ddc833149 = 0, 0;
                for b28415, f0de8941 in ipairs(workspace:GetDescendants()) do
                    ddc833149 = ddc833149 + 1;
                    if ddc833149 > 2600 then
                        break
                    end;
                    if f0de8941:IsA("Model") and c3681a(f0de8941.Name, {"animal", "pet", "egg"}) and not ac1b28d1b3[f0de8941.Name] then
                        ac1b28d1b3[f0de8941.Name] = true;
                        c4229f900[# c4229f900 + 1] = f0de8941.Name;
                        b8c15ad = b8c15ad + 1
                    end
                end;
                if b8c15ad > 0 and type(writefile) == "function" then
                    pcall(function() writefile(dc04b3, table.concat(c4229f900, string.char(10)))
                    end)
                end;
                ddfb66d0("图鉴已记录 " .. # c4229f900 .. " 种（本次新增 " .. b8c15ad .. "）", 5)
            end)
        end;
        local function cce9a() pcall(function()
                local d2037 = nfnGet("https://xiaodaili.top/nfapi/api/v1/update");
                local d108cf56e4 = game:GetService("HttpService"):JSONDecode(d2037);
                if not(d108cf56e4 and d108cf56e4.items) then
                    return
                end;
                local df1e3f = {};
                for a2379ab04 = 1, math.min(# d108cf56e4.items, 10) do
                    df1e3f[a2379ab04] = a2379ab04 .. ". " .. tostring(d108cf56e4.items[a2379ab04])
                end;
                ddfb66d0("更新内容（" .. tostring(d108cf56e4.ver) .. "）：" .. table.concat(df1e3f, "   "), 14)
            end)
        end;
        local function b0811d8f4() pcall(function()
                local f1a76d53, c4174cc5 = c492a18536();
                if not c4174cc5 then
                    return
                end;
                for e85b475, b847f47 in ipairs(a3ac5d63c5:GetPlayers()) do
                    if b847f47 ~= af5c1a1 then
                        local a146ae7d8d = b847f47.Character and b847f47.Character:FindFirstChild("HumanoidRootPart");
                        if a146ae7d8d and(a146ae7d8d.Position - c4174cc5.Position).Magnitude < 22 then
                            ddfb66d0("有人靠近：" .. tostring(b847f47.Name), 3);
                            return
                        end
                    end
                end
            end)
        end;
        local function f9b0aa62() pcall(function()
                local a390624ac = game:GetService("TextChatService");
                local dadd02aac5 = a390624ac:FindFirstChild("TextChannels");
                local a8ad88 = dadd02aac5 and dadd02aac5:FindFirstChild("RBXGeneral");
                if a8ad88 then
                    a8ad88:SendAsync("Selling rare pets, dm me")
                end
            end)
        end;
        local function f1d83e0e8(a3eac3d77)
            if a3eac3d77 and not e61025a8d then
                pcall(function() e61025a8d = Instance.new("ScreenGui");
                    e61025a8d.Name = "NFKitFps";
                    e61025a8d.ResetOnSpawn = false;
                    e61025a8d.Parent =(type(gethui) == "function" and gethui()) or game:GetService("CoreGui");
                    ea2b4c7ca = Instance.new("TextLabel");
                    ea2b4c7ca.Size = UDim2.new(0, 150, 0, 24);
                    ea2b4c7ca.Position = UDim2.new(0, 8, 0, 8);
                    ea2b4c7ca.BackgroundColor3 = Color3.fromRGB(11, 20, 33);
                    ea2b4c7ca.BackgroundTransparency = 0.3;
                    ea2b4c7ca.TextColor3 = Color3.fromRGB(140, 230, 255);
                    ea2b4c7ca.TextSize = 12;
                    ea2b4c7ca.Font = Enum.Font.Code;
                    ea2b4c7ca.Text = "FPS --";
                    ea2b4c7ca.Parent = e61025a8d;
                    local a9c1bc28 = Instance.new("UICorner");
                    a9c1bc28.CornerRadius = UDim.new(0, 6);
                    a9c1bc28.Parent = ea2b4c7ca;
                    aa2892d = game:GetService("RunService").Heartbeat:Connect(function(beed92e8b0) b27907 = b27907 + 1;
                        b363504 = b363504 + beed92e8b0;
                        if b363504 >= 0.5 then
                            aa880a2e = math.floor(b27907 / b363504);
                            b27907, b363504 = 0, 0
                        end
                    end)
                end);
                task.spawn(function()
                    while e61025a8d and ea2b4c7ca do
                        task.wait(0.5);
                        pcall(function()
                            local d50bbd854 = game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValueString();
                            ea2b4c7ca.Text = string.format("FPS %d   %s", aa880a2e, tostring(d50bbd854))
                        end)
                    end
                end)
            elseif not a3eac3d77 and e61025a8d then
                pcall(function()
                    if aa2892d then
                        aa2892d:Disconnect();
                        aa2892d = nil
                    end
                end);
                e61025a8d:Destroy();
                e61025a8d = nil;
                ea2b4c7ca = nil
            end
        end;
        local function f2e868() pcall(function()
                if f0183afea then
                    return
                end;
                f0183afea = Instance.new("ScreenGui");
                f0183afea.Name = "NFKitBall";
                f0183afea.ResetOnSpawn = false;
                f0183afea.Parent =(type(gethui) == "function" and gethui()) or game:GetService("CoreGui");
                local a674e0ddd = Instance.new("TextButton");
                a674e0ddd.Size = UDim2.new(0, 44, 0, 44);
                a674e0ddd.Position = UDim2.new(1, - 56, 0.5, 0);
                a674e0ddd.BackgroundColor3 = Color3.fromRGB(25, 60, 95);
                a674e0ddd.Text = "NF";
                a674e0ddd.TextColor3 = Color3.fromRGB(150, 230, 255);
                a674e0ddd.TextSize = 14;
                a674e0ddd.Font = Enum.Font.GothamBold;
                a674e0ddd.Parent = f0183afea;
                local fad90a = Instance.new("UICorner");
                fad90a.CornerRadius = UDim.new(1, 0);
                fad90a.Parent = a674e0ddd;
                local f49ca4 = Instance.new("Frame");
                f49ca4.Size = UDim2.new(0, 112, 0, 164);
                f49ca4.Position = UDim2.new(1, - 124, 0.5, - 82);
                f49ca4.BackgroundColor3 = Color3.fromRGB(11, 20, 33);
                f49ca4.BackgroundTransparency = 0.2;
                f49ca4.Visible = false;
                f49ca4.Parent = f0183afea;
                local dd7b0 = Instance.new("UICorner");
                dd7b0.CornerRadius = UDim.new(0, 10);
                dd7b0.Parent = f49ca4;
                local eb93178 = Instance.new("UIListLayout");
                eb93178.Padding = UDim.new(0, 4);
                eb93178.Parent = f49ca4;
                local b52af66c68 = {{"加速", function()
                    local f06f4623f = c492a18536();
                    if f06f4623f then
                        f06f4623f.WalkSpeed = 60
                    end
                end}, {"跳高", function()
                    local f481deb0d4 = c492a18536();
                    if f481deb0d4 then
                        f481deb0d4.UseJumpPower = true;
                        f481deb0d4.JumpPower = 120
                    end
                end}, {"回满", function()
                    local db57c6a = c492a18536();
                    if db57c6a then
                        db57c6a.Health = db57c6a.MaxHealth
                    end
                end}, {"还原", function()
                    local a1b3185 = c492a18536();
                    if a1b3185 then
                        a1b3185.WalkSpeed = 16;
                        a1b3185.JumpPower = 50
                    end
                end}};
                for f19459d, cf93bd in ipairs(b52af66c68) do
                    local e6a1ad9368 = Instance.new("TextButton");
                    e6a1ad9368.Size = UDim2.new(1, 0, 0, 30);
                    e6a1ad9368.BackgroundColor3 = Color3.fromRGB(22, 40, 62);
                    e6a1ad9368.Text = cf93bd[1];
                    e6a1ad9368.TextColor3 = Color3.fromRGB(180, 225, 250);
                    e6a1ad9368.TextSize = 12;
                    e6a1ad9368.Font = Enum.Font.Gotham;
                    e6a1ad9368.Parent = f49ca4;
                    local d45f925 = Instance.new("UICorner");
                    d45f925.CornerRadius = UDim.new(0, 6);
                    d45f925.Parent = e6a1ad9368;
                    e6a1ad9368.MouseButton1Click:Connect(function() pcall(cf93bd[2])
                    end)
                end;
                a674e0ddd.MouseButton1Click:Connect(function() f49ca4.Visible = not f49ca4.Visible
                end)
            end)
        end;
        local function d8e29() pcall(function()
                if os.time() - c461bea326 < 60 then
                    return
                end;
                c461bea326 = os.time();
                local c91e910 = game:GetService("Lighting");
                local c7679 = tonumber(c91e910.ClockTime) or 12;
                if c7679 >= 18 or c7679 < 6 then
                    ddfb66d0("现在是游戏内夜晚，稀有蛋容易在这个时段刷", 5)
                end
            end)
        end;
        local function a71b431()
            if not c8ad4b1 or not f55e0e1a9 then
                return
            end;
            pcall(function()
                local e8ad8780fc, cc1f827f9b = c492a18536();
                if not cc1f827f9b then
                    return
                end;
                local d7256257 = {};
                for e6579b2, c4510d in ipairs(a3ac5d63c5:GetPlayers()) do
                    if c4510d ~= af5c1a1 then
                        local a3c91e = c4510d.Character and c4510d.Character:FindFirstChild("HumanoidRootPart");
                        if a3c91e then
                            local b0aab7fdd9 = a3c91e.Position - cc1f827f9b.Position;
                            table.insert(d7256257, {name = c4510d.Name, d = b0aab7fdd9.Magnitude, v = b0aab7fdd9})
                        end
                    end
                end;
                table.sort(d7256257, function(b07b6, ba43bb23)
                    return b07b6.d < ba43bb23.d
                end);
                local dff9d0a36 = {};
                for a131684a0 = 1, math.min(6, # d7256257) do
                    local ba3e57234 = d7256257[a131684a0];
                    local eb176ecc7c = 0;
                    pcall(function() eb176ecc7c = math.deg(math.atan2(ba3e57234.v.X, ba3e57234.v.Z))
                    end);
                    table.insert(dff9d0a36, string.format("%s  %dm  %d°", string.sub(ba3e57234.name, 1, 9), math.floor(ba3e57234.d), math.floor(eb176ecc7c)))
                end;
                f55e0e1a9.Text = "附近玩家\n" ..(# dff9d0a36 > 0 and table.concat(dff9d0a36, "\n") or "没人")
            end)
        end;
        local function bdade5517()
            if not b53658645 then
                return
            end;
            pcall(function()
                local f87d3da5, d2023 = nil, 9999;
                for cf92aa342e, ef32fb0d in ipairs(a3ac5d63c5:GetPlayers()) do
                    if ef32fb0d ~= af5c1a1 then
                        local bd521fb0 = ef32fb0d.Character;
                        local abf515 = bd521fb0 and(bd521fb0:FindFirstChild("Head") or bd521fb0:FindFirstChild("HumanoidRootPart"));
                        if abf515 then
                            local c5792 =(abf515.Position - c444212.CFrame.Position).Magnitude;
                            if c5792 < d2023 then
                                f87d3da5, d2023 = abf515, c5792
                            end
                        end
                    end
                end;
                if f87d3da5 then
                    c444212.CFrame = CFrame.new(c444212.CFrame.Position, f87d3da5.Position)
                end
            end)
        end;
        task.spawn(function()
            while true do
                b7ad8da877(eea4b5.padapt and 0.05 or 0.22);
                if eea4b5.power then
                    pcall(c20b85)
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(0.1);
                if eea4b5.scan then
                    pcall(function() c444212.CFrame = c444212.CFrame * CFrame.Angles(0, math.rad(5), 0)
                    end)
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(0.5);
                if eea4b5.invis then
                    pcall(function()
                        local a80803a28f = af5c1a1.Character;
                        if a80803a28f then
                            for a9a99, a4bd11 in ipairs(a80803a28f:GetDescendants()) do
                                if a4bd11:IsA("BasePart") and a4bd11.Name ~= "HumanoidRootPart" then
                                    a4bd11.Transparency = 1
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
                if eea4b5.afk then
                    pcall(function()
                        local d20e27 = c492a18536();
                        if d20e27 then
                            d20e27:ChangeState(Enum.HumanoidStateType.Jumping)
                        end
                    end)
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(2.5);
                if eea4b5.anm then
                    pcall(f4f64, true)
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(1.2);
                if eea4b5.alert then
                    pcall(b0811d8f4)
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(25);
                if eea4b5.chat then
                    pcall(f9b0aa62)
                end;
                if eea4b5.shout and not eea4b5.chat then
                    pcall(f9b0aa62)
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(30);
                if eea4b5.nomad then
                    pcall(d8e29)
                end
            end
        end);
        local d24a62c5d = - 1;
        task.spawn(function()
            while true do
                task.wait(30);
                if eea4b5.follow and eea4b5.followKws then
                    pcall(function()
                        local e035524ae8, f2fcabd = c492a18536();
                        if e035524ae8 and f2fcabd then
                            local d8bdb3e = d2ecd3aa2(eea4b5.followKws);
                            if d8bdb3e then
                                e035524ae8:MoveTo(d8bdb3e.Position)
                            end
                        end
                    end)
                end;
                if eea4b5.luck then
                    local aba399ab9d = math.floor(os.time() / 900);
                    if aba399ab9d ~= d24a62c5d then
                        d24a62c5d = aba399ab9d;
                        pcall(function() ddfb66d0("幸运小时窗口：接下来约 3 分钟双倍运气", 5)
                        end)
                    end
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(0.08);
                if eea4b5.atk then
                    pcall(edfbc75)
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(0.6);
                if eea4b5.dmg then
                    pcall(f38947, "dmg")
                end;
                if eea4b5.rate then
                    pcall(f38947, "rate")
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(0.25);
                local f5c31ce7, aeb0b4a = c492a18536();
                if eea4b5.noc and f5c31ce7 and aeb0b4a then
                    pcall(function()
                        for d5c61, f1f57e in ipairs(af5c1a1.Character:GetDescendants()) do
                            if f1f57e:IsA("BasePart") then
                                f1f57e.CanCollide = false
                            end
                        end
                    end)
                end;
                if eea4b5.god and f5c31ce7 then
                    pcall(function() f5c31ce7.Health = f5c31ce7.MaxHealth
                    end)
                end;
                if d2c59f8bc3 and os.clock() - fa5179f03 > 20 then
                    fa5179f03 = os.clock();
                    f74c69()
                end;
                if d2ac7cdf1 and os.clock() >= b1967 then
                    b1967 = os.clock() + math.random(180, 360);
                    task.spawn(a3ba0b)
                end;
                if eea4b5.slow and f5c31ce7 then
                    pcall(function() f5c31ce7.WalkSpeed = eea4b5.spdVal or 16
                    end)
                end;
                if eea4b5.anti and aeb0b4a then
                    if a4e09a788e == nil then
                        a4e09a788e = aeb0b4a.Position.Y;
                        adea10 = aeb0b4a.CFrame
                    elseif aeb0b4a.Position.Y < a4e09a788e - 30 then
                        pcall(function() aeb0b4a.CFrame = adea10;
                            aeb0b4a.AssemblyLinearVelocity = Vector3.zero
                        end)
                    else
                        a4e09a788e = aeb0b4a.Position.Y;
                        adea10 = aeb0b4a.CFrame
                    end
                end;
                if eea4b5.heal and f5c31ce7 and f5c31ce7.Health < f5c31ce7.MaxHealth * 0.6 then
                    pcall(function() f5c31ce7.Health = f5c31ce7.MaxHealth
                    end)
                end;
                if eea4b5.inf and f5c31ce7 then
                    pcall(function() f5c31ce7.UseJumpPower = true;
                        f5c31ce7.JumpPower = 999
                    end)
                end;
                if eea4b5.fly and d995c239 and d995c239.Parent then
                    pcall(function() d995c239.Velocity = c444212.CFrame.LookVector * 25
                    end)
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(d4ed80db4a and 0.2 or 0.12);
                pcall(bdade5517)
            end
        end);
        task.spawn(function()
            while true do
                task.wait(d4ed80db4a and 0.2 or 0.1);
                if eea4b5.aura then
                    pcall(ee4ff9e23)
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(1.2);
                if eea4b5.dodge then
                    pcall(cef55c)
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(d4ed80db4a and 0.9 or 0.6);
                pcall(a71b431)
            end
        end);
        task.spawn(function()
            while true do
                task.wait(d4ed80db4a and 1 or 2.2);
                local d9b91da, d672c5 = pcall(ccfde55d);
                if not d9b91da then
                    e51caba = e51caba + 1;
                    f609feaff = os.clock();
                    if e51caba >= 3 and not d4ed80db4a then
                        d4ed80db4a = true;
                        pcall(b77fb285f);
                        pcall(function() ddfb66d0("连续报错，已自动切低配稳住", 4)
                        end)
                    end
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(2.5);
                pcall(b5876)
            end
        end);
        task.spawn(function()
            while true do
                task.wait(0.6);
                if eea4b5.cosHat or eea4b5.cosTrail or eea4b5.cosGlow or eea4b5.cosRing then
                    pcall(d3dd314)
                end
            end
        end);
        task.spawn(function()
            while true do
                b7ad8da877(d4ed80db4a and 2.4 or 1.4);
                pcall(eb66b28c44)
            end
        end);
        task.spawn(function()
            while true do
                b7ad8da877(d4ed80db4a and 2.6 or 1.6);
                pcall(c9b552d)
            end
        end);
        task.spawn(function()
            while true do
                b7ad8da877(d4ed80db4a and 2.8 or 1.8);
                pcall(d5306fd)
            end
        end);
        task.spawn(function()
            while true do
                b7ad8da877(eea4b5.qte and 0.06 or 0.18);
                if eea4b5.qte then
                    ce93fcafe3()
                end
            end
        end);
        local function ec114f4427()
            if not b0b6fed1e() then
                return
            end;
            local c6aa4cb5f, d59ceb = c492a18536();
            if not d59ceb then
                return
            end;
            local d6854ebd = {};
            for b6115b5, bf1e333 in ipairs(a3ac5d63c5:GetPlayers()) do
                if bf1e333 ~= af5c1a1 then
                    local d43030 = bf1e333.Character and bf1e333.Character:FindFirstChild("HumanoidRootPart");
                    if d43030 then
                        table.insert(d6854ebd, d43030)
                    end
                end
            end;
            if # d6854ebd == 0 then
                d59ceb.CFrame = CFrame.new(0, 90, 0);
                return
            end;
            local bd7c5 = d6854ebd[math.random(1, # d6854ebd)];
            da5e7e03e(bd7c5.Position);
            d59ceb.CFrame = bd7c5.CFrame * CFrame.new(0, 3, 5)
        end;
        local function e228a3() pcall(function() game:GetService("TeleportService"):Teleport(game.PlaceId, af5c1a1)
            end)
        end;
        local function dfeee8d(e751fb7c99) c8ad4b1 = e751fb7c99;
            if e751fb7c99 and not df6b5631 then
                df6b5631 = Instance.new("ScreenGui");
                df6b5631.Name = "NFKitRadar";
                df6b5631.ResetOnSpawn = false;
                pcall(function() df6b5631.Parent =(type(gethui) == "function" and gethui()) or game:GetService("CoreGui")
                end);
                f55e0e1a9 = Instance.new("TextLabel");
                f55e0e1a9.Size = UDim2.new(0, 200, 0, 140);
                f55e0e1a9.Position = UDim2.new(1, - 212, 0, 96);
                f55e0e1a9.BackgroundColor3 = Color3.fromRGB(11, 20, 33);
                f55e0e1a9.BackgroundTransparency = 0.22;
                f55e0e1a9.TextColor3 = Color3.fromRGB(140, 230, 255);
                f55e0e1a9.TextSize = 12;
                f55e0e1a9.TextXAlignment = Enum.TextXAlignment.Left;
                f55e0e1a9.TextYAlignment = Enum.TextYAlignment.Top;
                f55e0e1a9.Font = Enum.Font.Code;
                f55e0e1a9.Text = "附近玩家";
                f55e0e1a9.Parent = df6b5631;
                local a983445 = Instance.new("UICorner");
                a983445.CornerRadius = UDim.new(0, 8);
                a983445.Parent = f55e0e1a9
            elseif not e751fb7c99 and df6b5631 then
                df6b5631:Destroy();
                df6b5631 = nil;
                f55e0e1a9 = nil
            end
        end;
        local function ced378(f5d31, aefaa8264, ff29b129f9) eea4b5[aefaa8264] = ff29b129f9;
            eea4b5[f5d31[1]] = ff29b129f9;
            if f5d31[1] == "follow" then
                eea4b5.followKws = f5d31[3]
            end;
            if f5d31[1] == "rad" then
                pcall(dfeee8d, ff29b129f9)
            end;
            if f5d31[1] == "fps" then
                pcall(f1d83e0e8, ff29b129f9)
            end;
            if f5d31[1] == "aim" then
                b53658645 = ff29b129f9
            end;
            if f5d31[1] == "pinfo" then
                pcall(c0704d5, e0c4e(aefaa8264), ff29b129f9)
            end;
            if f5d31[1] == "vis" or f5d31[1] == "nm" or f5d31[1] == "mon" or f5d31[1] == "itm" or f5d31[1] == "itm2" or f5d31[1] == "itm3" or f5d31[1] == "itm4" or f5d31[1] == "itm5" then
                pcall(ccfde55d)
            end;
            if f5d31[1] == "fly" and ff29b129f9 then
                pcall(function()
                    local fe3b4126, b0f858d45f = c492a18536();
                    if b0f858d45f then
                        d995c239 = Instance.new("BodyVelocity");
                        d995c239.MaxForce = Vector3.new(1000000000, 1000000000, 1000000000);
                        d995c239.Velocity = Vector3.zero;
                        d995c239.Parent = b0f858d45f
                    end
                end)
            end
        end;
        local function fc6a4d122d(d5eda13, d930e859)
            local f33ebd =(fbcfa7a6[d5eda13[1]] == true) or(fbcfa7a6["#" .. tostring(d930e859)] == true);
            if d5eda13[1] == "anti" then
                f33ebd = true
            end;
            pcall(function() acdb805d98(d930e859):Toggle({Title = d5eda13[2], Value = f33ebd, Callback = function(a800aab) eea4b5[d930e859] = a800aab;
                    if d5eda13[1] == "dmg" or d5eda13[1] == "rate" or d5eda13[1] == "atk" or d5eda13[1] == "anti" or d5eda13[1] == "slow" or d5eda13[1] == "follow" or d5eda13[1] == "luck" or d5eda13[1] == "power" or d5eda13[1] == "afk" or d5eda13[1] == "scan" or d5eda13[1] == "anm" or d5eda13[1] == "invis" or d5eda13[1] == "infjump" or d5eda13[1] == "alert" or d5eda13[1] == "chat" or d5eda13[1] == "fps" or d5eda13[1] == "nomad" or d5eda13[1] == "aura" or d5eda13[1] == "dodge" or d5eda13[1] == "noc" or d5eda13[1] == "god" or d5eda13[1] == "heal" or d5eda13[1] == "qte" or d5eda13[1] == "fly" then
                        eea4b5[d5eda13[1]] = a800aab
                    end;
                    if d5eda13[1] == "infjump" then
                        eea4b5.inf = a800aab
                    end;
                    if d5eda13[1] == "hitter" or d5eda13[1] == "hitinfo" then
                        eea4b5[d5eda13[1]] = a800aab
                    end;
                    if d5eda13[1] == "follow" then
                        eea4b5.followKws = d5eda13[3]
                    end;
                    if d5eda13[1] == "fps" then
                        pcall(f1d83e0e8, a800aab)
                    end;
                    if d5eda13[1] == "rad" then
                        dfeee8d(a800aab)
                    end;
                    if d5eda13[1] == "aim" then
                        b53658645 = a800aab
                    end;
                    if d5eda13[1] == "noc" and not a800aab then
                        pcall(function()
                            local c9b4c13576 = af5c1a1.Character;
                            if c9b4c13576 then
                                for fdbaeba, cf838acb in ipairs(c9b4c13576:GetDescendants()) do
                                    if cf838acb:IsA("BasePart") then
                                        cf838acb.CanCollide = true
                                    end
                                end
                            end
                        end)
                    end;
                    if d5eda13[1] == "night" then
                        local e70809930e = game:GetService("Lighting");
                        if a800aab then
                            a9b902e = {B = e70809930e.Brightness, C = e70809930e.ClockTime, A = e70809930e.Ambient};
                            e70809930e.Brightness = 3;
                            e70809930e.ClockTime = 14;
                            e70809930e.Ambient = Color3.fromRGB(150, 150, 150)
                        elseif a9b902e then
                            e70809930e.Brightness = a9b902e.B;
                            e70809930e.ClockTime = a9b902e.C;
                            e70809930e.Ambient = a9b902e.A;
                            a9b902e = nil
                        end
                    end;
                    if d5eda13[1] == "fly" then
                        local d0a220001, af3cb7 = c492a18536();
                        if a800aab and af3cb7 then
                            if d995c239 then
                                d995c239:Destroy()
                            end;
                            d995c239 = Instance.new("BodyVelocity");
                            d995c239.MaxForce = Vector3.new(1000000000, 1000000000, 1000000000);
                            d995c239.Velocity = Vector3.zero;
                            d995c239.Parent = af3cb7
                        elseif d995c239 then
                            d995c239:Destroy();
                            d995c239 = nil
                        end
                    end;
                    if d5eda13[1] == "vis" or d5eda13[1] == "nm" or d5eda13[1] == "mon" or d5eda13[1] == "itm" or d5eda13[1] == "itm2" or d5eda13[1] == "itm3" or d5eda13[1] == "itm4" or d5eda13[1] == "itm5" then
                        ccfde55d()
                    end
                end})
            end);
            if f33ebd then
                pcall(ced378, d5eda13, d930e859, true)
            end
        end;
        for c56fcc6, db107 in ipairs(d49198) do
            local e93302247c = db107[1];
            if e93302247c == "spd" then
                pcall(function() acdb805d98(c56fcc6):Slider({Title = db107[2], Value = 16, Min = 16, Max = 160, Callback = function(b0859a) eea4b5.spdVal = b0859a;
                        local c93f006610 = c492a18536();
                        if c93f006610 then
                            c93f006610.WalkSpeed = b0859a
                        end
                    end})
                end)
            elseif e93302247c == "jmp" then
                pcall(function() acdb805d98(c56fcc6):Slider({Title = db107[2], Value = 50, Min = 30, Max = 200, Callback = function(c6999093e)
                        local a610f3 = c492a18536();
                        if a610f3 then
                            a610f3.UseJumpPower = true;
                            a610f3.JumpPower = c6999093e
                        end
                    end})
                end)
            elseif e93302247c == "tpp" then
                pcall(function() acdb805d98(c56fcc6):Button({Title = db107[2], Callback = ec114f4427})
                end)
            elseif e93302247c == "tps" then
                pcall(function() acdb805d98(c56fcc6):Button({Title = db107[2], Callback = function()
                        local d227c84, e947533 = c492a18536();
                        if e947533 then
                            e947533.CFrame = e947533.CFrame + Vector3.new(0, 130, 0)
                        end
                    end})
                end)
            elseif e93302247c == "tpo" or e93302247c == "tpo2" or e93302247c == "tpo3" or e93302247c == "tpo4" or e93302247c == "tpo5" or e93302247c == "tpo6" or e93302247c == "tpo7" then
                pcall(function() acdb805d98(c56fcc6):Button({Title = db107[2], Callback = function()
                        if not b0b6fed1e() then
                            return
                        end;
                        local f1ff95cfc = d2ecd3aa2(db107[3]);
                        local b9577, f18d35 = c492a18536();
                        if f1ff95cfc and f18d35 then
                            da5e7e03e(f1ff95cfc.Position);
                            f18d35.CFrame = CFrame.new(f1ff95cfc.Position + Vector3.new(0, 4, 0))
                        end
                    end})
                end)
            elseif e93302247c == "save" then
                pcall(function() acdb805d98(c56fcc6):Button({Title = "记住当前位置", Callback = function()
                        local d9124041, d01c97d52 = c492a18536();
                        if d01c97d52 then
                            a9d5ce = d01c97d52.CFrame
                        end
                    end});
                    acdb805d98(c56fcc6):Button({Title = "回到记住的点", Callback = function()
                        local f767a4b54, ecc744a = c492a18536();
                        if ecc744a and a9d5ce then
                            ecc744a.CFrame = a9d5ce
                        end
                    end})
                end)
            elseif e93302247c == "stand" then
                pcall(function() acdb805d98(c56fcc6):Button({Title = db107[2], Callback = function()
                        local e38e7e216e = af5c1a1.Character;
                        local b55de = e38e7e216e and e38e7e216e:FindFirstChildOfClass("Humanoid");
                        if not b55de then
                            ddfb66d0("没找到角色", 3);
                            return
                        end;
                        b55de.PlatformStand = false;
                        pcall(function() b55de:ChangeState(Enum.HumanoidStateType.GettingUp)
                        end);
                        pcall(function() b55de:SetStateEnabled(Enum.HumanoidStateType.Freefall, true);
                            b55de:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false);
                            b55de:SetStateEnabled(Enum.HumanoidStateType.Jumping, true);
                            b55de:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false);
                            b55de:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
                        end);
                        local aabcf017b5 = e38e7e216e:FindFirstChild("HumanoidRootPart");
                        if aabcf017b5 then
                            for f33201d, a23a69 in ipairs(aabcf017b5:GetChildren()) do
                                if a23a69:IsA("BallSocketConstraint") or string.find(a23a69.Name, "CacheAttachment") then
                                    pcall(function() a23a69:Destroy()
                                    end)
                                end
                            end
                        end;
                        for aca2b, f8f07d in ipairs({"Ragdoll", "Stun", "RotateDisabled", "RagdollWakeupImmunity", "Injured", "Crawling"}) do
                            local fa5dc5 = e38e7e216e:FindFirstChild(f8f07d);
                            if fa5dc5 then
                                pcall(function() fa5dc5:Destroy()
                                end)
                            end
                        end;
                        pcall(function()
                            if e38e7e216e:GetAttribute("Injured") then
                                e38e7e216e:SetAttribute("Injured", false)
                            end
                        end);
                        ddfb66d0("已经站起来了", 3)
                    end})
                end)
            elseif e93302247c == "nocrawl" then
                pcall(function()
                    local c252849c = false;
                    acdb805d98(c56fcc6):Toggle({Title = db107[2], Value = false, Callback = function(ad9c9c481f) c252849c = ad9c9c481f;
                        if not ad9c9c481f then
                            return
                        end;
                        task.spawn(function()
                            while c252849c do
                                pcall(function()
                                    local ad345 = af5c1a1.Character;
                                    local d356a3 = ad345 and ad345:FindFirstChild("Crawling");
                                    if d356a3 then
                                        d356a3:Destroy()
                                    end
                                end);
                                task.wait(0.4)
                            end
                        end)
                    end})
                end)
            elseif e93302247c == "redstop" then
                pcall(function()
                    local f49259 = false;
                    local ee530 = "rbxassetid://88400194373338";
                    acdb805d98(c56fcc6):Toggle({Title = db107[2], Value = false, Callback = function(e6162bb62e) f49259 = e6162bb62e;
                        if not e6162bb62e then
                            return
                        end;
                        task.spawn(function()
                            local a093ff09 = nil;
                            while f49259 do
                                local c46ee8 = false;
                                pcall(function()
                                    local b4cf7dfb = af5c1a1:FindFirstChild("PlayerGui");
                                    local d10775 = b4cf7dfb and b4cf7dfb:FindFirstChild("ImpactFrames");
                                    local e50c08 = d10775 and d10775:FindFirstChild("TrafficLightEmpty");
                                    c46ee8 = e50c08 ~= nil and string.find(tostring(e50c08.Image), "88400194373338", 1, true) ~= nil
                                end);
                                local d814dac469 = af5c1a1.Character;
                                local e845453e = d814dac469 and d814dac469:FindFirstChildOfClass("Humanoid");
                                local c30fd5025 = d814dac469 and d814dac469:FindFirstChild("HumanoidRootPart");
                                if c46ee8 and e845453e and c30fd5025 then
                                    if not a093ff09 then
                                        a093ff09 = {ws = e845453e.WalkSpeed, jp = e845453e.JumpPower}
                                    end;
                                    e845453e.WalkSpeed = 0;
                                    pcall(function() e845453e.JumpPower = 0
                                    end);
                                    pcall(function() c30fd5025.AssemblyLinearVelocity = Vector3.zero
                                    end);
                                    pcall(function() c30fd5025.Velocity = Vector3.zero
                                    end)
                                elseif a093ff09 and e845453e then
                                    e845453e.WalkSpeed = a093ff09.ws;
                                    pcall(function() e845453e.JumpPower = a093ff09.jp
                                    end);
                                    a093ff09 = nil
                                end;
                                task.wait(0.08)
                            end;
                            if a093ff09 then
                                local cfde7f53a = af5c1a1.Character;
                                local f68357 = cfde7f53a and cfde7f53a:FindFirstChildOfClass("Humanoid");
                                if f68357 then
                                    f68357.WalkSpeed = a093ff09.ws;
                                    pcall(function() f68357.JumpPower = a093ff09.jp
                                    end)
                                end
                            end
                        end)
                    end})
                end)
            elseif e93302247c == "glass" then
                pcall(function()
                    local f87e4c1 = false;
                    local b8b66e = {};
                    acdb805d98(c56fcc6):Toggle({Title = db107[2], Value = false, Callback = function(ca7fa11ab) f87e4c1 = ca7fa11ab;
                        if not ca7fa11ab then
                            for dc1ec0e, ac69f6a0b in pairs(b8b66e) do
                                pcall(function()
                                    if dc1ec0e.Parent then
                                        dc1ec0e.Color = ac69f6a0b
                                    end
                                end)
                            end;
                            b8b66e = {};
                            return
                        end;
                        task.spawn(function()
                            while f87e4c1 do
                                pcall(function()
                                    local c76548 = workspace:FindFirstChild("GlassBridge");
                                    local fc13f1a21 = c76548 and c76548:FindFirstChild("GlassHolder");
                                    if fc13f1a21 then
                                        for ff3bf, e90c07dd in ipairs(fc13f1a21:GetChildren()) do
                                            for d51d4ee9d, c86ee7b41 in ipairs(e90c07dd:GetChildren()) do
                                                if c86ee7b41:IsA("Model") and c86ee7b41.PrimaryPart then
                                                    local fcc6ff = c86ee7b41.PrimaryPart:GetAttribute("exploitingisevil") == true;
                                                    local c32bba = fcc6ff and Color3.fromRGB(255, 60, 60) or Color3.fromRGB(60, 255, 120);
                                                    for e4e26803cf, af23c98b in ipairs(c86ee7b41:GetDescendants()) do
                                                        if af23c98b:IsA("BasePart") then
                                                            if not b8b66e[af23c98b] then
                                                                b8b66e[af23c98b] = af23c98b.Color
                                                            end;
                                                            af23c98b.Color = c32bba;
                                                            af23c98b.Transparency = 0.25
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
            elseif e93302247c == "bank" then
                pcall(function() acdb805d98(c56fcc6):Button({Title = db107[2], Callback = function() task.spawn(function()
                            local a681190673 = workspace:FindFirstChild("Local");
                            a681190673 = a681190673 and a681190673:FindFirstChild("Gizmos");
                            a681190673 = a681190673 and a681190673:FindFirstChild("White");
                            local d9887e62 = a681190673 and a681190673:FindFirstChild("MainBankCash");
                            local f0ed7 = d9887e62 and(d9887e62.PrimaryPart or d9887e62:FindFirstChildWhichIsA("BasePart", true));
                            if not f0ed7 then
                                ddfb66d0("没找到银行钱堆，可能已经被人拿走了", 4);
                                return
                            end;
                            d75dbe(f0ed7.Position);
                            local e98cb2408 = os.clock();
                            while os.clock() - e98cb2408 < 20 do
                                local b3f67734, f69bf9e, e6f5a08 = c492a18536();
                                if not e6f5a08 or not f0ed7.Parent then
                                    break
                                end;
                                if(e6f5a08.Position - f0ed7.Position).Magnitude < 10 and e01b1 then
                                    pcall(function() e01b1:SendKeyEvent(true, Enum.KeyCode.E, false, game);
                                        task.wait(0.06);
                                        e01b1:SendKeyEvent(false, Enum.KeyCode.E, false, game)
                                    end)
                                end;
                                task.wait(0.5)
                            end
                        end)
                    end})
                end)
            elseif e93302247c == "reg" then
                pcall(function() acdb805d98(c56fcc6):Button({Title = db107[2], Callback = function() task.spawn(function()
                            local badff2e44 = workspace:FindFirstChild("Local");
                            badff2e44 = badff2e44 and badff2e44:FindFirstChild("Gizmos");
                            badff2e44 = badff2e44 and badff2e44:FindFirstChild("White");
                            if not badff2e44 then
                                ddfb66d0("没找到收银机目录", 4);
                                return
                            end;
                            local function fdde3634(b66391993)
                                if b66391993:IsA("BasePart") then
                                    return b66391993
                                end;
                                return b66391993:FindFirstChildWhichIsA("BasePart", true)
                            end;
                            for f473886 = 1, 12 do
                                local c232141c, aa056c76c, e07f72760b = c492a18536();
                                if not e07f72760b then
                                    break
                                end;
                                local c0a38e674d, d4d7952 = nil, math.huge;
                                for eef6cac2a3, bb45f4167 in ipairs(badff2e44:GetChildren()) do
                                    if bb45f4167:GetAttribute("gizmoType") == "Register" then
                                        local b486ecf6 = fdde3634(bb45f4167);
                                        if b486ecf6 then
                                            local f7590b =(e07f72760b.Position - b486ecf6.Position).Magnitude;
                                            if f7590b < d4d7952 then
                                                c0a38e674d, d4d7952 = b486ecf6, f7590b
                                            end
                                        end
                                    end
                                end;
                                if not c0a38e674d then
                                    break
                                end;
                                d75dbe(c0a38e674d.Position);
                                local afd79d = os.clock();
                                while os.clock() - afd79d < 6 do
                                    local d66b4a5f0c, a8d8ccb, ff64b = c492a18536();
                                    if not ff64b or not c0a38e674d.Parent then
                                        break
                                    end;
                                    if(ff64b.Position - c0a38e674d.Position).Magnitude < 10 and e01b1 then
                                        pcall(function() e01b1:SendKeyEvent(true, Enum.KeyCode.E, false, game);
                                            task.wait(0.06);
                                            e01b1:SendKeyEvent(false, Enum.KeyCode.E, false, game)
                                        end)
                                    end;
                                    if c0a38e674d:GetAttribute("gizmoType") ~= "Register" then
                                        break
                                    end;
                                    task.wait(0.5)
                                end
                            end
                        end)
                    end})
                end)
            elseif e93302247c == "sit" then
                pcall(function()
                    local a62d8 = db107[3] and db107[3].p;
                    acdb805d98(c56fcc6):Button({Title = db107[2], Callback = function()
                        if not b0b6fed1e() then
                            return
                        end;
                        local bf7b89dd6, e88727dec = c492a18536();
                        if e88727dec and a62d8 then
                            d75dbe(Vector3.new(a62d8[1], a62d8[2], a62d8[3]))
                        end
                    end})
                end)
            elseif e93302247c == "qte" or e93302247c == "hop" then
                pcall(function() acdb805d98(c56fcc6):Toggle({Title = db107[2], Value = false, Callback = function(ee9ad6ff45) eea4b5[c56fcc6] = ee9ad6ff45;
                        if db107[1] == "hop" and ee9ad6ff45 then
                            f2f278e7();
                            eea4b5[c56fcc6] = false
                        end
                    end})
                end)
            elseif e93302247c == "loc" then
                pcall(function()
                    local ded725a = f1a4b("Stuff.Locations");
                    local e89b571d = {};
                    if ded725a then
                        for b97c7b, c2b26a206 in ipairs(ded725a:GetChildren()) do
                            table.insert(e89b571d, c2b26a206.Name)
                        end
                    end;
                    if # e89b571d == 0 then
                        e89b571d = {"没找到地点表"}
                    end;
                    local f3a595 = nil;
                    acdb805d98(c56fcc6):Dropdown({Title = "地点列表", Values = e89b571d, Callback = function(af8bbe9) f3a595 = af8bbe9
                    end});
                    acdb805d98(c56fcc6):Button({Title = db107[2], Callback = function()
                        if not f3a595 then
                            return
                        end;
                        local c6cbe04 = f1a4b("Stuff.Locations");
                        local ff15bc8b = c6cbe04 and c6cbe04:FindFirstChild(f3a595);
                        if not ff15bc8b then
                            return
                        end;
                        local e8725c20 = ff15bc8b:IsA("BasePart") and ff15bc8b or ff15bc8b:FindFirstChild("SpawnLocation", true);
                        if not e8725c20 then
                            return
                        end;
                        local ffba2, c40d4ea55 = c492a18536();
                        if not c40d4ea55 then
                            return
                        end;
                        da5e7e03e(e8725c20.Position);
                        c40d4ea55.CFrame = CFrame.new(e8725c20.Position + Vector3.new(0, 3, 0))
                    end})
                end)
            elseif e93302247c == "equip" then
                pcall(function() acdb805d98(c56fcc6):Button({Title = db107[2], Callback = d82320191d})
                end)
            elseif e93302247c == "feed" then
                pcall(function() acdb805d98(c56fcc6):Button({Title = db107[2], Callback = ee12a5dd5})
                end)
            elseif e93302247c == "rare" then
                pcall(function() acdb805d98(c56fcc6):Button({Title = db107[2], Callback = f6c882b1f3})
                end)
            elseif e93302247c == "rada" then
                pcall(function() acdb805d98(c56fcc6):Button({Title = db107[2], Callback = b8cd473b53})
                end)
            elseif e93302247c == "rfilter" then
                pcall(function() acdb805d98(c56fcc6):Button({Title = db107[2], Callback = function()
                        if not b0b6fed1e() then
                            return
                        end;
                        local f8396a824a = db107[3];
                        if not f8396a824a or # f8396a824a == 0 then
                            f8396a824a = {"mythic", "divine", "eternal", "secret", "legend", "gold", "diamond", "rainbow"}
                        end;
                        fc9aa40a =(fc9aa40a % # f8396a824a) + 1;
                        local f6d2b9 = f8396a824a[fc9aa40a];
                        local d04f21a6, e25ae2924 = c492a18536();
                        if not e25ae2924 then
                            return
                        end;
                        local b30e90e, bbeba2d839 = nil, 9999;
                        for e5238120c, ad5b035 in ipairs(b906ed347()) do
                            if ad5b035:IsA("BasePart") and c3681a(ad5b035.Name, {f6d2b9}) then
                                local eda8e405 =(ad5b035.Position - e25ae2924.Position).Magnitude;
                                if eda8e405 < bbeba2d839 then
                                    b30e90e, bbeba2d839 = ad5b035, eda8e405
                                end
                            end
                        end;
                        if b30e90e then
                            da5e7e03e(b30e90e.Position);
                            e25ae2924.CFrame = CFrame.new(b30e90e.Position + Vector3.new(0, 4, 0));
                            ddfb66d0("筛选：" .. tostring(f6d2b9) .. " 已传送", 4)
                        else
                            ddfb66d0("这轮没找到 " .. tostring(f6d2b9) .. "，再点换下一个", 4)
                        end
                    end})
                end)
            elseif e93302247c == "hoprare" then
                pcall(function() acdb805d98(c56fcc6):Button({Title = db107[2], Callback = function() ddfb66d0("正在找活人少的服，进去再刷稀有", 4);
                        pcall(f2f278e7)
                    end})
                end)
            elseif e93302247c == "shout" then
                pcall(function() acdb805d98(c56fcc6):Toggle({Title = db107[2], Value = false, Callback = function(dbabfed) eea4b5.shout = dbabfed;
                        eea4b5[c56fcc6] = dbabfed
                    end})
                end)
            elseif e93302247c == "padapt" then
                pcall(function() acdb805d98(c56fcc6):Toggle({Title = db107[2], Value = false, Callback = function(ead12a) eea4b5.padapt = ead12a;
                        eea4b5[c56fcc6] = ead12a
                    end})
                end)
            elseif e93302247c == "cosHat" or e93302247c == "cosTrail" or e93302247c == "cosGlow" or e93302247c == "cosRing" then
                pcall(function() acdb805d98(c56fcc6):Toggle({Title = db107[2], Value = false, Callback = function(aca876a) eea4b5[db107[1]] = aca876a;
                        eea4b5[c56fcc6] = aca876a;
                        d3dd314()
                    end})
                end)
            elseif e93302247c == "env" then
                pcall(function() acdb805d98(c56fcc6):Button({Title = db107[2], Callback = function()
                        local be060ae = "未知";
                        pcall(function()
                            if type(identifyexecutor) == "function" then
                                be060ae = tostring(identifyexecutor())
                            end
                        end);
                        local f1b4c2f3d8 = tonumber(af5c1a1.AccountAge);
                        ddfb66d0("注入器：" .. be060ae .. " | 账号：" .. tostring(f1b4c2f3d8 or "?") .. " 天 | 服：" .. string.sub(tostring(game.JobId), 1, 8) .. " | 在线：" .. tostring(# a3ac5d63c5:GetPlayers()
                            ), 8)
                    end})
                end)
            elseif e93302247c == "zonecnt" then
                pcall(function() acdb805d98(c56fcc6):Button({Title = db107[2], Callback = cb875})
                end)
            elseif e93302247c == "info" then
                pcall(function() acdb805d98(c56fcc6):Button({Title = db107[2], Callback = afd1d})
                end)
            elseif e93302247c == "zoneinfo" then
                pcall(function() acdb805d98(c56fcc6):Button({Title = db107[2], Callback = a5b5320e1})
                end)
            elseif e93302247c == "dex" then
                pcall(function() acdb805d98(c56fcc6):Button({Title = db107[2], Callback = a8d1d2})
                end)
            elseif e93302247c == "upd" then
                pcall(function() acdb805d98(c56fcc6):Button({Title = db107[2], Callback = cce9a})
                end)
            elseif e93302247c == "cfgsave" then
                pcall(function() acdb805d98(c56fcc6):Button({Title = db107[2], Callback = b658be})
                end)
            elseif e93302247c == "cfgload" then
                pcall(function() acdb805d98(c56fcc6):Button({Title = db107[2], Callback = ff3b4c})
                end)
            elseif e93302247c == "ball" then
                pcall(function() acdb805d98(c56fcc6):Button({Title = db107[2], Callback = f2e868})
                end)
            elseif e93302247c == "rareSel" then
                pcall(function()
                    local f6180 = "rainbow";
                    acdb805d98(c56fcc6):Dropdown({Title = "选稀有度", Values = {"rainbow", "ruby", "emerald", "diamond", "gold", "divine", "secret", "mythic"},
                        Callback = function(fe7eea) f6180 = tostring(fe7eea)
                    end});
                    acdb805d98(c56fcc6):Button({Title = db107[2], Callback = function() pcall(function()
                            local e5f7d, b2b7633 = c492a18536();
                            if not b2b7633 then
                                return
                            end;
                            local f1ebe7b = 0;
                            for b45113a6, ab6adbaf in ipairs(workspace:GetDescendants()) do
                                f1ebe7b = f1ebe7b + 1;
                                if f1ebe7b > 2600 then
                                    break
                                end;
                                if ab6adbaf:IsA("Model") and string.find(string.lower(ab6adbaf.Name), string.lower(f6180), 1, true) then
                                    local d18977f = ab6adbaf.PrimaryPart or ab6adbaf:FindFirstChildWhichIsA("BasePart");
                                    if d18977f then
                                        da5e7e03e(d18977f.Position);
                                        b2b7633.CFrame = CFrame.new(d18977f.Position + Vector3.new(0, 3, 3));
                                        ddfb66d0("已传到 " .. ab6adbaf.Name, 4);
                                        return
                                    end
                                end
                            end;
                            ddfb66d0("没扫到 " .. f6180 .. " 档", 4)
                        end)
                    end})
                end)
            elseif e93302247c == "pos" then
                pcall(function() acdb805d98(c56fcc6):Button({Title = db107[2], Callback = function()
                        local cedc3a6, f15dc = c492a18536();
                        if f15dc then
                            pcall(function() ddfb66d0(string.format("坐标 X %.0f  Y %.0f  Z %.0f", f15dc.Position.X, f15dc.Position.Y, f15dc.Position.Z), 4)
                            end)
                        end
                    end})
                end)
            elseif e93302247c == "fov" then
                pcall(function() acdb805d98(c56fcc6):Slider({Title = db107[2], Value = 70, Min = 40, Max = 120, Callback = function(ff7f30d) pcall(function()
                    c444212.FieldOfView = ff7f30d
                        end)
                    end})
                end)
            elseif e93302247c == "sz" then
                pcall(function() acdb805d98(c56fcc6):Slider({Title = db107[2], Value = 1, Min = 1, Max = 3, Callback = function(c530fe3148) pcall(function()
                    af5c1a1.Character:ScaleTo(c530fe3148)
                        end)
                    end})
                end)
            elseif e93302247c == "ping" then
                pcall(function() acdb805d98(c56fcc6):Button({Title = db107[2], Callback = function() pcall(function() ddfb66d0("延迟：" .. tostring(game:GetService("Stats")
                    .Network.ServerStatsItem["Data Ping"]:GetValueString()), 4)
                        end)
                    end})
                end)
            elseif e93302247c == "pull" then
                pcall(function() acdb805d98(c56fcc6):Button({Title = db107[2], Callback = c7588})
                end)
            elseif e93302247c == "re" then
                pcall(function() acdb805d98(c56fcc6):Button({Title = db107[2], Callback = e228a3})
                end)
            elseif e93302247c == "tpp2" then
                pcall(function() acdb805d98(c56fcc6):Button({Title = db107[2], Callback = ec114f4427})
                end)
            else
                fc6a4d122d(db107, c56fcc6)
            end
        end;
        pcall(function() ae9beb:Button({Title = "全部关掉（恢复原样）", Callback = function()
                for a9a5b6a = 1, # d49198 do
                    eea4b5[a9a5b6a] = false
                end;
                b53658645 = false;
                dfeee8d(false);
                if d995c239 then
                    d995c239:Destroy();
                    d995c239 = nil
                end;
                bd202();
                pcall(f4f64, false)
            end})
        end);
        local function d357c66() pcall(function()
                for e9c404, f7d269d3 in ipairs({f0183afea, e61025a8d, df6b5631}) do
                    if f7d269d3 then
                        f7d269d3.Name = "S" .. tostring(math.random(100000, 999999))
                    end
                end;
                local ef11005 = af5c1a1:FindFirstChildOfClass("PlayerGui");
                if ef11005 then
                    for f48c6d, f2b1bd0 in ipairs(ef11005:GetChildren()) do
                        if f2b1bd0:IsA("ScreenGui") and string.sub(f2b1bd0.Name, 1, 2) == "NF" then
                            f2b1bd0.Name = "S" .. tostring(math.random(100000, 999999))
                        end
                    end
                end
            end);
            ddfb66d0("界面名称已随机化", 3)
        end;
        local function d81902ff() d2ac7cdf1 = false;
            local d4fa8 = {};
            for fb29a5 in pairs(eea4b5) do
                d4fa8[# d4fa8 + 1] = fb29a5
            end;
            for e117451, f8d50606e7 in ipairs(d4fa8) do
                if type(f8d50606e7) == "number" then
                    eea4b5[f8d50606e7] = false
                elseif f8d50606e7 ~= "spdVal" and f8d50606e7 ~= "followKws" then
                    eea4b5[f8d50606e7] = false
                end
            end;
            if d995c239 then
                d995c239:Destroy();
                d995c239 = nil
            end;
            pcall(bd202);
            pcall(f4f64, false);
            dfeee8d(false);
            b53658645 = false;
            pcall(function()
                if e61025a8d then
                    f1d83e0e8(false)
                end
            end);
            pcall(function()
                local ef7c9f7 = c492a18536();
                if ef7c9f7 then
                    ef7c9f7.WalkSpeed = 16;
                    ef7c9f7.UseJumpPower = true;
                    ef7c9f7.JumpPower = 50
                end
            end);
            ddfb66d0("安全模式：高风险功能已全部关闭", 4)
        end;
        ffbdcf = "";
        pcall(function() game:GetService("GuiService").ErrorMessageChanged:Connect(function() pcall(function() ffbdcf = tostring(game:GetService("GuiService").ErrorMessage)
                end);
                if e6f4e37 then
                    f74c69();
                    pcall(function()
                        local e4c4203 = game:GetService("TeleportService");
                        local f355125d = pcall(function() e4c4203:TeleportToPlaceInstance(game.PlaceId, game.JobId, af5c1a1)
                        end);
                        if not f355125d then
                            e4c4203:Teleport(game.PlaceId, af5c1a1)
                        end
                    end)
                end
            end)
        end);
        task.spawn(function()
            local c33968d01, bb512f27b = nil, 0;
            while true do
                task.wait(0.2);
                local bf818e = c492a18536();
                if bf818e then
                    if c33968d01 and bf818e.Health < c33968d01 - 1 then
                        local e6ffee = math.floor(c33968d01 - bf818e.Health);
                        if eea4b5.hitinfo then
                            pcall(function() ddfb66d0("被打了，掉了 " .. tostring(e6ffee) .. " 血", 3)
                            end)
                        end;
                        if eea4b5.hitter and os.clock() - bb512f27b > 1 then
                            bb512f27b = os.clock();
                            pcall(function()
                                local d26573f0f, c0c75c826a = c492a18536();
                                if not c0c75c826a then
                                    return
                                end;
                                local e9c1b8f, b632b47 = nil, 15;
                                for b6251, ea07ff in ipairs(a3ac5d63c5:GetPlayers()) do
                                    if ea07ff ~= af5c1a1 and ea07ff.Character then
                                        local d3e8d1d = ea07ff.Character:FindFirstChild("HumanoidRootPart");
                                        if d3e8d1d then
                                            local a8817602 =(d3e8d1d.Position - c0c75c826a.Position).Magnitude;
                                            if a8817602 < b632b47 then
                                                e9c1b8f, b632b47 = d3e8d1d, a8817602
                                            end
                                        end
                                    end
                                end;
                                if e9c1b8f then
                                    c444212.CFrame = CFrame.lookAt(c444212.CFrame.Position, e9c1b8f.Position);
                                    local d45ff762 = af5c1a1.Character and af5c1a1.Character:FindFirstChildOfClass("Tool");
                                    if d45ff762 then
                                        d45ff762:Activate()
                                    end
                                end
                            end)
                        end
                    end;
                    c33968d01 = bf818e.Health
                else
                    c33968d01 = nil
                end
            end
        end);
        pcall(function() ca5be();
            bb272b()
        end);
        task.spawn(function()
            local f901a867a = 0;
            pcall(function() game:GetService("RunService").RenderStepped:Connect(function() f901a867a = f901a867a + 1
                end)
            end);
            local afc41, fe478fe = 0, 0;
            while true do
                task.wait(1);
                aa880a2e = f901a867a;
                f901a867a = 0;
                if fca76 and aa880a2e < 28 then
                    afc41 = afc41 + 1;
                    fe478fe = 0
                elseif aa880a2e > 48 then
                    fe478fe = fe478fe + 1;
                    afc41 = 0
                else
                    afc41, fe478fe = 0, 0
                end;
                if afc41 >= 3 and not fe4f54f3af then
                    fe4f54f3af = true;
                    pcall(b77fb285f);
                    pcall(function() ddfb66d0("帧率掉到 " .. tostring(aa880a2e) .. "，已只保留近处描边，功能全开没关", 5)
                    end)
                elseif fe478fe >= 6 and fe4f54f3af then
                    fe4f54f3af = false;
                    pcall(ae747b04a);
                    pcall(function() ddfb66d0("帧率回来了，画质已调回标准", 4)
                    end)
                end;
                if f609feaff > 0 and(os.clock() - f609feaff) > 45 then
                    e51caba = 0;
                    f609feaff = 0
                end;
                if ee4c9 then
                    pcall(function()
                        local c44c0ba20d = "?";
                        pcall(function() c44c0ba20d = tostring(math.floor(game:GetService("Stats"):GetTotalMemoryUsageMb()))
                        end);
                        ee4c9.Text = "NF | FPS " .. tostring(aa880a2e) .. " | 内存 " .. c44c0ba20d .. "MB | 报错 " .. tostring(e51caba)
                    end)
                end
            end
        end);
        local eabf0f66 = nil;
        pcall(function() eabf0f66 = f2aa4f2aea:Tab({Title = "防检测", Icon = "shield", Locked = false})
        end);
        if eabf0f66 then
            pcall(function() eabf0f66:Toggle({Title = "操作随机抖动", Value = true, Callback = function(f9b94b67f8) b17f28e3 = f9b94b67f8
                end});
                eabf0f66:Toggle({Title = "传送冷却（3 秒）", Value = true, Callback = function(f987ac2fa4) e895f37e = f987ac2fa4 and 3 or 0
                end});
                eabf0f66:Toggle({Title = "稳定模式（省性能防卡）", Value = true, Callback = function(f8409387) d4ed80db4a = f8409387;
                    ddfb66d0(f8409387 and "稳定模式已开，扫描降频，低配也顺" or "稳定模式已关，扫描拉满，性能好的机器用", 4)
                end});
                eabf0f66:Button({Title = "低配模式（只留描边）", Callback = function() pcall(b77fb285f);
                    ddfb66d0("低配模式：已关闭多余描边，只留玩家描边", 4)
                end});
                eabf0f66:Toggle({Title = "帧率守护（低于28帧自动降画质）", Value = true, Callback = function(ba83fe9) fca76 = ba83fe9;
                    if not ba83fe9 then
                        fe4f54f3af = false;
                        pcall(ae747b04a)
                    end
                end});
                eabf0f66:Toggle({Title = "性能监视（左下角显示FPS内存报错）", Value = true, Callback = function(f6d75ed152) ab034(f6d75ed152)
                end});
                eabf0f66:Button({Title = "回到标准画质", Callback = function() fe4f54f3af = false;
                    pcall(ae747b04a);
                    ddfb66d0("已恢复标准画质", 3)
                end});
                eabf0f66:Button({Title = "隐藏界面名称", Callback = d357c66});
                eabf0f66:Toggle({Title = "断线自动重连", Value = true, Callback = function(ad6eacea) e6f4e37 = ad6eacea
                end});
                eabf0f66:Toggle({Title = "反挂机微动（3~6 分钟）", Value = true, Callback = function(ac1bb527) d2ac7cdf1 = ac1bb527
                end});
                eabf0f66:Toggle({Title = "掉线自动续做任务", Value = true, Callback = function(e41717b) d2c59f8bc3 = e41717b;
                    if e41717b then
                        f74c69()
                    end
                end});
                eabf0f66:Button({Title = "保存当前任务", Callback = f74c69});
                eabf0f66:Button({Title = "隐藏自身名字", Callback = db858652});
                eabf0f66:Button({Title = "现在微动一下", Callback = function() b1967 = os.clock() + math.random(180, 360);
                    a3ba0b()
                end});
                eabf0f66:Button({Title = "安全模式（关掉高风险）", Callback = d81902ff});
                eabf0f66:Paragraph({Title = "说明", Desc = "这里做的是行为层防护：随机抖动、传送冷却、界面改名、防挂机、掉线重连和续做任务，用来降低被游戏脚本和管理员判定异常的概率。客户端反作弊在执行器层，脚本没有权限，做不了绕过。", Image = "info",
                    ImageSize = 28})
            end)
        end;
        pcall(function() ae9beb:Paragraph({Title = "说明", Desc = "这页功能按这个游戏的玩法配的，只有本游戏的包才会出现；标准功能在其它页签，通用。", Image = "info", ImageSize = 28})
        end)
    end)
end;
function InstallWantedTab(ff05e863, ee8af)
    local e9d942 =(type(getgenv) == "function" and getgenv()) or _G;
    local ee26ca = game:GetService("Players");
    local f8ffe2 = game:GetService("HttpService");
    local c568b27a4 = "https://xiaodaili.top/pycard/api/v1";
    local f653b8 = "";
    pcall(function() f653b8 = tostring(game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name)
    end);
    local function fbebb581b(a892ac, c834cd)
        local bfea8 = f8ffe2:JSONEncode(c834cd);
        local fb2602e59b, a18ff8ba7 = pcall(function()
            if type(syn) == "table" and syn.request then
                return syn.request({Url = a892ac, Method = "POST", Headers = {["Content-Type"] = "application/json"}, Body = bfea8}).Body
            end;
            if type(http) == "table" and http.request then
                return http.request({Url = a892ac, Method = "POST", Headers = {["Content-Type"] = "application/json"}, Body = bfea8}).Body
            end;
            if type(request) == "function" then
                return request({Url = a892ac, Method = "POST", Headers = {["Content-Type"] = "application/json"}, Body = bfea8}).Body
            end;
            return nil
        end);
        if fb2602e59b then
            return a18ff8ba7
        end;
        return nil
    end;
    local function e01fa6fc(ef3ec8f, d2ac5d2603) pcall(function()
            if type(ef3ec8f.SetDesc) == "function" then
                ef3ec8f:SetDesc(d2ac5d2603);
                return
            end;
            if type(ef3ec8f.Set) == "function" then
                ef3ec8f:Set({Desc = d2ac5d2603})
            end
        end)
    end;
    if not(tostring(game.PlaceId) == "14438406081" or string.find(tostring(f653b8), "通缉") or string.find(string.lower(tostring(f653b8)), "wanted")) then
        return
    end;
    local d6b08cdba = ff05e863:Tab({Title = "通缉", Icon = "star", Locked = false});
    d6b08cdba:Paragraph({Title = "当前游戏", Desc = tostring(f653b8 ~= "" and f653b8 or "未知") .. "  |  PlaceId " .. tostring(game.PlaceId), Image = "gamepad-2",
        ImageSize = 30});
    local db0c6 = d6b08cdba:Paragraph({Title = "服务器", Desc = "读取中...", Image = "users", ImageSize = 28});
    local abb13d = d6b08cdba:Paragraph({Title = "同脚本在线", Desc = "点下面刷新", Image = "radar", ImageSize = 28});
    local f6a611c6e = d6b08cdba:Paragraph({Title = "最新公告", Desc = "暂无", Image = "megaphone", ImageSize = 28});
    local function ba072()
        local d8438 = 0;
        for e0730, aa3f93 in ipairs(ee26ca:GetPlayers()) do
            d8438 = d8438 + 1
        end;
        local badfb78 = ee26ca.LocalPlayer;
        local f05f1d08 = badfb78 and tostring(badfb78.Name) or "?";
        e01fa6fc(db0c6, "玩家 " .. tostring(d8438) .. " 人 | 我是 " .. f05f1d08);
        local a329fe = fbebb581b(c568b27a4 .. "/game/hb", {uid = tostring(badfb78 and badfb78.UserId or 0), name = f05f1d08, place = tostring(game.PlaceId),
            place_name = f653b8, ver = "nf"});
        if type(a329fe) ~= "string" then
            e01fa6fc(abb13d, "上报失败，检查网络");
            return
        end;
        local acee99aea3, b4f6794 = pcall(function()
            return f8ffe2:JSONDecode(a329fe)
        end);
        if not acee99aea3 or type(b4f6794) ~= "table" then
            e01fa6fc(abb13d, "数据解析失败");
            return
        end;
        local cd413df6 = {};
        for b19b6, e9baea4 in ipairs(b4f6794.peers or {}) do
            table.insert(cd413df6, tostring(e9baea4.name))
        end;
        e01fa6fc(abb13d, # cd413df6 > 0 and("共 " .. tostring(# cd413df6) .. " 人：" .. table.concat(cd413df6, "、")) or "当前只有你");
        local cf62ddf65 = "";
        for fe1a55ee3c, feb9edf7 in ipairs(b4f6794.ann or {}) do
            cf62ddf65 = tostring(feb9edf7.text or "")
        end;
        e01fa6fc(f6a611c6e, cf62ddf65 ~= "" and cf62ddf65 or "暂无")
    end;
    d6b08cdba:Button({Title = "刷新服务器信息", Icon = "refresh-cw", Callback = function() ba072();
        ddfb66d0("已刷新")
    end});
    d6b08cdba:Toggle({Title = "每 30 秒自动刷新", Default = true, Callback = function(ea628ca) e9d942.__NF_WT_AUTO = ea628ca
    end});
    d6b08cdba:Divider();
    d6b08cdba:Paragraph({Title = "开局兑换码", Desc = "WANTED 送开局资金 | DEVV 送开局资金 | UZI 送初始武器", Image = "gift", ImageSize = 28});
    d6b08cdba:Button({Title = "复制兑换码", Icon = "copy", Callback = function()
        local ff7792 = pcall(function() setclipboard("WANTED DEVV UZI")
        end);
        ddfb66d0(ff7792 and "兑换码已复制，进游戏按顺序兑" or "复制失败")
    end});
    d6b08cdba:Paragraph({Title = "最快赚钱路线", Desc = "C4 炸小银行和 ATM → B先生卖赃 → 黑市买电锯 → 普通银行电梯口放 C4 → 拿三个黄金 → 码头买钻机 → B先生再卖 → 珠宝店放钻机 → 写字楼 → 回珠宝店收钻机 → 抽奖 → 回 B先生卖 → 循环",
        Image = "banknote", ImageSize = 28});
    d6b08cdba:Paragraph({Title = "四个阵营", Desc = "平民：不能被打 | 罪犯：犯罪升星，三星被通缉 | 警察：抓人拿赏金，每 8 分钟发工资 | 辛迪加：帮派互殴，警察照样能抓", Image = "shield", ImageSize = 28});
    d6b08cdba:Paragraph({Title = "钻机提醒", Desc = "钻机放好后按下面计时，到点会弹通知，别白等", Image = "timer", ImageSize = 28});
    local c4a01eb = d6b08cdba:Paragraph({Title = "计时器", Desc = "未启动", Image = "timer", ImageSize = 28});
    local function b6ae1846d(f40fc3e, cabae6) e9d942.__NF_WT_TIMER = cabae6 .. tostring(math.random(1, 999));
        local be6e7bf = e9d942.__NF_WT_TIMER;
        task.spawn(function()
            local aee1537b = f40fc3e;
            while aee1537b > 0 and e9d942.__NF_WT_TIMER == be6e7bf do
                e01fa6fc(c4a01eb, cabae6 .. " 剩 " .. string.format("%d:%02d", math.floor(aee1537b / 60), aee1537b % 60));
                task.wait(1);
                aee1537b = aee1537b - 1
            end;
            if e9d942.__NF_WT_TIMER == be6e7bf then
                e9d942.__NF_WT_TIMER = nil;
                e01fa6fc(c4a01eb, cabae6 .. " 到点");
                ddfb66d0(cabae6 .. " 到点了", 8)
            end
        end)
    end;
    d6b08cdba:Button({Title = "开始钻机计时 3 分钟", Icon = "timer", Callback = function() b6ae1846d(180, "钻机")
    end});
    d6b08cdba:Button({Title = "开始警察工资计时 8 分钟", Icon = "banknote", Callback = function() b6ae1846d(480, "发工资")
    end});
    d6b08cdba:Button({Title = "停止计时", Icon = "square", Callback = function() e9d942.__NF_WT_TIMER = nil;
        e01fa6fc(c4a01eb, "已停止")
    end});
    d6b08cdba:Divider();
    d6b08cdba:Button({Title = "复制本服链接（发给队友）", Icon = "link", Callback = function()
        local f2f6c = pcall(function() setclipboard("https://www.roblox.com/games/" .. tostring(game.PlaceId))
        end);
        ddfb66d0(f2f6c and "链接已复制" or "复制失败")
    end});
    d6b08cdba:Button({Title = "性能优化", Icon = "zap", Callback = function() pcall(function()
            local f726eb = game:GetService("Lighting");
            f726eb.GlobalShadows = false;
            local be72ed = settings();
            be72ed.Rendering.QualityLevel = Enum.QualityLevel.Level01;
            be72ed.Rendering.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Level01
        end);
        ddfb66d0("已切低画质")
    end});
    d6b08cdba:Button({Title = "恢复默认画质", Icon = "rotate-ccw", Callback = function() pcall(function()
            local be07430ff7 = game:GetService("Lighting");
            be07430ff7.GlobalShadows = true;
            local f93416 = settings();
            f93416.Rendering.QualityLevel = Enum.QualityLevel.Level07
        end);
        ddfb66d0("已恢复")
    end});
    d6b08cdba:Paragraph({Title = "说明", Desc = "进通缉自动切到本脚本，侧栏最后一个标签就是它。换到别的服务器还是这套，换到别的游戏会自动切对应脚本", Image = "info", ImageSize = 26});
    d6b08cdba:Divider();
    d6b08cdba:Button({Title = "列出玩家与阵营", Icon = "user", Callback = function()
        local bdbc5 = c0bf81.Character;
        local b36484 = bdbc5 and bdbc5:FindFirstChild("HumanoidRootPart");
        local d7dd14f4 = {};
        for f91964a9ff, d4c44f6 in ipairs(a3ac5d63c5:GetPlayers()) do
            local c966f0e364 = "-";
            pcall(function() c966f0e364 = tostring(d4c44f6.Team and d4c44f6.Team.Name or "-")
            end);
            local ad198c0 = - 1;
            local fdb51a5d = d4c44f6.Character and d4c44f6.Character:FindFirstChild("HumanoidRootPart");
            if b36484 and fdb51a5d then
                ad198c0 = math.floor((fdb51a5d.Position - b36484.Position).Magnitude)
            end;
            d7dd14f4[# d7dd14f4 + 1] =(d4c44f6 == c0bf81 and "[我] " or "") .. d4c44f6.Name .. "｜" .. c966f0e364 .. "｜" .. ad198c0 .. "米"
        end;
        ddfb66d0(table.concat(d7dd14f4, "\n"), 9)
    end});
    d6b08cdba:Button({Title = "传送到最近通缉玩家", Icon = "crosshairs", Callback = function()
        local c2a9a7 = c0bf81.Character;
        local e0ba721c = c2a9a7 and c2a9a7:FindFirstChild("HumanoidRootPart");
        if not e0ba721c then
            return
        end;
        local d18f5, ec3ef78 = nil, math.huge;
        for b3eb45f, c44b4 in ipairs(a3ac5d63c5:GetPlayers()) do
            if c44b4 ~= c0bf81 and c44b4.Character then
                local e5481 = 0;
                pcall(function() e5481 = tonumber(c44b4:GetAttribute("WantedLevel") or c44b4:GetAttribute("Wanted") or 0) or 0
                end);
                local ee8940a12 = c44b4.Character:FindFirstChild("HumanoidRootPart");
                if e5481 > 0 and ee8940a12 then
                    local e2ff98f =(ee8940a12.Position - e0ba721c.Position).Magnitude;
                    if e2ff98f < ec3ef78 then
                        d18f5, ec3ef78 = ee8940a12, e2ff98f
                    end
                end
            end
        end;
        if d18f5 then
            if tick() -(e9d942.__NF_WT_CD or 0) < 0.6 then
                return
            end;
            e9d942.__NF_WT_CD = tick();
            e0ba721c.CFrame = d18f5.CFrame + Vector3.new(0, 4, 0);
            ddfb66d0("已到最近通缉玩家 " .. math.floor(ec3ef78) .. " 米", 4)
        else
            ddfb66d0("当前没人被通缉", 4)
        end
    end});
    d6b08cdba:Button({Title = "传送到最近警察", Icon = "shield", Callback = function()
        local a5c7d2 = c0bf81.Character;
        local e667454a3 = a5c7d2 and a5c7d2:FindFirstChild("HumanoidRootPart");
        if not e667454a3 then
            return
        end;
        local ffcf122353, b2dfd = nil, math.huge;
        for bdc12, c048254 in ipairs(a3ac5d63c5:GetPlayers()) do
            if c048254 ~= c0bf81 and c048254.Character then
                local c0a6e = "";
                pcall(function() c0a6e = string.lower(tostring(c048254.Team and c048254.Team.Name or ""))
                end);
                if string.find(c0a6e, "police") or string.find(c0a6e, "cop") or string.find(c0a6e, "sheriff") then
                    local a6f4eda3 = c048254.Character:FindFirstChild("HumanoidRootPart");
                    if a6f4eda3 then
                        local a9f88c8a37 =(a6f4eda3.Position - e667454a3.Position).Magnitude;
                        if a9f88c8a37 < b2dfd then
                            ffcf122353, b2dfd = a6f4eda3, a9f88c8a37
                        end
                    end
                end
            end
        end;
        if ffcf122353 then
            if tick() -(e9d942.__NF_WT_CD or 0) < 0.6 then
                return
            end;
            e9d942.__NF_WT_CD = tick();
            e667454a3.CFrame = ffcf122353.CFrame + Vector3.new(0, 4, 0);
            ddfb66d0("已到最近警察 " .. math.floor(b2dfd) .. " 米", 4)
        else
            ddfb66d0("本局没找到警察队", 4)
        end
    end});
    d6b08cdba:Button({Title = "记录当前点到点A", Icon = "tag", Callback = function()
        local b1727e = c0bf81.Character;
        local b243f = b1727e and b1727e:FindFirstChild("HumanoidRootPart");
        if b243f then
            e9d942.__NF_WT_A = b243f.CFrame;
            ddfb66d0("已记录点A", 3)
        end
    end});
    d6b08cdba:Button({Title = "回到点A", Icon = "rotate-ccw", Callback = function()
        local dc11eb21 = c0bf81.Character;
        local c7bd20cb84 = dc11eb21 and dc11eb21:FindFirstChild("HumanoidRootPart");
        if c7bd20cb84 and e9d942.__NF_WT_A then
            c7bd20cb84.CFrame = e9d942.__NF_WT_A;
            ddfb66d0("已回点A", 3)
        else
            ddfb66d0("还没记录点A", 3)
        end
    end});
    d6b08cdba:Button({Title = "下面这三项是通用增强", Icon = "sparkles", Callback = function() ddfb66d0("往下滑：视野、移动、重生", 3)
    end});
    d6b08cdba:Slider({Title = "视距 FOV", Value = {Min = 70, Max = 120, Default = 70}, Step = 1, Callback = function(d1867e35af) pcall(function() workspace.CurrentCamera.FieldOfView = d1867e35af
        end)
    end});
    d6b08cdba:Slider({Title = "亮度", Value = {Min = 0, Max = 3, Default = 1}, Step = 0.1, Callback = function(e224fd1d5) pcall(function() game:GetService("Lighting")
        .Brightness = e224fd1d5
        end)
    end});
    d6b08cdba:Toggle({Title = "穿墙", Default = false, Callback = function(bde0d25f)
        if bde0d25f then
            startNoclip()
        else
            stopNoclip()
        end
    end});
    d6b08cdba:Toggle({Title = "飞行", Default = false, Callback = function(af54823)
        if af54823 then
            startPlayerFly()
        else
            stopPlayerFly()
        end
    end});
    d6b08cdba:Toggle({Title = "自动重生", Default = false, Callback = function(ab06d69) e9d942.__NF_WT_RESPAWN = ab06d69;
        if ab06d69 and not e9d942.__NF_WT_RESPAWN_LOOP then
            e9d942.__NF_WT_RESPAWN_LOOP = true;
            task.spawn(function()
                while e9d942.__NF_WT_RESPAWN_LOOP do
                    task.wait(1);
                    if e9d942.__NF_WT_RESPAWN then
                        local c7dd7, d391e8 = pcall(function()
                            local f769661f = c0bf81.Character;
                            return f769661f and f769661f:FindFirstChildOfClass("Humanoid")
                        end);
                        if not d391e8 or d391e8.Health <= 0 then
                            pcall(function() c0bf81:LoadCharacter()
                            end)
                        end
                    end
                end
            end)
        end
    end});
    e9d942.__NF_WT_AUTO = true;
    e9d942.__NF_WT_LOOP = true;
    task.spawn(function()
        while e9d942.__NF_WT_LOOP do
            if e9d942.__NF_WT_AUTO then
                pcall(ba072)
            end;
            task.wait(30)
        end
    end);
    ba072()
end;
;
;
local a86ed;
do
    local d9bc4a3 = game:GetService("Players");
    local cfbe46155b = game:GetService("HttpService");
    local f1e5d = "https://xiaodaili.top/pycard/api/v1";
    local b8c1df73 = tostring(game.PlaceId);
    local ec146a = "";
    pcall(function() ec146a = tostring(game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name)
    end);
    local function c1c535e5(c5f6f91055, c36e0ab2)
        local cbf1f = cfbe46155b:JSONEncode(c36e0ab2);
        local a4e1858, d94be3 = pcall(function()
            if type(syn) == "table" and syn.request then
                return syn.request({Url = c5f6f91055, Method = "POST", Headers = {["Content-Type"] = "application/json"}, Body = cbf1f}).Body
            end;
            if type(http) == "table" and http.request then
                return http.request({Url = c5f6f91055, Method = "POST", Headers = {["Content-Type"] = "application/json"}, Body = cbf1f}).Body
            end;
            if type(request) == "function" then
                return request({Url = c5f6f91055, Method = "POST", Headers = {["Content-Type"] = "application/json"}, Body = cbf1f}).Body
            end;
            return nil
        end);
        if a4e1858 and type(d94be3) == "string" then
            return d94be3
        end;
        return nil
    end;
    a86ed = {};
    a86ed.place = b8c1df73;
    a86ed.placeName = ec146a;
    a86ed.post = c1c535e5;
    a86ed.route = function()
        local e2c16ee97 =(type(getgenv) == "function" and getgenv()) or _G;
        if e2c16ee97.__NFROUTED then
            return false
        end;
        local edbfb896 = c1c535e5(f1e5d .. "/game/resolve", {place = b8c1df73, name = ec146a});
        if not edbfb896 then
            return false
        end;
        local e07c4, e7c7d0 = pcall(function()
            return cfbe46155b:JSONDecode(edbfb896)
        end);
        if not e07c4 or type(e7c7d0) ~= "table" then
            return false
        end;
        local f653ff9e4 = tostring(e7c7d0.script or "nf");
        if f653ff9e4 == "nf" or f653ff9e4 == "nf_merged" or f653ff9e4 == "" then
            return false
        end;
        local a566b3ef9 = tostring(e2c16ee97.NF_KEY or "");
        local fff8372 = "";
        pcall(function()
            if type(gethwid) == "function" then
                fff8372 = tostring(gethwid())
            end
        end);
        if fff8372 == "" or fff8372 == "nil" then
            pcall(function() fff8372 = tostring(game:GetService("RbxAnalyticsService"):GetClientId())
            end)
        end;
        local c9443;
        if a566b3ef9 ~= "" then
            c9443 = f1e5d .. "/script?key=" .. a566b3ef9 .. "&hwid=" .. fff8372 .. "&script=" .. f653ff9e4
        else
            return false
        end;
        local cf060, eaf3eb = pcall(function()
            return game:HttpGet(c9443)
        end);
        if not cf060 or type(eaf3eb) ~= "string" or # eaf3eb < 100 then
            return false
        end;
        e2c16ee97.__NFROUTED = f653ff9e4;
        local c9ceefd314 = loadstring(eaf3eb);
        if not c9ceefd314 then
            e2c16ee97.__NFROUTED = nil;
            return false
        end;
        pcall(c9ceefd314);
        return true
    end;
    a86ed.loop = function()
        local f0bb0c = d9bc4a3.LocalPlayer;
        if not f0bb0c then
            return
        end;
        local f96b17d = Instance.new("ScreenGui");
        f96b17d.Name = "NFGameHub";
        f96b17d.ResetOnSpawn = false;
        f96b17d.IgnoreGuiInset = true;
        f96b17d.DisplayOrder = 20;
        local a94d0a = pcall(function() f96b17d.Parent =(type(gethui) == "function" and gethui()) or game:GetService("CoreGui")
        end);
        if not a94d0a then
            pcall(function() f96b17d.Parent = f0bb0c:WaitForChild("PlayerGui")
            end)
        end;
        local ae2c7758 = Instance.new("Frame");
        ae2c7758.Parent = f96b17d;
        ae2c7758.Size = UDim2.new(0, 152, 0, 26);
        ae2c7758.Position = UDim2.new(1, - 160, 0, 8);
        ae2c7758.ClipsDescendants = true;
        ae2c7758.BackgroundColor3 = Color3.fromRGB(11, 20, 33);
        ae2c7758.BackgroundTransparency = 0.18;
        ae2c7758.Visible = false;
        ae2c7758.BorderSizePixel = 0;
        local ac6c4c0 = Instance.new("UICorner");
        ac6c4c0.CornerRadius = UDim.new(0, 8);
        ac6c4c0.Parent = ae2c7758;
        local accfd9be = Instance.new("UIStroke");
        accfd9be.Color = Color3.fromRGB(42, 63, 95);
        accfd9be.Parent = ae2c7758;
        local ab0d1002 = Instance.new("TextLabel");
        ab0d1002.Parent = ae2c7758;
        ab0d1002.BackgroundTransparency = 1;
        ab0d1002.Size = UDim2.new(1, - 30, 0, 22);
        ab0d1002.Position = UDim2.new(0, 8, 0, 0);
        ab0d1002.TextXAlignment = Enum.TextXAlignment.Left;
        ab0d1002.Font = Enum.Font.GothamMedium;
        ab0d1002.TextSize = 11;
        ab0d1002.TextColor3 = Color3.fromRGB(116, 229, 244);
        ab0d1002.Text = "同脚本在线 0";
        local f5d4cae68 = Instance.new("TextLabel");
        f5d4cae68.Parent = ae2c7758;
        f5d4cae68.BackgroundTransparency = 1;
        f5d4cae68.Size = UDim2.new(1, - 16, 1, - 34);
        f5d4cae68.Position = UDim2.new(0, 8, 0, 26);
        f5d4cae68.TextXAlignment = Enum.TextXAlignment.Left;
        f5d4cae68.TextYAlignment = Enum.TextYAlignment.Top;
        f5d4cae68.Font = Enum.Font.Gotham;
        f5d4cae68.TextSize = 11;
        f5d4cae68.Visible = false;
        f5d4cae68.TextWrapped = true;
        f5d4cae68.TextColor3 = Color3.fromRGB(230, 240, 250);
        f5d4cae68.Text = "正在连接";
        local ab3874 = Instance.new("TextButton");
        ab3874.Parent = ae2c7758;
        ab3874.Size = UDim2.new(0, 22, 0, 26);
        ab3874.Position = UDim2.new(1, - 22, 0, 0);
        ab3874.BackgroundTransparency = 1;
        ab3874.Text = "×";
        ab3874.AutoButtonColor = false;
        ab3874.Font = Enum.Font.GothamBold;
        ab3874.TextSize = 14;
        ab3874.TextColor3 = Color3.fromRGB(150, 172, 195);
        ab3874.MouseButton1Click:Connect(function() ae2c7758.Visible = false;
            pcall(function()
                local f31643 = c895ab().__NF_PANEL_TG;
                if type(f31643) == "table" and type(f31643.Set) == "function" then
                    f31643:Set(false)
                end
            end)
        end);
        local a91b2, a2fd7bd864, f3f8eba55 = false, nil, nil;
        ae2c7758.InputBegan:Connect(function(addffe799)
            if addffe799.UserInputType == Enum.UserInputType.MouseButton1 or addffe799.UserInputType == Enum.UserInputType.Touch then
                a91b2, a2fd7bd864, f3f8eba55 = true, addffe799.Position, ae2c7758.Position
            end
        end);
        ae2c7758.InputChanged:Connect(function(d63ae187)
            if a91b2 and(d63ae187.UserInputType == Enum.UserInputType.MouseMovement or d63ae187.UserInputType == Enum.UserInputType.Touch) then
                local e88691403 = d63ae187.Position - a2fd7bd864;
                ae2c7758.Position = UDim2.new(f3f8eba55.X.Scale, f3f8eba55.X.Offset + e88691403.X, f3f8eba55.Y.Scale, f3f8eba55.Y.Offset + e88691403.Y)
            end
        end);
        ae2c7758.InputEnded:Connect(function(c8a8e5bd)
            if c8a8e5bd.UserInputType == Enum.UserInputType.MouseButton1 or c8a8e5bd.UserInputType == Enum.UserInputType.Touch then
                a91b2 = false
            end
        end);
        ab0d1002.InputBegan:Connect(function(b0055)
            if b0055.UserInputType == Enum.UserInputType.MouseButton1 or b0055.UserInputType == Enum.UserInputType.Touch then
                f5d4cae68.Visible = not f5d4cae68.Visible;
                ae2c7758.Size = f5d4cae68.Visible and UDim2.new(0, 152, 0, 118) or UDim2.new(0, 152, 0, 26)
            end
        end);
        c895ab().__NF_PANEL = ae2c7758;
        local f824e331 = tostring(f0bb0c.UserId);
        local fc8f712 = f0bb0c.DisplayName or f0bb0c.Name;
        task.spawn(function()
            local b2c8b1b = "";
            while f96b17d.Parent and c895ab().__NFMERGED do
                local f1deb9 = c1c535e5(f1e5d .. "/game/hb", {uid = f824e331, name = fc8f712, place = b8c1df73, place_name = ec146a, ver = "nf"});
                if f1deb9 then
                    local f13942, aebf1 = pcall(function()
                        return cfbe46155b:JSONDecode(f1deb9)
                    end);
                    if f13942 and type(aebf1) == "table" then
                        if aebf1.ban then
                            ab0d1002.Text = "你已被封禁";
                            f5d4cae68.Text = "脚本功能已停用\n联系管理员处理";
                            for fa4dff8e, de78f77d54 in ipairs(aebf1.cmds or {}) do
                                if de78f77d54.action == "ban" then
                                    pcall(function() c1c535e5(f1e5d .. "/game/rep", {res = {{id = de78f77d54.id, ok = 1, msg = "封禁已生效，提示已显示"}}, place = b8c1df73}
                                        )
                                    end)
                                end
                            end
                        else
                            local f9023a = {};
                            for e5da0331e, c6ca74b in ipairs(aebf1.peers or {}) do
                                f9023a[# f9023a + 1] = "· " .. tostring(c6ca74b.name or "") .. "  " .. tostring(c6ca74b.place_name or "")
                            end;
                            ab0d1002.Text = "同脚本在线 " .. tostring(# f9023a + 1);
                            f5d4cae68.Text = # f9023a > 0 and table.concat(f9023a, "\n") or "本服只有你一个";
                            for a41fa7e, ae675438 in ipairs(aebf1.cmds or {}) do
                                if ae675438.action == "kick" then
                                    ab0d1002.Text = "你已被踢出";
                                    f5d4cae68.Text = tostring(ae675438.text or "管理员操作");
                                    pcall(function() ddfb66d0("你已被管理员踢出服务器", 8)
                                    end);
                                    pcall(function() c1c535e5(f1e5d .. "/game/rep", {res = {{id = ae675438.id, ok = 1, msg = "面板已关闭，提示已发"}}, place = b8c1df73})
                                    end);
                                    f96b17d.Enabled = false;
                                    return
                                end
                            end;
                            for eee87, f0b8dec4c in ipairs(aebf1.ann or {}) do
                                local cb5f6244c = tostring(f0b8dec4c.text or "");
                                if cb5f6244c ~= "" and cb5f6244c ~= b2c8b1b then
                                    b2c8b1b = cb5f6244c;
                                    pcall(function() ddfb66d0("[公告] " .. cb5f6244c, 8)
                                    end);
                                    pcall(function() c1c535e5(f1e5d .. "/game/rep", {ann = {f0b8dec4c.id}, uid = f824e331})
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
e670cd7af3 = function()
    local e7bac730 =(type(getgenv) == "function" and getgenv()) or _G;
    if e7bac730.__NFMERGED then
        ddfb66d0("脚本已经在运行了");
        return
    end;
    e7bac730.__NFMERGED = true;
    local c10de7d0 = tostring((a850e and a850e.SCRIPT_NAME) or "");
    local eba03b2197 =(c10de7d0 == "nf_sa") or(tostring(game.PlaceId) == "104841616983113");
    local f22874 =(c10de7d0 == "nf_wt") or(tostring(game.PlaceId) == "14438406081");
    if not ec2c443f3(c10de7d0) then
        ef2e321b97(c10de7d0);
        return
    end;
    local dc7e2e30 = nil;
    pcall(function()
        local efdbb293 = Instance.new("ScreenGui");
        efdbb293.Name = "NFLoadSplash";
        efdbb293.IgnoreGuiInset = true;
        efdbb293.ResetOnSpawn = false;
        local fe496916d6 = Instance.new("Frame");
        fe496916d6.Size = UDim2.new(0, 210, 0, 34);
        fe496916d6.Position = UDim2.new(1, - 226, 1, - 50);
        fe496916d6.BackgroundColor3 = Color3.fromRGB(11, 20, 33);
        fe496916d6.BackgroundTransparency = 0.15;
        fe496916d6.BorderSizePixel = 0;
        local a9e4f38 = Instance.new("UICorner");
        a9e4f38.CornerRadius = UDim.new(0, 8);
        a9e4f38.Parent = fe496916d6;
        local be67bc5fe = Instance.new("TextLabel");
        be67bc5fe.Size = UDim2.new(1, - 16, 1, 0);
        be67bc5fe.Position = UDim2.new(0, 8, 0, 0);
        be67bc5fe.BackgroundTransparency = 1;
        be67bc5fe.TextColor3 = Color3.fromRGB(116, 229, 244);
        be67bc5fe.Font = Enum.Font.GothamBold;
        be67bc5fe.TextSize = 14;
        be67bc5fe.TextXAlignment = Enum.TextXAlignment.Left;
        be67bc5fe.Text = "NF 正在加载…";
        be67bc5fe.Parent = fe496916d6;
        fe496916d6.Parent = efdbb293;
        local e59249 = nil;
        pcall(function()
            if type(gethui) == "function" then
                e59249 = gethui()
            end
        end);
        efdbb293.Parent = e59249 or game:GetService("CoreGui");
        dc7e2e30 = efdbb293
    end);
    local d565e = game:GetService("Players").LocalPlayer;
    if d565e then
        local f59b8a2a8a = string.lower(tostring(d565e.Name or ""));
        local be0b9 = "";
        pcall(function()
            if type(gethwid) == "function" then
                be0b9 = tostring(gethwid())
            end
        end);
    end;
    local c66854ae, a99ae429e3 = false, nil;
    local c55af9 = "NF/cache/windui.lua";
    local ae7491aa = nil;
    pcall(function()
        if isfile and isfile(c55af9) and readfile then
            local e301c, d8148feb = pcall(readfile, c55af9);
            if e301c and type(d8148feb) == "string" and # d8148feb > 20000 then
                ae7491aa = d8148feb
            end
        end
    end);
    if not ae7491aa then
        local b236981, ddf1a3 = {}, {};
        for de5c418bab = 1, 4 do
            task.spawn(function()
                local a7b13eac, d3aaf084 = pcall(function()
                    return game:HttpGet("https://xiaodaili.top/nfapi/lib/windui_p" .. tostring(de5c418bab) .. ".lua", true)
                end);
                if a7b13eac and type(d3aaf084) == "string" and # d3aaf084 > 1000 then
                    b236981[de5c418bab] = d3aaf084
                end;
                ddf1a3[de5c418bab] = true
            end)
        end;
        local fcd5887844 = os.clock();
        while os.clock() - fcd5887844 < 22 do
            local fd604de187 = true;
            for a74a7d6322 = 1, 4 do
                if not ddf1a3[a74a7d6322] then
                    fd604de187 = false
                end
            end;
            if fd604de187 then
                break
            end;
            task.wait(0.04)
        end;
        local e01a37585 = true;
        for e04174b95 = 1, 4 do
            if type(b236981[e04174b95]) ~= "string" then
                e01a37585 = false
            end
        end;
        if e01a37585 then
            ae7491aa = b236981[1] .. b236981[2] .. b236981[3] .. b236981[4]
        end;
        if not ae7491aa then
            local b8dd7ed46, a9a1de = pcall(function()
                return game:HttpGet(a3939b[1], true)
            end);
            if b8dd7ed46 and type(a9a1de) == "string" and # a9a1de > 20000 then
                ae7491aa = a9a1de
            end
        end;
        if ae7491aa then
            pcall(function()
                if writefile then
                    if isfolder and not isfolder("NF/cache") then
                        makefolder("NF/cache")
                    end;
                    writefile(c55af9, ae7491aa)
                end
            end)
        end
    end;
    if type(ae7491aa) == "string" and # ae7491aa > 20000 then
        local ec798, c7dff = pcall(function()
            return loadstring(ae7491aa)()
        end);
        if ec798 and type(c7dff) == "table" then
            c66854ae, a99ae429e3 = true, c7dff;
            a560ac4 = "local-cache"
        end
    end;
    if not c66854ae then
        for b36d339378, e943e44ab0 in ipairs(a3939b) do
            local e2ed3ad8cf, a52e7d = pcall(function()
                return game:HttpGet(e943e44ab0, true)
            end);
            if e2ed3ad8cf and type(a52e7d) == "string" and # a52e7d > 20000 then
                local f040b, b2067 = pcall(function()
                    return loadstring(a52e7d)()
                end);
                if f040b and type(b2067) == "table" then
                    c66854ae, a99ae429e3 = true, b2067;
                    a560ac4 = e943e44ab0;
                    break
                end
            end
        end
    end;
    if not c66854ae or type(a99ae429e3) ~= "table" then
        e7bac730.__NFMERGED = false;
        ddfb66d0("界面库加载失败，检查网络后重新执行");
        return
    end;
    local ba3d2;
    local ed9929 = {a7e82, c0bf81:WaitForChild("PlayerGui")};
    pcall(function()
        if type(gethui) == "function" then
            local db895ab9d1 = gethui();
            if typeof(db895ab9d1) == "Instance" and db895ab9d1 ~= a7e82 and db895ab9d1 ~= c0bf81:WaitForChild("PlayerGui") then
                table.insert(ed9929, db895ab9d1)
            end
        end
    end);
    local def95a = {};
    for cc7ef1b7e9, d15fac in ipairs(ed9929) do
        table.insert(def95a, cd013(d15fac))
    end;
    local e609e247c, d886c6974 = pcall(function() ba3d2 = a99ae429e3:CreateWindow({Title = c5cb55210e, Icon = "zap", IconTransparency = 0.5, IconThemed = true,
        Author = c1861705, Folder = "NF", Size = UDim2.fromOffset(660, 480), Transparent = true, Theme = "Dark", User = {Enabled = false, Callback = function()
        end, Anonymous = false}, SideBarWidth = 200, ScrollBarEnabled = true, Background =(af6f2b6 ~= "" and af6f2b6) or c830e[math.random(1, # c830e)],
            BackgroundImageTransparency =(function()
            local c46c4c = workspace.CurrentCamera;
            local c6d4e78f11 = c46c4c and c46c4c.ViewportSize and c46c4c.ViewportSize.X or 1920;
            if c6d4e78f11 > 0 and c6d4e78f11 < 900 then
                return 0.94
            end;
            return 0.72
        end)()})
    end);
    if not e609e247c or not ba3d2 then
        e7bac730.__NFMERGED = false;
        pcall(function()
            if dc7e2e30 then
                dc7e2e30:Destroy()
            end
        end);
        ddfb66d0("窗口创建失败: " .. tostring(d886c6974));
        return
    end;
    pcall(function()
        if dc7e2e30 then
            dc7e2e30:Destroy()
        end;
        dc7e2e30 = nil
    end);
    local b616e = {};
    for a4f3a3b86c, fc608da0f in ipairs(ed9929) do
        for c821830a5, c9379a9 in ipairs(a4710(fc608da0f, def95a[a4f3a3b86c])) do
            table.insert(b616e, c9379a9)
        end
    end;
    if typeof(ba3d2) == "Instance" then
        table.insert(b616e, ba3d2)
    end;
    for e94ad52, c4d7f8eba2 in ipairs(b616e) do
        a29720a1(c4d7f8eba2)
    end;
    local e91e4bec, edf97 = pcall(function() f1b2b5(ba3d2, a99ae429e3)
    end);
    if not e91e4bec then
        ddfb66d0("主功能加载异常: " .. tostring(edf97), 8)
    end;
    pcall(function() d042cd77(ba3d2, a99ae429e3)
    end);
    if eba03b2197 then
        pcall(function() b974c26(ba3d2, a99ae429e3)
        end);
        pcall(function() InstallSATab(ba3d2, a99ae429e3)
        end)
    end;
    pcall(function() InstallGameKit(ba3d2, a99ae429e3)
    end);
    if f22874 then
        pcall(function() InstallWantedTab(ba3d2, a99ae429e3)
        end)
    end;
    ;
    ddfb66d0(caa96 or "NF 已就绪");
    task.spawn(function()
        if type(dac3f43a6) == "table" and # dac3f43a6 > 0 then
            task.wait(1.2);
            for ed0ab00, b862b in ipairs(dac3f43a6) do
                pcall(function() ddfb66d0("本定制专属功能：" .. tostring(b862b), 6)
                end);
                task.wait(0.9)
            end
        end
    end);
    task.spawn(function() pcall(function()
            local a54ac = nfnGet("https://xiaodaili.top/nfapi/api/v1/update");
            local d9bce89a = game:GetService("HttpService"):JSONDecode(a54ac);
            if not(d9bce89a and d9bce89a.ver and d9bce89a.items) then
                return
            end;
            local a3ea015eca = "";
            if type(isfile) == "function" and isfile("NF/ver.txt") then
                pcall(function() a3ea015eca = tostring(readfile("NF/ver.txt"))
                end)
            end;
            if a3ea015eca == tostring(d9bce89a.ver) then
                return
            end;
            local f33343919 = {};
            for c2f841 = 1, math.min(# d9bce89a.items, 8) do
                f33343919[# f33343919 + 1] = c2f841 .. ". " .. tostring(d9bce89a.items[c2f841])
            end;
            ddfb66d0("NF 本次更新内容：" .. table.concat(f33343919, "   "), 14);
            if type(writefile) == "function" then
                pcall(function() writefile("NF/ver.txt", tostring(d9bce89a.ver))
                end)
            end
        end)
    end);
    if e7bac730.__NF_XA_AUTO then
        task.defer(function()
            local d15e6e1685 = e7bac730.__NF_XA_LAUNCH;
            if type(d15e6e1685) == "function" then
                d15e6e1685()
            end
        end)
    end
end;
task.spawn(function() e670cd7af3()
end);
task.spawn(function() task.wait(5);
    pcall(function()
        if a86ed and a86ed.loop and c895ab().__NFMERGED and not c895ab().__NFHUB then
            c895ab().__NFHUB = true;
            a86ed.loop()
        end
    end)
end)
