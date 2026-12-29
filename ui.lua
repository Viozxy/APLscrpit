--// HyperCodeX Hub | UI
--// Neon Purple Edition

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
if not player then return end

local pg = player:WaitForChild("PlayerGui")

local guiParent
if typeof(gethui) == "function" then
    local ok, result = pcall(gethui)
    if ok and result then
        guiParent = result
    end
end

guiParent = guiParent or pg

--// Remove old UI
for _, parent in ipairs({guiParent, pg}) do
    for _, name in ipairs({
        "RM_APL_V11",
        "DentinySummon",
        "HyperCodeX_GUI",
        "HyperCodeX_Loading"
    }) do
        local old = parent:FindFirstChild(name)
        if old then
            old:Destroy()
        end
    end
end

--// Theme
local C = {
    bg = Color3.fromRGB(10, 7, 18),
    panel = Color3.fromRGB(19, 14, 31),
    panel2 = Color3.fromRGB(29, 21, 45),
    panel3 = Color3.fromRGB(43, 31, 65),
    accent = Color3.fromRGB(170, 95, 255),
    accent2 = Color3.fromRGB(111, 65, 220),
    white = Color3.fromRGB(248, 244, 255),
    muted = Color3.fromRGB(160, 148, 180)
}

local function create(className, props, parent)
    local obj = Instance.new(className)

    for k, v in pairs(props or {}) do
        obj[k] = v
    end

    obj.Parent = parent
    return obj
end

local function corner(parent, radius)
    create("UICorner", {
        CornerRadius = UDim.new(0, radius or 10)
    }, parent)
end

local function stroke(parent, color, thickness, transparency)
    return create("UIStroke", {
        Color = color or C.panel3,
        Thickness = thickness or 1,
        Transparency = transparency or 0
    }, parent)
end

local function tween(obj, duration, properties)
    local t = TweenService:Create(
        obj,
        TweenInfo.new(
            duration,
            Enum.EasingStyle.Quart,
            Enum.EasingDirection.Out
        ),
        properties
    )

    t:Play()
    return t
end

--// Loading Screen
local loadingGui = create("ScreenGui", {
    Name = "HyperCodeX_Loading",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    DisplayOrder = 10000
}, guiParent)

local loadingBG = create("Frame", {
    Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = C.bg,
    BorderSizePixel = 0
}, loadingGui)

local loadingCard = create("Frame", {
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(300, 165),
    BackgroundColor3 = C.panel,
    BorderSizePixel = 0
}, loadingBG)

corner(loadingCard, 16)
stroke(loadingCard, C.accent, 1.5, 0.2)

local logo = create("TextLabel", {
    Position = UDim2.fromOffset(0, 22),
    Size = UDim2.new(1, 0, 0, 38),
    BackgroundTransparency = 1,
    Text = "HYPERCODEX",
    TextColor3 = C.accent,
    Font = Enum.Font.GothamBlack,
    TextSize = 25
}, loadingCard)

local loadingSub = create("TextLabel", {
    Position = UDim2.fromOffset(0, 62),
    Size = UDim2.new(1, 0, 0, 22),
    BackgroundTransparency = 1,
    Text = "INITIALIZING HUB...",
    TextColor3 = C.muted,
    Font = Enum.Font.GothamMedium,
    TextSize = 10
}, loadingCard)

local barBG = create("Frame", {
    Position = UDim2.fromOffset(25, 112),
    Size = UDim2.new(1, -50, 0, 6),
    BackgroundColor3 = C.panel3,
    BorderSizePixel = 0
}, loadingCard)

corner(barBG, 5)

local bar = create("Frame", {
    Size = UDim2.new(0, 0, 1, 0),
    BackgroundColor3 = C.accent,
    BorderSizePixel = 0
}, barBG)

corner(bar, 5)

tween(bar, 1.5, {
    Size = UDim2.fromScale(1, 1)
})

task.wait(1.6)

tween(loadingCard, 0.3, {
    BackgroundTransparency = 1
})

tween(loadingBG, 0.3, {
    BackgroundTransparency = 1
})

task.wait(0.35)
loadingGui:Destroy()

--// Main GUI
local gui = create("ScreenGui", {
    Name = "HyperCodeX_GUI",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    DisplayOrder = 999,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling
}, guiParent)

local scale = create("UIScale", {
    Scale = 1
}, gui)

local main = create("Frame", {
    Name = "Main",
    Size = UDim2.fromOffset(520, 340),
    Position = UDim2.new(0.5, -260, 0.5, -170),
    BackgroundColor3 = C.bg,
    BorderSizePixel = 0,
    ClipsDescendants = true
}, gui)

corner(main, 16)
stroke(main, C.accent, 1.5, 0.2)

--// Top accent
create("Frame", {
    Size = UDim2.new(1, 0, 0, 3),
    BackgroundColor3 = C.accent,
    BorderSizePixel = 0
}, main)

--// Header
local header = create("Frame", {
    Size = UDim2.new(1, 0, 0, 62),
    Position = UDim2.fromOffset(0, 3),
    BackgroundColor3 = C.panel,
    BorderSizePixel = 0
}, main)

local brandMark = create("Frame", {
    Size = UDim2.fromOffset(38, 38),
    Position = UDim2.fromOffset(16, 11),
    BackgroundColor3 = C.accent2,
    BorderSizePixel = 0
}, header)

corner(brandMark, 11)

create("TextLabel", {
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    Text = "H",
    TextColor3 = C.white,
    Font = Enum.Font.GothamBlack,
    TextSize = 24
}, brandMark)

create("TextLabel", {
    Position = UDim2.fromOffset(64, 10),
    Size = UDim2.new(1, -160, 0, 24),
    BackgroundTransparency = 1,
    Text = "HYPERCODEX HUB",
    TextColor3 = C.white,
    Font = Enum.Font.GothamBold,
    TextSize = 16,
    TextXAlignment = Enum.TextXAlignment.Left
}, header)

create("TextLabel", {
    Position = UDim2.fromOffset(65, 34),
    Size = UDim2.new(1, -170, 0, 17),
    BackgroundTransparency = 1,
    Text = "SCRIPT HUB  •  NEON PURPLE",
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
local closeBtn = topButton("×", -39, C.accent2)

--// Body
local body = create("Frame", {
    Position = UDim2.fromOffset(12, 76),
    Size = UDim2.new(1, -24, 1, -88),
    BackgroundTransparency = 1
}, main)

--// Navigation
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

local pages = {}
local tabButtons = {}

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

--// Toggle Buttons
local function toggle(parent, label, y)
    local b = create("TextButton", {
        Position = UDim2.fromOffset(14, y),
        Size = UDim2.new(1, -28, 0, 40),
        BackgroundColor3 = C.panel3,
        BorderSizePixel = 0,
        Text = label,
        TextColor3 = C.white,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        AutoButtonColor = false
    }, parent)

    corner(b, 10)
    stroke(b, C.accent, 1, 0.65)

    return b
end

local function paint(btn, name, on)
    btn.Text = name .. (on and " : ON" or " : OFF")
    btn.BackgroundColor3 = on and C.accent2 or C.panel3
end

--// Summon Page
local summon = newPage("Summon")

text(
    summon,
    "SUMMON",
    UDim2.fromOffset(16, 13),
    UDim2.new(1, -32, 0, 23),
    C.accent,
    Enum.Font.GothamBold,
    14
)

text(
    summon,
    "สุ่มตู้ครั้งละ 50 แบบรัว",
    UDim2.fromOffset(16, 39),
    UDim2.new(1, -32, 0, 18),
    C.muted,
    nil,
    10
)

local eventBtn = toggle(summon, "ตู้อีเว้นท์ : OFF", 68)
local normalBtn = toggle(summon, "ตู้ธรรมดา : OFF", 116)

local statusCard = card(
    summon,
    UDim2.fromOffset(14, 168),
    UDim2.new(1, -28, 0, 44)
)

local status = text(
    statusCard,
    "● พร้อมใช้งาน",
    UDim2.fromOffset(13, 0),
    UDim2.new(1, -26, 1, 0),
    C.muted,
    Enum.Font.GothamSemibold,
    11
)

--// Farm Page
local farm = newPage("Farm")

text(
    farm,
    "BOSS RUSH / KRAMPUS",
    UDim2.fromOffset(16, 13),
    UDim2.new(1, -32, 0, 23),
    C.accent,
    Enum.Font.GothamBold,
    14
)

text(
    farm,
    "ลง Boss Rush ระหว่างรอไปตี Krampus",
    UDim2.fromOffset(16, 39),
    UDim2.new(1, -32, 0, 18),
    C.muted,
    nil,
    10
)

local rushBtn = toggle(farm, "Boss Rush : OFF", 68)
local raidBtn = toggle(farm, "Krampus : OFF", 116)

local tipCard = card(
    farm,
    UDim2.fromOffset(14, 168),
    UDim2.new(1, -28, 0, 44)
)

local tip = text(
    tipCard,
    "เปิดทั้งสองปุ่ม สคริปต์จะสลับให้เอง",
    UDim2.fromOffset(13, 0),
    UDim2.new(1, -26, 1, 0),
    C.muted,
    nil,
    10
)

tip.TextWrapped = true

--// About Page
local about = newPage("About")

text(
    about,
    "ABOUT",
    UDim2.fromOffset(16, 13),
    UDim2.new(1, -32, 0, 23),
    C.accent,
    Enum.Font.GothamBold,
    14
)

local aboutCard = card(
    about,
    UDim2.fromOffset(14, 55),
    UDim2.new(1, -28, 0, 110)
)

text(
    aboutCard,
    "HYPERCODEX HUB",
    UDim2.fromOffset(13, 13),
    UDim2.new(1, -26, 0, 20),
    C.white,
    Enum.Font.GothamBold,
    12
)

text(
    aboutCard,
    "Version 2.0 | Neon Purple",
    UDim2.fromOffset(13, 38),
    UDim2.new(1, -26, 0, 18),
    C.accent,
    nil,
    10
)

text(
    aboutCard,
    "ปุ่ม × = ซ่อนหน้าต่าง",
    UDim2.fromOffset(13, 62),
    UDim2.new(1, -26, 0, 18),
    C.muted,
    nil,
    10
)

text(
    aboutCard,
    "ปุ่ม – = ย่อหน้าต่าง",
    UDim2.fromOffset(13, 83),
    UDim2.new(1, -26, 0, 18),
    C.muted,
    nil,
    10
)

--// Tabs
local tabs = {
    {name = "Summon", icon = "✦"},
    {name = "Farm", icon = "▶"},
    {name = "About", icon = "ⓘ"}
}

local function showPage(name)
    for pageName, page in pairs(pages) do
        page.Visible = pageName == name
    end

    for tabName, button in pairs(tabButtons) do
        local selected = tabName == name

        button.BackgroundColor3 =
            selected and Color3.fromRGB(65, 35, 95) or C.panel

        local bar = button:FindFirstChild("SelectBar")

        if bar then
            bar.Visible = selected
        end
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
        BackgroundColor3 = C.accent,
        BorderSizePixel = 0,
        Visible = false
    }, b)

    corner(bar, 3)

    text(
        b,
        tab.icon,
        UDim2.fromOffset(11, 0),
        UDim2.fromOffset(22, 36),
        C.white,
        Enum.Font.GothamBold,
        15,
        Enum.TextXAlignment.Center
    )

    text(
        b,
        tab.name,
        UDim2.fromOffset(39, 0),
        UDim2.new(1, -45, 1, 0),
        C.white,
        Enum.Font.GothamSemibold,
        10
    )

    b.MouseButton1Click:Connect(function()
        showPage(tab.name)
    end)

    tabButtons[tab.name] = b
end

showPage("Summon")

--// Drag Window
local dragging = false
local dragStart
local startPos
local dragInput

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        dragging = true
        dragStart = input.Position
        startPos = main.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

header.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch then

        dragInput = input
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and input == dragInput then
        local delta = input.Position - dragStart

        main.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

--// Minimize / Reopen
local minimized = false

minBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    body.Visible = not minimized

    main:TweenSize(
        minimized and UDim2.fromOffset(520, 66)
            or UDim2.fromOffset(520, 340),
        Enum.EasingDirection.Out,
        Enum.EasingStyle.Quart,
        0.2,
        true
    )

    minBtn.Text = minimized and "+" or "–"
end)

local reopen = create("TextButton", {
    Name = "Reopen",
    Size = UDim2.fromOffset(140, 38),
    Position = UDim2.new(0, 16, 0.55, 0),
    BackgroundColor3 = C.accent2,
    Text = "HYPERCODEX / OPEN",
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

--// Mobile Screen Fit
local function fit()
    local camera = workspace.CurrentCamera
    if not camera then return end

    local v = camera.ViewportSize

    local factor = math.min(
        1,
        (v.X - 20) / 520,
        (v.Y - 30) / 340
    )

    scale.Scale = math.max(0.55, factor)
    main.Position = UDim2.new(0.5, -260, 0.5, -170)
end

fit()

if workspace.CurrentCamera then
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(fit)
end

--// Return controls to main.lua
return {
    gui = gui,
    status = status,
    paint = paint,

    eventBtn = eventBtn,
    normalBtn = normalBtn,

    rushBtn = rushBtn,
    raidBtn = raidBtn
}
