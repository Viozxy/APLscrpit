--[[
    REDMAGIC // ARCEUS X v1.1
    APL-style mobile UI template | single design
    UI only: no game remotes, automation, or exploit actions.
]]

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
if not player then return end

local guiParent
if typeof(gethui) == "function" then
    local ok, result = pcall(gethui)
    if ok and result then guiParent = result end
end
guiParent = guiParent or player:WaitForChild("PlayerGui")

local old = guiParent:FindFirstChild("RM_APL_V11")
if old then old:Destroy() end

local C = {
    bg = Color3.fromRGB(10, 11, 15),
    panel = Color3.fromRGB(17, 19, 25),
    panel2 = Color3.fromRGB(25, 27, 35),
    panel3 = Color3.fromRGB(34, 36, 45),
    red = Color3.fromRGB(239, 42, 62),
    red2 = Color3.fromRGB(255, 83, 98),
    white = Color3.fromRGB(245, 246, 250),
    muted = Color3.fromRGB(139, 143, 155),
    green = Color3.fromRGB(80, 210, 145)
}
-- Numeric RGB values are assigned explicitly for compatibility.
C.red = Color3.fromRGB(239, 42, 62)
C.red2 = Color3.fromRGB(255, 83, 98)

local function create(className, props, parent)
    local obj = Instance.new(className)
    for k, v in pairs(props or {}) do obj[k] = v end
    obj.Parent = parent
    return obj
end

local function corner(parent, radius)
    create("UICorner", {CornerRadius = UDim.new(0, radius or 10)}, parent)
end

local function stroke(parent, color, thickness, transparency)
    return create("UIStroke", {
        Color = color or C.panel3,
        Thickness = thickness or 1,
        Transparency = transparency or 0
    }, parent)
end

local function tween(obj, props, duration)
    TweenService:Create(obj, TweenInfo.new(duration or 0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), props):Play()
end

local gui = create("ScreenGui", {
    Name = "RM_APL_V11",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling
}, guiParent)

local scale = create("UIScale", {Scale = 1}, gui)

local main = create("Frame", {
    Name = "Main",
    Size = UDim2.fromOffset(520, 340),
    Position = UDim2.new(0.5, -260, 0.5, -170),
    BackgroundColor3 = C.bg,
    BorderSizePixel = 0,
    ClipsDescendants = true
}, gui)
corner(main, 16)
stroke(main, C.red, 1.4, 0.25)

-- Accent strip
create("Frame", {
    Size = UDim2.new(1, 0, 0, 3),
    BackgroundColor3 = C.red,
    BorderSizePixel = 0
}, main)

local header = create("Frame", {
    Size = UDim2.new(1, 0, 0, 62),
    Position = UDim2.fromOffset(0, 3),
    BackgroundColor3 = C.panel,
    BorderSizePixel = 0
}, main)

local brandMark = create("Frame", {
    Size = UDim2.fromOffset(38, 38),
    Position = UDim2.fromOffset(16, 11),
    BackgroundColor3 = C.red,
    BorderSizePixel = 0
}, header)
corner(brandMark, 11)
create("TextLabel", {
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    Text = "R",
    TextColor3 = C.white,
    Font = Enum.Font.GothamBlack,
    TextSize = 24
}, brandMark)

create("TextLabel", {
    Position = UDim2.fromOffset(64, 10),
    Size = UDim2.new(1, -160, 0, 24),
    BackgroundTransparency = 1,
    Text = "REDMAGIC  /  APL HUB",
    TextColor3 = C.white,
    Font = Enum.Font.GothamBold,
    TextSize = 16,
    TextXAlignment = Enum.TextXAlignment.Left
}, header)

create("TextLabel", {
    Position = UDim2.fromOffset(65, 34),
    Size = UDim2.new(1, -170, 0, 17),
    BackgroundTransparency = 1,
    Text = "ARCEUS X EDITION  •  v1.1",
    TextColor3 = C.muted,
    Font = Enum.Font.GothamMedium,
    TextSize = 9,
    TextXAlignment = Enum.TextXAlignment.Left
}, header)

local function topButton(text, x, color)
    local b = create("TextButton", {
        Size = UDim2.fromOffset(30, 30),
        Position = UDim2.new(1, x, 0, 16),
        BackgroundColor3 = color,
        Text = text,
        TextColor3 = C.white,
        Font = Enum.Font.GothamBold,
        TextSize = 17,
        AutoButtonColor = false,
        BorderSizePixel = 0
    }, header)
    corner(b, 9)
    return b
end

local minBtn = topButton("–", -76, C.panel2)
local closeBtn = topButton("×", -39, C.red)

local body = create("Frame", {
    Position = UDim2.fromOffset(12, 76),
    Size = UDim2.new(1, -24, 1, -88),
    BackgroundTransparency = 1
}, main)

local nav = create("Frame", {
    Size = UDim2.new(0, 138, 1, 0),
    BackgroundColor3 = C.panel,
    BorderSizePixel = 0
}, body)
corner(nav, 12)

create("TextLabel", {
    Position = UDim2.fromOffset(14, 13),
    Size = UDim2.new(1, -25, 0, 18),
    BackgroundTransparency = 1,
    Text = "MAIN MENU",
    TextColor3 = C.muted,
    Font = Enum.Font.GothamBold,
    TextSize = 9,
    TextXAlignment = Enum.TextXAlignment.Left
}, nav)

local pageHost = create("Frame", {
    Position = UDim2.fromOffset(150, 0),
    Size = UDim2.new(1, -150, 1, 0),
    BackgroundColor3 = C.panel,
    BorderSizePixel = 0
}, body)
corner(pageHost, 12)

local pages, tabButtons = {}, {}
local function newPage(name)
    local p = create("Frame", {
        Name = name,
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Visible = false
    }, pageHost)
    pages[name] = p
    return p
end

local function text(parent, value, pos, size, color, font, textSize, align)
    return create("TextLabel", {
        Position = pos,
        Size = size,
        BackgroundTransparency = 1,
        Text = value,
        TextColor3 = color or C.white,
        Font = font or Enum.Font.Gotham,
        TextSize = textSize or 12,
        TextXAlignment = align or Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center
    }, parent)
end

local function card(parent, pos, size)
    local f = create("Frame", {
        Position = pos,
        Size = size,
        BackgroundColor3 = C.panel2,
        BorderSizePixel = 0
    }, parent)
    corner(f, 11)
    stroke(f, C.panel3, 1, 0.35)
    return f
end

local function actionButton(parent, label, pos, size, callback, primary)
    local b = create("TextButton", {
        Position = pos,
        Size = size,
        BackgroundColor3 = primary and C.red or C.panel3,
        BorderSizePixel = 0,
        Text = label,
        TextColor3 = C.white,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        AutoButtonColor = false
    }, parent)
    corner(b, 9)
    b.MouseEnter:Connect(function()
        tween(b, {BackgroundColor3 = primary and C.red2 or Color3.fromRGB(48, 51, 62)}, 0.12)
    end)
    b.MouseLeave:Connect(function()
        tween(b, {BackgroundColor3 = primary and C.red or C.panel3}, 0.12)
    end)
    b.MouseButton1Click:Connect(callback or function() end)
    return b
end

local home = newPage("Dashboard")
text(home, "DASHBOARD", UDim2.fromOffset(16, 13), UDim2.new(1, -32, 0, 23), C.red, Enum.Font.GothamBold, 14)
text(home, "Welcome back. Your interface is ready.", UDim2.fromOffset(16, 39), UDim2.new(1, -32, 0, 18), C.muted, nil, 10)

local statusCard = card(home, UDim2.fromOffset(14, 72), UDim2.new(1, -28, 0, 66))
text(statusCard, "HUB STATUS", UDim2.fromOffset(13, 9), UDim2.new(1, -26, 0, 16), C.muted, Enum.Font.GothamBold, 9)
local statusDot = create("Frame", {
    Position = UDim2.fromOffset(14, 34),
    Size = UDim2.fromOffset(8, 8),
    BackgroundColor3 = C.green,
    BorderSizePixel = 0
}, statusCard)
corner(statusDot, 8)
text(statusCard, "Interface loaded", UDim2.fromOffset(29, 28), UDim2.new(1, -40, 0, 20), C.white, Enum.Font.GothamSemibold, 12)

local infoCard = card(home, UDim2.fromOffset(14, 149), UDim2.new(1, -28, 0, 62))
text(infoCard, "DESIGN", UDim2.fromOffset(13, 8), UDim2.new(1, -26, 0, 15), C.muted, Enum.Font.GothamBold, 9)
text(infoCard, "Red / Black  •  Mobile layout  •  Touch drag", UDim2.fromOffset(13, 27), UDim2.new(1, -26, 0, 20), C.white, nil, 10)

local eventPage = newPage("Event")
text(eventPage, "EVENT SUMMON", UDim2.fromOffset(16, 13), UDim2.new(1, -32, 0, 23), C.red, Enum.Font.GothamBold, 14)
text(eventPage, "CURRENT BANNER", UDim2.fromOffset(16, 43), UDim2.new(1, -32, 0, 16), C.muted, Enum.Font.GothamBold, 9)

local eventCard = card(eventPage, UDim2.fromOffset(14, 67), UDim2.new(1, -28, 0, 112))
local eventIcon = create("Frame", {
    Position = UDim2.fromOffset(13, 17),
    Size = UDim2.fromOffset(54, 54),
    BackgroundColor3 = C.red,
    BorderSizePixel = 0
}, eventCard)
corner(eventIcon, 12)
text(eventIcon, "✦", UDim2.fromScale(0, 0), UDim2.fromScale(1, 1), C.white, Enum.Font.GothamBlack, 25, Enum.TextXAlignment.Center)
text(eventCard, "MASKS & REAPERS", UDim2.fromOffset(79, 15), UDim2.new(1, -92, 0, 22), C.white, Enum.Font.GothamBold, 12)
text(eventCard, "masksandreapers", UDim2.fromOffset(79, 39), UDim2.new(1, -92, 0, 17), C.muted, nil, 10)
local activeTag = create("Frame", {
    Position = UDim2.fromOffset(79, 66),
    Size = UDim2.fromOffset(58, 21),
    BackgroundColor3 = Color3.fromRGB(34, 76, 60),
    BorderSizePixel = 0
}, eventCard)
corner(activeTag, 7)
text(activeTag, "EVENT", UDim2.fromScale(0, 0), UDim2.fromScale(1, 1), C.green, Enum.Font.GothamBold, 9, Enum.TextXAlignment.Center)

local settingsCard = card(eventPage, UDim2.fromOffset(14, 190), UDim2.new(1, -28, 0, 54))
text(settingsCard, "ROLL SETTINGS", UDim2.fromOffset(13, 6), UDim2.new(1, -26, 0, 15), C.muted, Enum.Font.GothamBold, 9)
text(settingsCard, "Count  50", UDim2.fromOffset(13, 25), UDim2.new(0.48, 0, 0, 19), C.white, Enum.Font.GothamSemibold, 11)
text(settingsCard, "Mode  normal", UDim2.new(0.52, 0, 0, 25), UDim2.new(0.45, -8, 0, 19), C.white, Enum.Font.GothamSemibold, 11)

local settingsPage = newPage("Settings")
text(settingsPage, "SETTINGS", UDim2.fromOffset(16, 13), UDim2.new(1, -32, 0, 23), C.red, Enum.Font.GothamBold, 14)
local themeCard = card(settingsPage, UDim2.fromOffset(14, 55), UDim2.new(1, -28, 0, 62))
text(themeCard, "VISUAL THEME", UDim2.fromOffset(13, 8), UDim2.new(1, -26, 0, 16), C.white, Enum.Font.GothamBold, 11)
text(themeCard, "RedMagic dark interface", UDim2.fromOffset(13, 30), UDim2.new(1, -26, 0, 16), C.muted, nil, 10)

local about = newPage("About")
text(about, "ABOUT THIS UI", UDim2.fromOffset(16, 13), UDim2.new(1, -32, 0, 23), C.red, Enum.Font.GothamBold, 14)
local aboutCard = card(about, UDim2.fromOffset(14, 55), UDim2.new(1, -28, 0, 105))
text(aboutCard, "REDMAGIC  /  ARCEUS X v1.1", UDim2.fromOffset(13, 13), UDim2.new(1, -26, 0, 20), C.white, Enum.Font.GothamBold, 11)
text(aboutCard, "Free mobile UI template.", UDim2.fromOffset(13, 42), UDim2.new(1, -26, 0, 18), C.muted, nil, 10)
text(aboutCard, "Visual interface only.", UDim2.fromOffset(13, 64), UDim2.new(1, -26, 0, 18), C.muted, nil, 10)

local tabs = {
    {name = "Dashboard", icon = "⌂"},
    {name = "Event", icon = "✦"},
    {name = "Settings", icon = "⚙"},
    {name = "About", icon = "ⓘ"}
}

local function showPage(name)
    for pageName, page in pairs(pages) do
        page.Visible = pageName == name
    end
    for tabName, button in pairs(tabButtons) do
        local selected = tabName == name
        button.BackgroundColor3 = selected and Color3.fromRGB(65, 25, 34) or C.panel
        local bar = button:FindFirstChild("SelectBar")
        if bar then bar.Visible = selected end
    end
end

for i, tab in ipairs(tabs) do
    local b = create("TextButton", {
        Name = tab.name,
        Position = UDim2.fromOffset(8, 40 + (i - 1) * 43),
        Size = UDim2.new(1, -16, 0, 36),
        BackgroundColor3 = C.panel,
        BorderSizePixel = 0,
        Text = "",
        AutoButtonColor = false
    }, nav)
    corner(b, 9)
    local bar = create("Frame", {
        Name = "SelectBar",
        Position = UDim2.fromOffset(0, 7),
        Size = UDim2.fromOffset(3, 22),
        BackgroundColor3 = C.red,
        BorderSizePixel = 0,
        Visible = false
    }, b)
    corner(bar, 3)
    text(b, tab.icon, UDim2.fromOffset(11, 0), UDim2.fromOffset(22, 36), C.white, Enum.Font.GothamBold, 15, Enum.TextXAlignment.Center)
    text(b, tab.name, UDim2.fromOffset(39, 0), UDim2.new(1, -45, 1, 0), C.white, Enum.Font.GothamSemibold, 10)
    b.MouseButton1Click:Connect(function() showPage(tab.name) end)
    tabButtons[tab.name] = b
end

showPage("Dashboard")

-- Drag window using touch or mouse.
local dragging, dragStart, startPos, dragInput = false, nil, nil, nil
header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
header.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)
UIS.InputChanged:Connect(function(input)
    if dragging and input == dragInput then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

local minimized = false
minBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    body.Visible = not minimized
    main:TweenSize(minimized and UDim2.fromOffset(520, 66) or UDim2.fromOffset(520, 340), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.2, true)
    minBtn.Text = minimized and "+" or "–"
end)

local reopen = create("TextButton", {
    Name = "Reopen",
    Size = UDim2.fromOffset(126, 38),
    Position = UDim2.new(0, 16, 0.55, 0),
    BackgroundColor3 = C.red,
    Text = "REDMAGIC  /  OPEN",
    TextColor3 = C.white,
    Font = Enum.Font.GothamBold,
    TextSize = 10,
    BorderSizePixel = 0,
    Visible = false,
    AutoButtonColor = false
}, gui)
corner(reopen, 10)

closeBtn.MouseButton1Click:Connect(function()
    main.Visible = false
    reopen.Visible = true
end)
reopen.MouseButton1Click:Connect(function()
    main.Visible = true
    minimized = false
    body.Visible = true
    main.Size = UDim2.fromOffset(520, 340)
    minBtn.Text = "–"
    reopen.Visible = false
end)

-- Scale the panel to fit narrow phone screens.
local function fit()
    local camera = workspace.CurrentCamera
    if not camera then return end
    local v = camera.ViewportSize
    local factor = math.min(1, (v.X - 20) / 520, (v.Y - 30) / 340)
    scale.Scale = math.max(0.55, factor)
    main.Position = UDim2.new(0.5, -260, 0.5, -170)
end
fit()
if workspace.CurrentCamera then
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(fit)
end

print("[REDMAGIC] Arceus X v1.1 UI loaded")
