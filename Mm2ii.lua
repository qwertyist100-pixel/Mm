--[[
    MM2 | By Fantom | KEY SYSTEM + ESP + AIMBOT
    ФИНАЛЬНАЯ РАБОЧАЯ ВЕРСИЯ
--]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Camera = workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer

-- ==================== 100 КЛЮЧЕЙ ====================
local keys = {}
for i = 1, 100 do
    local n = string.format("%03d", i)
    keys[#keys + 1] = "FANTOM-MM2-" .. n
end

-- ==================== KEY GUI ====================
local keyGui = Instance.new("ScreenGui")
keyGui.Parent = game.CoreGui

local keyFrame = Instance.new("Frame")
keyFrame.Size = UDim2.new(0, 280, 0, 170)
keyFrame.Position = UDim2.new(0.5, -140, 0.5, -85)
keyFrame.BackgroundColor3 = Color3.fromRGB(15, 5, 5)
keyFrame.BorderSizePixel = 0
keyFrame.Parent = keyGui
Instance.new("UICorner", keyFrame).CornerRadius = UDim.new(0, 10)
local ks = Instance.new("UIStroke", keyFrame)
ks.Color = Color3.fromRGB(255, 0, 0)
ks.Thickness = 2

local keyTitle = Instance.new("TextLabel")
keyTitle.Size = UDim2.new(1, 0, 0, 35)
keyTitle.BackgroundColor3 = Color3.fromRGB(25, 5, 5)
keyTitle.Text = "KEY SYSTEM | By Fantom"
keyTitle.TextColor3 = Color3.fromRGB(255, 50, 50)
keyTitle.Font = Enum.Font.GothamBold
keyTitle.TextSize = 13
keyTitle.BorderSizePixel = 0
keyTitle.Parent = keyFrame

local keyBox = Instance.new("TextBox")
keyBox.Size = UDim2.new(1, -30, 0, 35)
keyBox.Position = UDim2.new(0, 15, 0, 45)
keyBox.PlaceholderText = "Введи ключ..."
keyBox.Text = ""
keyBox.BackgroundColor3 = Color3.fromRGB(25, 8, 8)
keyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
keyBox.Font = Enum.Font.Gotham
keyBox.TextSize = 13
keyBox.BorderSizePixel = 0
keyBox.Parent = keyFrame
Instance.new("UICorner", keyBox).CornerRadius = UDim.new(0, 6)
Instance.new("UIStroke", keyBox).Color = Color3.fromRGB(200, 0, 0)
keyBox.UIStroke.Thickness = 1

local keyStatus = Instance.new("TextLabel")
keyStatus.Size = UDim2.new(1, 0, 0, 18)
keyStatus.Position = UDim2.new(0, 0, 0, 85)
keyStatus.Text = ""
keyStatus.TextColor3 = Color3.fromRGB(255, 150, 150)
keyStatus.BackgroundTransparency = 1
keyStatus.Font = Enum.Font.Gotham
keyStatus.TextSize = 10
keyStatus.Parent = keyFrame

local keyBtn = Instance.new("TextButton")
keyBtn.Size = UDim2.new(1, -30, 0, 35)
keyBtn.Position = UDim2.new(0, 15, 0, 108)
keyBtn.Text = "АКТИВИРОВАТЬ"
keyBtn.BackgroundColor3 = Color3.fromRGB(180, 10, 10)
keyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
keyBtn.Font = Enum.Font.GothamBold
keyBtn.TextSize = 13
keyBtn.BorderSizePixel = 0
keyBtn.Parent = keyFrame
Instance.new("UICorner", keyBtn).CornerRadius = UDim.new(0, 6)
Instance.new("UIStroke", keyBtn).Color = Color3.fromRGB(255, 60, 60)
keyBtn.UIStroke.Thickness = 1

-- ==================== ПЕРЕТАСКИВАНИЕ ====================
local function makeDrag(gui)
    local d, s, p = false, nil, nil
    gui.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
            d = true
            s = i.Position
            p = gui.Position
        end
    end)
    gui.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
            d = false
        end
    end)
    gui.InputChanged:Connect(function(i)
        if d and (i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseMovement) then
            local delta = i.Position - s
            gui.Position = UDim2.new(p.X.Scale, p.X.Offset + delta.X, p.Y.Scale, p.Y.Offset + delta.Y)
        end
    end)
end

-- ==================== ЗАПУСК ЧИТА ====================
keyBtn.MouseButton1Click:Connect(function()
    local ok = false
    for _, k in ipairs(keys) do
        if keyBox.Text == k then
            ok = true
            break
        end
    end
    if ok then
        keyStatus.Text = "Верно! Грузим..."
        keyStatus.TextColor3 = Color3.fromRGB(0, 255, 0)
        wait(0.3)
        keyGui:Destroy()

        -- Главный GUI
        local sg = Instance.new("ScreenGui")
        sg.Parent = game.CoreGui

        -- КРУГЛАЯ КНОПКА
        local openBtn = Instance.new("TextButton")
        openBtn.Size = UDim2.new(0, 58, 0, 58)
        openBtn.Position = UDim2.new(0.5, -29, 0.5, -29)
        openBtn.Text = "🔪"
        openBtn.TextSize = 28
        openBtn.BackgroundColor3 = Color3.fromRGB(20, 5, 5)
        openBtn.TextColor3 = Color3.fromRGB(255, 0, 0)
        openBtn.BorderSizePixel = 0
        openBtn.ZIndex = 100
        openBtn.Visible = false
        openBtn.Parent = sg
        Instance.new("UICorner", openBtn).CornerRadius = UDim.new(1, 0)
        Instance.new("UIStroke", openBtn).Color = Color3.fromRGB(255, 0, 0)
        openBtn.UIStroke.Thickness = 3
        makeDrag(openBtn)

        -- МЕНЮ
        local menu = Instance.new("Frame")
        menu.Size = UDim2.new(0, 310, 0, 370)
        menu.Position = UDim2.new(0.5, -155, 0.5, -185)
        menu.BackgroundColor3 = Color3.fromRGB(15, 5, 5)
        menu.BorderSizePixel = 0
        menu.Visible = true
        menu.ZIndex = 50
        menu.Parent = sg
        Instance.new("UICorner", menu).CornerRadius = UDim.new(0, 12)
        Instance.new("UIStroke", menu).Color = Color3.fromRGB(200, 0, 0)
        menu.UIStroke.Thickness = 3
        makeDrag(menu)

        -- ШАПКА
        local hdr = Instance.new("Frame")
        hdr.Size = UDim2.new(1, 0, 0, 42)
        hdr.BackgroundColor3 = Color3.fromRGB(25, 5, 5)
        hdr.BorderSizePixel = 0
        hdr.Parent = menu
        Instance.new("UICorner", hdr).CornerRadius = UDim.new(0, 12)

        local tt = Instance.new("TextLabel")
        tt.Size = UDim2.new(1, 0, 1, 0)
        tt.Text = "🔪 MM2 | By Fantom"
        tt.TextColor3 = Color3.fromRGB(255, 50, 50)
        tt.Font = Enum.Font.GothamBold
        tt.TextSize = 15
        tt.BackgroundTransparency = 1
        tt.Parent = hdr

        local ln = Instance.new("Frame")
        ln.Size = UDim2.new(1, 0, 0, 2)
        ln.Position = UDim2.new(0, 0, 0, 42)
        ln.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
        ln.BorderSizePixel = 0
        ln.Parent = menu

        -- ESP
        local el = Instance.new("TextLabel")
        el.Size = UDim2.new(1, -16, 0, 20)
        el.Position = UDim2.new(0, 8, 0, 50)
        el.Text = "👁️ ESP"
        el.TextColor3 = Color3.fromRGB(255, 150, 150)
        el.Font = Enum.Font.GothamBold
        el.TextSize = 12
        el.TextXAlignment = Enum.TextXAlignment.Left
        el.BackgroundTransparency = 1
        el.Parent = menu

        local ESP = {m = true, s = true, i = true, su = true}

        local function makeBtn(txt, y, set)
            local b = Instance.new("TextButton")
            b.Size = UDim2.new(1, -16, 0, 33)
            b.Position = UDim2.new(0, 8, 0, y)
            b.Text = txt
            b.BackgroundColor3 = Color3.fromRGB(30, 10, 10)
            b.TextColor3 = Color3.fromRGB(255, 255, 255)
            b.Font = Enum.Font.GothamBold
            b.TextSize = 12
            b.BorderSizePixel = 0
            b.Parent = menu
            Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
            local bs = Instance.new("UIStroke", b)
            bs.Color = Color3.fromRGB(0, 255, 0)
            bs.Thickness = 1.5
            b.MouseButton1Click:Connect(function()
                ESP[set] = not ESP[set]
                if ESP[set] then
                    bs.Color = Color3.fromRGB(0, 255, 0)
                    b.TextColor3 = Color3.fromRGB(255, 255, 255)
                else
                    bs.Color = Color3.fromRGB(180, 0, 0)
                    b.TextColor3 = Color3.fromRGB(255, 100, 100)
                end
            end)
        end

        makeBtn("🔴 Murderer", 75, "m")
        makeBtn("🔵 Sheriff", 113, "s")
        makeBtn("🟢 Innocent", 151, "i")
        makeBtn("🟠 Suspicious", 189, "su")

        -- AIMBOT
        local al = Instance.new("TextLabel")
        al.Size = UDim2.new(1, -16, 0, 20)
        al.Position = UDim2.new(0, 8, 0, 230)
        al.Text = "🎯 AIMBOT"
        al.TextColor3 = Color3.fromRGB(255, 150, 150)
        al.Font = Enum.Font.GothamBold
        al.TextSize = 12
        al.TextXAlignment = Enum.TextXAlignment.Left
        al.BackgroundTransparency = 1
        al.Parent = menu

        local aimOn = false
        local ab = Instance.new("TextButton")
        ab.Size = UDim2.new(1, -16, 0, 38)
        ab.Position = UDim2.new(0, 8, 0, 253)
        ab.Text = "Aimbot: ВЫКЛ"
        ab.BackgroundColor3 = Color3.fromRGB(30, 10, 10)
        ab.TextColor3 = Color3.fromRGB(255, 255, 255)
        ab.Font = Enum.Font.GothamBold
        ab.TextSize = 13
        ab.BorderSizePixel = 0
        ab.Parent = menu
        Instance.new("UICorner", ab).CornerRadius = UDim.new(0, 8)
        local abs_ = Instance.new("UIStroke", ab)
        abs_.Color = Color3.fromRGB(180, 0, 0)
        abs_.Thickness = 1.5
        ab.MouseButton1Click:Connect(function()
            aimOn = not aimOn
            if aimOn then
                ab.Text = "Aimbot: ВКЛ"
                ab.TextColor3 = Color3.fromRGB(0, 255, 0)
                abs_.Color = Color3.fromRGB(0, 255, 0)
            else
                ab.Text = "Aimbot: ВЫКЛ"
                ab.TextColor3 = Color3.fromRGB(255, 255, 255)
                abs_.Color = Color3.fromRGB(180, 0, 0)
            end
        end)

        -- СКРЫТЬ
        local hb = Instance.new("TextButton")
        hb.Size = UDim2.new(1, -16, 0, 35)
        hb.Position = UDim2.new(0, 8, 0, 298)
        hb.Text = "СКРЫТЬ МЕНЮ"
        hb.BackgroundColor3 = Color3.fromRGB(200, 10, 10)
        hb.TextColor3 = Color3.fromRGB(255, 255, 255)
        hb.Font = Enum.Font.GothamBold
        hb.TextSize = 12
        hb.BorderSizePixel = 0
        hb.Parent = menu
        Instance.new("UICorner", hb).CornerRadius = UDim.new(0, 8)
        Instance.new("UIStroke", hb).Color = Color3.fromRGB(255, 50, 50)
        hb.UIStroke.Thickness = 1.5

        hb.MouseButton1Click:Connect(function()
            menu.Visible = false
            openBtn.Visible = true
        end)

        openBtn.MouseButton1Click:Connect(function()
            menu.Visible = true
            openBtn.Visible = false
        end)

        -- ===== ESP ЛОГИКА =====
        local function getRole(plr)
            local char = plr.Character
            if not char then return "Unknown" end
            for _, t in ipairs(char:GetChildren()) do
                if t:IsA("Tool") then
                    local n = t.Name:lower()
                    if n:find("knife") or n:find("godly") or n:find("ancient") or n:find("legendary") or n:find("seer") or n:find("fang") or n:find("blade") or n:find("bone") or n:find("saw") or n:find("edge") then return "Murderer" end
                    if n:find("gun") or n:find("sheriff") or n:find("pistol") or n:find("luger") or n:find("revolver") then return "Sheriff" end
                end
            end
            local bp = plr:FindFirstChild("Backpack")
            if bp then
                for _, t in ipairs(bp:GetChildren()) do
                    if t:IsA("Tool") then
                        local n = t.Name:lower()
                        if n:find("knife") or n:find("godly") or n:find("ancient") or n:find("legendary") or n:find("seer") or n:find("fang") or n:find("blade") then return "Murderer" end
                        if n:find("gun") or n:find("sheriff") or n:find("pistol") or n:find("luger") then return "Sheriff" end
                    end
                end
            end
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum and hum.WalkSpeed >= 19 then return "PossibleMurderer" end
            return "Innocent"
        end

        local highlights = {}
        local function updESP()
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr == LocalPlayer then continue end
                local char = plr.Character
                if not char or not char:FindFirstChild("HumanoidRootPart") then
                    if highlights[plr] then pcall(function() highlights[plr]:Destroy() end); highlights[plr] = nil end
                    continue
                end
                if not highlights[plr] then
                    local h = Instance.new("Highlight")
                    h.Adornee = char
                    h.FillTransparency = 0.5
                    h.OutlineTransparency = 0
                    h.Parent = char
                    highlights[plr] = h
                end
                local role = getRole(plr)
                local h = highlights[plr]
                if h then
                    if role == "Murderer" then
                        h.FillColor = Color3.fromRGB(255, 0, 0); h.OutlineColor = Color3.fromRGB(255, 50, 50); h.Enabled = ESP.m
                    elseif role == "Sheriff" then
                        h.FillColor = Color3.fromRGB(0, 80, 255); h.OutlineColor = Color3.fromRGB(50, 120, 255); h.Enabled = ESP.s
                    elseif role == "PossibleMurderer" then
                        h.FillColor = Color3.fromRGB(255, 140, 0); h.OutlineColor = Color3.fromRGB(255, 180, 50); h.Enabled = ESP.su
                    else
                        h.FillColor = Color3.fromRGB(0, 200, 0); h.OutlineColor = Color3.fromRGB(50, 255, 50); h.Enabled = ESP.i
                    end
                end
            end
        end

        -- AIMBOT LOOP
        RunService.RenderStepped:Connect(function()
            if not aimOn then return end
            local cl, cd = nil, 300
            local ct = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr == LocalPlayer then continue end
                local char = plr.Character
                if char and char:FindFirstChild("Head") then
                    local role = getRole(plr)
                    if role == "Murderer" or role == "PossibleMurderer" then
                        local pos, onScreen = Camera:WorldToViewportPoint(char.Head.Position)
                        if onScreen then
                            local dist = (Vector2.new(pos.X, pos.Y) - ct).Magnitude
                            if dist < cd then cd = dist; cl = char.Head end
                        end
                    end
                end
            end
            if cl then
                local pos = Camera:WorldToViewportPoint(cl.Position)
                local delta = Vector2.new(pos.X, pos.Y) - ct
                mousemoverel(delta.X * 0.3, delta.Y * 0.3)
            end
        end)

        -- ESP LOOP
        RunService.Heartbeat:Connect(updESP)

        -- ОЧИСТКА
        Players.PlayerRemoving:Connect(function(plr)
            if highlights[plr] then pcall(function() highlights[plr]:Destroy() end); highlights[plr] = nil end
        end)

    else
        keyStatus.Text = "Неверный ключ!"
        keyStatus.TextColor3 = Color3.fromRGB(255, 0, 0)
    end
end)
