--// HyperCodeX Hub | UI (Neon Purple)
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
if not player then return end
local pg = player:WaitForChild("PlayerGui")

local guiParent = pg
if typeof(gethui) == "function" then
    local ok, result = pcall(gethui)
    if ok and result then guiParent = result end
end

for _, parent in ipairs({guiParent, pg}) do
    for _, name in ipairs({"RM_APL_V11", "DentinySummon", "HyperCodeX_GUI", "HyperCodeX_Loading"}) do
        local old = parent:FindFirstChild(name)
        if old then old:Destroy() end
    end
end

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

local LOGO = ""
local logoOk, logoErr = pcall(function()
    writefile("HyperCodeX_logo.png", game:HttpGet("https://raw.githubusercontent.com/Viozxy/HyperCode.by_Viozxy/refs/heads/main/logo.png"))
    LOGO = (getcustomasset or getsynasset)("HyperCodeX_logo.png")
end)
if not logoOk then warn("[HyperCodeX] Logo:", logoErr) end

local O = UDim2.fromOffset
local center = Enum.TextXAlignment.Center

local function create(class, props, parent)
    local o = Instance.new(class)
    for k, v in pairs(props) do o[k] = v end
    o.Parent = parent
    return o
end
local function corner(o, r)
    create("UICorner", {CornerRadius = UDim.new(0, r or 10)}, o)
end
local function stroke(o, color, transparency)
    create("UIStroke", {Color = color, Thickness = 1.3, Transparency = transparency}, o)
end
local function frame(parent, pos, size, color, radius)
    local f = create("Frame", {Position = pos, Size = size, BackgroundColor3 = color, BorderSizePixel = 0}, parent)
    if radius then corner(f, radius) end
    return f
end
local function text(parent, value, pos, size, color, textSize, align)
    return create("TextLabel", {
        Position = pos, Size = size, BackgroundTransparency = 1, Text = value,
        TextColor3 = color, Font = Enum.Font.GothamBold, TextSize = textSize,
        TextXAlignment = align or Enum.TextXAlignment.Left
    }, parent)
end
local function textButton(parent, label, pos, size, color, textSize)
    local b = create("TextButton", {
        Position = pos, Size = size, BackgroundColor3 = color, BorderSizePixel = 0,
        Text = label, TextColor3 = C.white, Font = Enum.Font.GothamBold,
        TextSize = textSize, AutoButtonColor = false
    }, parent)
    corner(b, 9)
    return b
end

--// หน้าโหลด
local loading = create("ScreenGui", {Name = "HyperCodeX_Loading", IgnoreGuiInset = true, DisplayOrder = 10000}, guiParent)
local loadingBG = frame(loading, O(0, 0), UDim2.fromScale(1, 1), C.bg)
local loadingCard = frame(loadingBG, UDim2.new(0.5, -150, 0.5, -120), O(300, 240), Color3.new(0, 0, 0), 16)
stroke(loadingCard, C.accent, 0.2)
create("ImageLabel", {Position = O(70, 12), Size = O(160, 160), BackgroundTransparency = 1, Image = LOGO}, loadingCard)
text(loadingCard, "INITIALIZING HUB...", O(0, 182), UDim2.new(1, 0, 0, 22), C.muted, 10, center)
local barBG = frame(loadingCard, O(25, 214), UDim2.new(1, -50, 0, 6), C.panel3, 5)
local loadBar = frame(barBG, O(0, 0), UDim2.fromScale(0, 1), C.accent, 5)
TweenService:Create(loadBar, TweenInfo.new(1.5), {Size = UDim2.fromScale(1, 1)}):Play()
task.wait(1.6)
loading:Destroy()

--// หน้าต่างหลัก
local gui = create("ScreenGui", {
    Name = "HyperCodeX_GUI", ResetOnSpawn = false, IgnoreGuiInset = true,
    DisplayOrder = 999, ZIndexBehavior = Enum.ZIndexBehavior.Sibling
}, guiParent)
local scale = create("UIScale", {Scale = 1}, gui)

local main = frame(gui, UDim2.new(0.5, -260, 0.5, -170), O(520, 340), C.bg, 16)
main.Name = "Main"
main.ClipsDescendants = true
stroke(main, C.accent, 0.2)

local header = frame(main, O(0, 0), UDim2.new(1, 0, 0, 65), C.panel)
frame(header, O(0, 0), UDim2.new(1, 0, 0, 3), C.accent)
local mark = create("ImageLabel", {
    Position = O(10, 11), Size = O(46, 46), BackgroundColor3 = Color3.new(0, 0, 0),
    BorderSizePixel = 0, Image = LOGO
}, header)
corner(mark, 11)
text(header, "HYPERCODEX HUB", O(64, 13), O(300, 24), C.white, 16)
text(header, "SCRIPT HUB  •  NEON PURPLE", O(65, 37), O(300, 17), C.muted, 9)
local minBtn = textButton(header, "–", UDim2.new(1, -76, 0, 18), O(30, 30), C.panel2, 17)
local closeBtn = textButton(header, "×", UDim2.new(1, -39, 0, 18), O(30, 30), C.accent2, 17)

local body = frame(main, O(12, 76), UDim2.new(1, -24, 1, -88), C.bg)
body.BackgroundTransparency = 1
local nav = frame(body, O(0, 0), UDim2.new(0, 138, 1, 0), C.panel, 12)
text(nav, "MAIN MENU", O(14, 13), O(110, 18), C.muted, 9)
local host = frame(body, O(150, 0), UDim2.new(1, -150, 1, 0), C.panel, 12)

local pages, tabs = {}, {}
local function showPage(name)
    for n, p in pairs(pages) do p.Visible = n == name end
    for n, b in pairs(tabs) do b.BackgroundColor3 = n == name and C.accent2 or C.panel2 end
end
local function newPage(name, order, title, sub)
    local p = frame(host, O(0, 0), UDim2.fromScale(1, 1), C.panel)
    p.BackgroundTransparency = 1
    pages[name] = p
    text(p, title, O(16, 12), O(320, 23), C.accent, 14)
    text(p, sub, O(16, 38), O(320, 18), C.muted, 10)
    local b = textButton(nav, name, O(8, 40 + (order - 1) * 43), UDim2.new(1, -16, 0, 36), C.panel2, 11)
    b.Activated:Connect(function() showPage(name) end)
    tabs[name] = b
    return p
end
local function toggle(parent, label, y)
    local b = textButton(parent, label, O(14, y), UDim2.new(1, -28, 0, 40), C.panel3, 12)
    stroke(b, C.accent, 0.65)
    return b
end
local function paint(btn, name, on)
    btn.Text = name .. (on and " : ON" or " : OFF")
    btn.BackgroundColor3 = on and C.accent2 or C.panel3
end

local summon = newPage("Summon", 1, "SUMMON", "สุ่มตู้ครั้งละ 50")
local eventBtn = toggle(summon, "ตู้อีเว้นท์ : OFF", 68)
local normalBtn = toggle(summon, "ตู้ธรรมดา : OFF", 116)
local statusCard = frame(summon, O(14, 168), UDim2.new(1, -28, 0, 60), C.panel2, 11)
local status = text(statusCard, "● พร้อมใช้งาน", O(12, 0), UDim2.new(1, -24, 1, 0), C.muted, 11)
status.TextWrapped = true

local farm = newPage("Farm", 2, "BOSS RUSH / RAID", "Raid เปิดได้ทีละอัน")
local rushBtn = toggle(farm, "Boss Rush : OFF", 68)
local raidBtn = toggle(farm, "Krampus : OFF", 116)
local owlBtn = toggle(farm, "Raid Owl : OFF", 164)

local about = newPage("About", 3, "ABOUT", "HyperCodeX Hub v2.2")
text(about, "ปุ่ม × = ซ่อนหน้าต่าง", O(16, 75), O(320, 20), C.muted, 10)
text(about, "ปุ่มโลโก้ = เปิด/ปิด และลากได้", O(16, 100), O(320, 20), C.muted, 10)
showPage("Summon")

--// ตัวช่วยลาก (ใช้ทั้งหน้าต่างและโลโก้)
local function isPress(i)
    return i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1
end
local function draggable(handle, target)
    local pressed, start, origin = false, nil, nil
    local info = {moved = false}
    handle.InputBegan:Connect(function(i)
        if isPress(i) then
            pressed, start, origin, info.moved = true, i.Position, target.Position, false
        end
    end)
    UIS.InputChanged:Connect(function(i)
        if not pressed then return end
        if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseMovement then
            local d = i.Position - start
            if d.Magnitude > 8 then info.moved = true end
            if info.moved then
                d = d / scale.Scale
                target.Position = UDim2.new(origin.X.Scale, origin.X.Offset + d.X, origin.Y.Scale, origin.Y.Offset + d.Y)
            end
        end
    end)
    UIS.InputEnded:Connect(function(i)
        if isPress(i) then pressed = false end
    end)
    return info
end

draggable(header, main)

--// ปุ่มโลโก้ เปิด/ปิด
local logo = create("ImageButton", {
    Name = "LogoToggle", Size = O(64, 64), Position = UDim2.new(0, 16, 0.55, 0),
    BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0, Image = LOGO, ZIndex = 50
}, gui)
corner(logo, 14)
stroke(logo, C.accent, 0.2)
if LOGO == "" then
    local t = text(logo, "HX", O(0, 0), UDim2.fromScale(1, 1), C.accent, 22, center)
    t.ZIndex = 51
end

local logoDrag = draggable(logo, logo)
logo.Activated:Connect(function()
    if not logoDrag.moved then main.Visible = not main.Visible end
end)
closeBtn.Activated:Connect(function() main.Visible = false end)

--// ย่อหน้าต่าง
local minimized = false
minBtn.Activated:Connect(function()
    minimized = not minimized
    body.Visible = not minimized
    main.Size = minimized and O(520, 65) or O(520, 340)
    minBtn.Text = minimized and "+" or "–"
end)

local camera = workspace.CurrentCamera
if camera then
    local v = camera.ViewportSize
    scale.Scale = math.max(0.55, math.min(1, (v.X - 20) / 520, (v.Y - 30) / 340))
end

return {
    gui = gui, status = status, paint = paint,
    eventBtn = eventBtn, normalBtn = normalBtn,
    rushBtn = rushBtn, raidBtn = raidBtn, owlBtn = owlBtn
}
