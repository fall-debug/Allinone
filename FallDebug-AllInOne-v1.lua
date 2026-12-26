--[[
    FALL-DEBUG // UNIVERSAL ALL-IN-ONE OP HUB (MOBILE OPTIMIZED)
    Features: Admin Movement, FE Fling/Troll, Anti-Fling/Void, Universal Auto-Farm, FPS Booster
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local VirtualUser = game:GetService("VirtualUser")
local TeleportService = game:GetService("TeleportService")
local Lighting = game:GetService("Lighting")
local CoreGui = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- Cleanup GUI lama kalau di-execute ulang
local oldGui = (gethui and gethui():FindFirstChild("FallDebugAIO")) or CoreGui:FindFirstChild("FallDebugAIO")
if oldGui then oldGui:Destroy() end

-- State Variables
local State = {
    Fly = false,
    FlySpeed = 60,
    Noclip = false,
    AntiFling = true,
    AntiVoid = true,
    AutoClick = false,
    AutoTouch = false,
    Desync = false,
    Flinging = false,
    ESP = false,
    LastSafePos = nil
}

-- Anti-AFK Otomatis Aktif
LocalPlayer.Idled:Connect(function()
    VirtualUser:CaptureController()
    VirtualUser:ClickButton2(Vector2.new())
end)

-- ==========================================
-- 1. DARK NEON UI SETUP (MOBILE FRIENDLY)
-- ==========================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "FallDebugAIO"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = (gethui and gethui()) or CoreGui

-- Floating Toggle Button
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.new(0, 48, 0, 48)
ToggleBtn.Position = UDim2.new(0, 15, 0.45, 0)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(15, 18, 25)
ToggleBtn.Text = "FD"
ToggleBtn.TextColor3 = Color3.fromRGB(0, 255, 170)
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.TextSize = 18
ToggleBtn.Active = true
ToggleBtn.Draggable = true
ToggleBtn.Parent = ScreenGui

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(1, 0)
ToggleCorner.Parent = ToggleBtn

local ToggleStroke = Instance.new("UIStroke")
ToggleStroke.Color = Color3.fromRGB(0, 255, 170)
ToggleStroke.Thickness = 2
ToggleStroke.Parent = ToggleBtn

-- Main Window
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 340, 0, 260)
MainFrame.Position = UDim2.new(0.5, -170, 0.5, -130)
MainFrame.BackgroundColor3 = Color3.fromRGB(12, 14, 20)
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 10)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(0, 255, 170)
MainStroke.Thickness = 1.5
MainStroke.Parent = MainFrame

ToggleBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

-- Header
local Header = Instance.new("TextLabel")
Header.Size = UDim2.new(1, -20, 0, 32)
Header.Position = UDim2.new(0, 10, 0, 4)
Header.BackgroundTransparency = 1
Header.Text = "FALL-DEBUG // ALL-IN-ONE OP"
Header.TextColor3 = Color3.fromRGB(0, 255, 170)
Header.Font = Enum.Font.GothamBold
Header.TextSize = 14
Header.TextXAlignment = Enum.TextXAlignment.Left
Header.Parent = MainFrame

-- Tab Bar
local TabBar = Instance.new("Frame")
TabBar.Size = UDim2.new(1, -20, 0, 28)
TabBar.Position = UDim2.new(0, 10, 0, 38)
TabBar.BackgroundColor3 = Color3.fromRGB(20, 24, 34)
TabBar.Parent = MainFrame

local TabCorner = Instance.new("UICorner")
TabCorner.CornerRadius = UDim.new(0, 6)
TabCorner.Parent = TabBar

local TabLayout = Instance.new("UIListLayout")
TabLayout.FillDirection = Enum.FillDirection.Horizontal
TabLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
TabLayout.VerticalAlignment = Enum.VerticalAlignment.Center
TabLayout.Padding = UDim.new(0, 4)
TabLayout.Parent = TabBar

-- Pages Container
local Pages = {}
local PageContainer = Instance.new("Frame")
PageContainer.Size = UDim2.new(1, -20, 1, -78)
PageContainer.Position = UDim2.new(0, 10, 0, 72)
PageContainer.BackgroundTransparency = 1
PageContainer.Parent = MainFrame

local function CreatePage(name)
    local scroll = Instance.new("ScrollingFrame")
    scroll.Size = UDim2.new(1, 0, 1, 0)
    scroll.BackgroundTransparency = 1
    scroll.ScrollBarThickness = 3
    scroll.ScrollBarImageColor3 = Color3.fromRGB(0, 255, 170)
    scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
    scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
    scroll.Visible = false
    scroll.Parent = PageContainer

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 6)
    layout.Parent = scroll

    local tabBtn = Instance.new("TextButton")
    tabBtn.Size = UDim2.new(0.235, 0, 0.85, 0)
    tabBtn.BackgroundColor3 = Color3.fromRGB(28, 33, 46)
    tabBtn.Text = name
    tabBtn.TextColor3 = Color3.fromRGB(200, 210, 225)
    tabBtn.Font = Enum.Font.GothamSemibold
    tabBtn.TextSize = 11
    tabBtn.Parent = TabBar

    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 5)
    btnCorner.Parent = tabBtn

    tabBtn.MouseButton1Click:Connect(function()
        for _, p in pairs(Pages) do
            p.scroll.Visible = false
            p.btn.BackgroundColor3 = Color3.fromRGB(28, 33, 46)
            p.btn.TextColor3 = Color3.fromRGB(200, 210, 225)
        end
        scroll.Visible = true
        tabBtn.BackgroundColor3 = Color3.fromRGB(0, 255, 170)
        tabBtn.TextColor3 = Color3.fromRGB(10, 12, 18)
    end)

    Pages[name] = {scroll = scroll, btn = tabBtn}
    return scroll
end

local PageAdmin = CreatePage("Admin")
local PageTroll = CreatePage("Troll/FE")
local PageProtect = CreatePage("Protect")
local PageFarm = CreatePage("Farm/FPS")

-- Buka Tab pertama secara default
Pages["Admin"].scroll.Visible = true
Pages["Admin"].btn.BackgroundColor3 = Color3.fromRGB(0, 255, 170)
Pages["Admin"].btn.TextColor3 = Color3.fromRGB(10, 12, 18)

-- UI Helper Functions
local function AddToggle(page, labelText, defaultState, callback)
    local active = defaultState
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -6, 0, 32)
    btn.BackgroundColor3 = Color3.fromRGB(22, 26, 36)
    btn.Text = "  " .. labelText .. (active and " [ON]" or " [OFF]")
    btn.TextColor3 = active and Color3.fromRGB(0, 255, 170) or Color3.fromRGB(220, 225, 235)
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 12
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.Parent = page

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = btn

    btn.MouseButton1Click:Connect(function()
        active = not active
        btn.Text = "  " .. labelText .. (active and " [ON]" or " [OFF]")
        btn.TextColor3 = active and Color3.fromRGB(0, 255, 170) or Color3.fromRGB(220, 225, 235)
        callback(active)
    end)
    return btn
end

local function AddButton(page, labelText, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -6, 0, 32)
    btn.BackgroundColor3 = Color3.fromRGB(25, 32, 45)
    btn.Text = "  > " .. labelText
    btn.TextColor3 = Color3.fromRGB(120, 210, 255)
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 12
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.Parent = page

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = btn

    btn.MouseButton1Click:Connect(callback)
    return btn
end

-- ==========================================
-- 2. LOGIC FITUR: ADMIN & MOVEMENT
-- ==========================================
local flyBV, flyBG
local function ToggleFly(enabled)
    State.Fly = enabled
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hrp or not hum then return end

    if enabled then
        hum.PlatformStand = true
        flyBV = Instance.new("BodyVelocity")
        flyBV.MaxForce = Vector3.new(9e9, 9e9, 9e9)
        flyBV.Velocity = Vector3.zero
        flyBV.Parent = hrp

        flyBG = Instance.new("BodyGyro")
        flyBG.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
        flyBG.P = 9e4
        flyBG.Parent = hrp
    else
        hum.PlatformStand = false
        if flyBV then flyBV:Destroy() flyBV = nil end
        if flyBG then flyBG:Destroy() flyBG = nil end
    end
end

AddToggle(PageAdmin, "Mobile Fly (Analog)", false, ToggleFly)
AddToggle(PageAdmin, "Noclip (Tembus Tembok)", false, function(v) State.Noclip = v end)
AddToggle(PageAdmin, "Speed Boost (WalkSpeed 65)", false, function(v)
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum.WalkSpeed = v and 65 or 16 end
end)
AddToggle(PageAdmin, "Super Jump (JumpPower 120)", false, function(v)
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum then
        hum.UseJumpPower = true
        hum.JumpPower = v and 120 or 50
    end
end)
AddToggle(PageAdmin, "Player ESP (Highlight)", false, function(v)
    State.ESP = v
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local hl = p.Character:FindFirstChild("FD_ESP")
            if v and not hl then
                hl = Instance.new("Highlight")
                hl.Name = "FD_ESP"
                hl.FillColor = Color3.fromRGB(0, 255, 170)
                hl.OutlineColor = Color3.fromRGB(255, 255, 255)
                hl.FillTransparency = 0.5
                hl.Parent = p.Character
            elseif not v and hl then
                hl:Destroy()
            end
        end
    end
end)
AddButton(PageAdmin, "Rejoin Server", function()
    TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
end)

-- ==========================================
-- 3. LOGIC FITUR: TROLL & FE
-- ==========================================
local TargetBox = Instance.new("TextBox")
TargetBox.Size = UDim2.new(1, -6, 0, 32)
TargetBox.BackgroundColor3 = Color3.fromRGB(18, 22, 30)
TargetBox.PlaceholderText = "Ketik nama target (contoh: Budi)..."
TargetBox.Text = ""
TargetBox.TextColor3 = Color3.fromRGB(255, 255, 255)
TargetBox.PlaceholderColor3 = Color3.fromRGB(130, 140, 160)
TargetBox.Font = Enum.Font.Gotham
TargetBox.TextSize = 12
TargetBox.Parent = PageTroll

local BoxCorner = Instance.new("UICorner")
BoxCorner.CornerRadius = UDim.new(0, 6)
BoxCorner.Parent = TargetBox

local function GetTargetPlayer()
    local query = TargetBox.Text:lower()
    if query == "" then return nil end
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and (p.Name:lower():find(query) or p.DisplayName:lower():find(query)) then
            return p
        end
    end
    return nil
end

AddButton(PageTroll, "Teleport ke Target", function()
    local target = GetTargetPlayer()
    local myHRP = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    local tHRP = target and target.Character and target.Character:FindFirstChild("HumanoidRootPart")
    if myHRP and tHRP then
        myHRP.CFrame = tHRP.CFrame * CFrame.new(0, 0, 3)
    end
end)

AddButton(PageTroll, "FE Fling Target (3 Detik)", function()
    local target = GetTargetPlayer()
    local myChar = LocalPlayer.Character
    local myHRP = myChar and myChar:FindFirstChild("HumanoidRootPart")
    local tHRP = target and target.Character and target.Character:FindFirstChild("HumanoidRootPart")
    if not (myHRP and tHRP) or State.Flinging then return end

    State.Flinging = true
    local oldPos = myHRP.CFrame
    local oldAntiFling = State.AntiFling
    State.AntiFling = false

    local bav = Instance.new("BodyAngularVelocity")
    bav.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
    bav.AngularVelocity = Vector3.new(0, 99999, 0)
    bav.P = math.huge
    bav.Parent = myHRP

    local startTime = tick()
    local conn
    conn = RunService.Heartbeat:Connect(function()
        if tick() - startTime > 3 or not tHRP or not tHRP.Parent then
            conn:Disconnect()
            bav:Destroy()
            myHRP.Velocity = Vector3.zero
            myHRP.RotVelocity = Vector3.zero
            myHRP.CFrame = oldPos
            State.AntiFling = oldAntiFling
            State.Flinging = false
            return
        end
        for _, part in ipairs(myChar:GetDescendants()) do
            if part:IsA("BasePart") then part.CanCollide = false end
        end
        myHRP.CFrame = tHRP.CFrame
    end)
end)

AddToggle(PageTroll, "FE Invisible Desync (Sembunyi)", false, function(v)
    State.Desync = v
end)

-- ==========================================
-- 4. LOGIC FITUR: PROTEKSI (ANTI-RUSUH)
-- ==========================================
AddToggle(PageProtect, "Anti-Fling (Kebal Tabrak)", true, function(v)
    State.AntiFling = v
end)

AddToggle(PageProtect, "Anti-Void (Anti Jatuh Map)", true, function(v)
    State.AntiVoid = v
end)

AddButton(PageProtect, "Reset Karakter Aman (Refresh)", function()
    local myHRP = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    local saved = myHRP and myHRP.CFrame
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum.Health = 0 end
    if saved then
        LocalPlayer.CharacterAdded:Once(function(newChar)
            local newHRP = newChar:WaitForChild("HumanoidRootPart", 5)
            if newHRP then task.wait(0.2) newHRP.CFrame = saved end
        end)
    end
end)

-- ==========================================
-- 5. LOGIC FITUR: AUTO-FARM & FPS BOOSTER
-- ==========================================
AddToggle(PageFarm, "Universal Auto-Click / Tap", false, function(v)
    State.AutoClick = v
    task.spawn(function()
        while State.AutoClick do
            VirtualUser:CaptureController()
            VirtualUser:ClickButton1(Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2))
            task.wait(0.08)
        end
    end)
end)

AddToggle(PageFarm, "Auto-Collect / Touch Parts", false, function(v)
    State.AutoTouch = v
    task.spawn(function()
        while State.AutoTouch do
            local myHRP = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            if myHRP and firetouchinterest then
                for _, obj in ipairs(workspace:GetDescendants()) do
                    if obj:IsA("TouchTransmitter") and obj.Parent and obj.Parent:IsA("BasePart") then
                        pcall(function()
                            firetouchinterest(myHRP, obj.Parent, 0)
                            firetouchinterest(myHRP, obj.Parent, 1)
                        end)
                    end
                end
            end
            task.wait(0.5)
        end
    end)
end)

AddButton(PageFarm, "FPS Booster Extreme (HP Adem)", function()
    Lighting.GlobalShadows = false
    Lighting.FogEnd = 9e9
    settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
    for _, v in ipairs(workspace:GetDescendants()) do
        if v:IsA("BasePart") then
            v.Material = Enum.Material.SmoothPlastic
            v.Reflectance = 0
        elseif v:IsA("Decal") or v:IsA("Texture") then
            v.Transparency = 1
        elseif v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Smoke") or v:IsA("Fire") then
            v.Enabled = false
        end
    end
end)

-- ==========================================
-- 6. CORE HEARTBEAT & STEPPED LOOPS
-- ==========================================
RunService.Stepped:Connect(function()
    local myChar = LocalPlayer.Character
    if not myChar then return end

    -- Noclip
    if State.Noclip then
        for _, part in ipairs(myChar:GetDescendants()) do
            if part:IsA("BasePart") and part.CanCollide then
                part.CanCollide = false
            end
        end
    end

    -- Anti-Fling (Disable collision & extreme velocity dari player lain)
    if State.AntiFling then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                for _, part in ipairs(p.Character:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                        if part.AssemblyLinearVelocity.Magnitude > 80 then
                            part.AssemblyLinearVelocity = Vector3.zero
                            part.AssemblyAngularVelocity = Vector3.zero
                        end
                    end
                end
            end
        end
    end
end)

RunService.Heartbeat:Connect(function()
    local myChar = LocalPlayer.Character
    local myHRP = myChar and myChar:FindFirstChild("HumanoidRootPart")
    local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
    if not (myHRP and myHum) then return end

    -- Mobile Fly Movement
    if State.Fly and flyBV and flyBG then
        flyBG.CFrame = Camera.CFrame
        local moveDir = myHum.MoveDirection
        if moveDir.Magnitude > 0 then
            flyBV.Velocity = (Camera.CFrame.LookVector * (Camera.CFrame.LookVector:Dot(moveDir) > 0 and 1 or 0) + moveDir) * State.FlySpeed
        else
            flyBV.Velocity = Vector3.zero
        end
    end

    -- Anti-Void Check
    if State.AntiVoid then
        if myHRP.Position.Y > workspace.FallenPartsDestroyHeight + 25 and myHum.FloorMaterial ~= Enum.Material.Air then
            State.LastSafePos = myHRP.CFrame
        elseif myHRP.Position.Y <= workspace.FallenPartsDestroyHeight + 15 and State.LastSafePos then
            myHRP.Velocity = Vector3.zero
            myHRP.CFrame = State.LastSafePos + Vector3.new(0, 5, 0)
        end
    end

    -- FE Invisible Desync
    if State.Desync then
        local realCFrame = myHRP.CFrame
        myHRP.CFrame = realCFrame * CFrame.new(0, -15, 0)
        RunService.RenderStepped:Wait()
        myHRP.CFrame = realCFrame
    end
end)
