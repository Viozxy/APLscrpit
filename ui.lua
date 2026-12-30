--// HyperCodeX Hub | UI (Neon Purple)
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local pg = Players.LocalPlayer:WaitForChild("PlayerGui")
local guiParent = pg
if typeof(gethui) == "function" then
	local ok, res = pcall(gethui)
	if ok and res then guiParent = res end
end

for _, parent in ipairs({guiParent, pg}) do
	for _, name in ipairs({"RM_APL_V11", "DentinySummon", "HyperCodeX_GUI", "HyperCodeX_Loading"}) do
		local old = parent:FindFirstChild(name)
		if old then old:Destroy() end
	end
end

local C = {
	bg = Color3.fromRGB(10, 7, 18), panel = Color3.fromRGB(19, 14, 31),
	panel2 = Color3.fromRGB(29, 21, 45), panel3 = Color3.fromRGB(43, 31, 65),
	accent = Color3.fromRGB(170, 95, 255), accent2 = Color3.fromRGB(111, 65, 220),
	white = Color3.fromRGB(248, 244, 255), muted = Color3.fromRGB(160, 148, 180),
}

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
	create("UIStroke", {Color = color, Thickness = 1.2, Transparency = transparency}, o)
end
local function frame(parent, pos, size, color, radius)
	local f = create("Frame", {Position = pos, Size = size, BackgroundColor3 = color, BorderSizePixel = 0}, parent)
	if radius then corner(f, radius) end
	return f
end
local function text(parent, value, pos, size, color, textSize, center)
	return create("TextLabel", {
		Position = pos, Size = size, BackgroundTransparency = 1, Text = value,
		TextColor3 = color, Font = Enum.Font.GothamBold, TextSize = textSize,
		TextXAlignment = center and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left,
	}, parent)
end
local function textButton(parent, label, pos, size, color, textSize)
	local b = create("TextButton", {
		Position = pos, Size = size, BackgroundColor3 = color, BorderSizePixel = 0,
		Text = label, TextColor3 = C.white, Font = Enum.Font.GothamBold,
		TextSize = textSize, AutoButtonColor = false,
	}, parent)
	corner(b, 9)
	return b
end
local O = UDim2.fromOffset

-- หน้าโหลด
local loading = create("ScreenGui", {Name = "HyperCodeX_Loading", IgnoreGuiInset = true, DisplayOrder = 10000}, guiParent)
local lbg = frame(loading, O(0, 0), UDim2.fromScale(1, 1), C.bg)
local lcard = frame(lbg, UDim2.new(0.5, -150, 0.5, -70), O(300, 140), C.panel, 16)
stroke(lcard, C.accent, 0.2)
text(lcard, "HYPERCODEX", O(0, 25), UDim2.new(1, 0, 0, 34), C.accent, 25, true)
text(lcard, "INITIALIZING HUB...", O(0, 62), UDim2.new(1, 0, 0, 20), C.muted, 10, true)
local barBG = frame(lcard, O(25, 105), UDim2.new(1, -50, 0, 6), C.panel3, 5)
local bar = frame(barBG, O(0, 0), UDim2.fromScale(0, 1), C.accent, 5)
TweenService:Create(bar, TweenInfo.new(1.2), {Size = UDim2.fromScale(1, 1)}):Play()
task.wait(1.4)
loading:Destroy()

-- หน้าต่างหลัก
local gui = create("ScreenGui", {
	Name = "HyperCodeX_GUI", ResetOnSpawn = false, IgnoreGuiInset = true,
	DisplayOrder = 999, ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, guiParent)
local scale = create("UIScale", {Scale = 1}, gui)
local main = frame(gui, UDim2.new(0.5, -260, 0.5, -170), O(520, 340), C.bg, 16)
main.ClipsDescendants = true
stroke(main, C.accent, 0.2)

local header = frame(main, O(0, 0), UDim2.new(1, 0, 0, 65), C.panel)
frame(header, O(0, 0), UDim2.new(1, 0, 0, 3), C.accent)
local mark = frame(header, O(16, 14), O(38, 38), C.accent2, 11)
text(mark, "H", O(0, 0), UDim2.fromScale(1, 1), C.white, 24, true)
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
local scard = frame(summon, O(14, 168), UDim2.new(1, -28, 0, 60), C.panel2, 11)
local status = text(scard, "● พร้อมใช้งาน", O(12, 0), UDim2.new(1, -24, 1, 0), C.muted, 11)
status.TextWrapped = true

local farm = newPage("Farm", 2, "BOSS RUSH / RAID", "Raid เปิดได้ทีละอัน")
local rushBtn = toggle(farm, "Boss Rush : OFF", 68)
local raidBtn = toggle(farm, "Krampus : OFF", 116)
local owlBtn = toggle(farm, "Raid Owl : OFF", 164)

local about = newPage("About", 3, "ABOUT", "HyperCodeX Hub v2.1")
text(about, "ปุ่ม × = ซ่อนหน้าต่าง (สคริปต์ยังทำงาน)", O(16, 75), O(320, 20), C.muted, 10)
text(about, "ปุ่ม – = ย่อหน้าต่าง", O(16, 100), O(320, 20), C.muted, 10)
showPage("Summon")

-- ลากหน้าต่าง
local dragging, dragStart, startPos = false, nil, nil
header.InputBegan:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging, dragStart, startPos = true, i.Position, main.Position
		i.Changed:Connect(function()
			if i.UserInputState == Enum.UserInputState.End then dragging = false end
		end)
	end
end)
UIS.InputChanged:Connect(function(i)
	if dragging and (i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseMovement) then
		local d = (i.Position - dragStart) / scale.Scale
		main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
	end
end)

-- ย่อ / ซ่อน
local minimized = false
minBtn.Activated:Connect(function()
	minimized = not minimized
	body.Visible = not minimized
	main.Size = minimized and O(520, 65) or O(520, 340)
	minBtn.Text = minimized and "+" or "–"
end)
local reopen = textButton(gui, "HYPERCODEX / OPEN", UDim2.new(0, 16, 0.55, 0), O(140, 38), C.accent2, 10)
reopen.Visible = false
closeBtn.Activated:Connect(function() main.Visible, reopen.Visible = false, true end)
reopen.Activated:Connect(function() main.Visible, reopen.Visible = true, false end)

local camera = workspace.CurrentCamera
if camera then
	local v = camera.ViewportSize
	scale.Scale = math.max(0.55, math.min(1, (v.X - 20) / 520, (v.Y - 30) / 340))
end

return {
	gui = gui, status = status, paint = paint,
	eventBtn = eventBtn, normalBtn = normalBtn,
	rushBtn = rushBtn, raidBtn = raidBtn, owlBtn = owlBtn,
}
