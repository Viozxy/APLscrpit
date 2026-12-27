if not game:IsLoaded() then game.Loaded:Wait() end

local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local Http = game:GetService("HttpService")
local pg = Players.LocalPlayer:WaitForChild("PlayerGui")
local Remotes = RS:WaitForChild("Remotes")
local Roll = Remotes:WaitForChild("Roll")
local Rush = Remotes:WaitForChild("Rush")
local Raid = Remotes:WaitForChild("Raid")

local RUSH_ARGS = {"start", "bijuu"}
local DELAY = 0.05
local RUSH_TIME = 10 * 60  -- ถ้าตีครบ 10 ตัวนานกว่านี้ ให้เพิ่ม
local COOLDOWN = 60 * 60 + 10
local RECHECK = 5 * 60
local RAID_EVERY = 30
local FILE = "Dentiny_APL.json"

local state = {banner = "", rush = false, raid = false, nextRush = 0}
pcall(function()
	for k, v in pairs(Http:JSONDecode(readfile(FILE))) do state[k] = v end
end)
local function save()
	pcall(function() writefile(FILE, Http:JSONEncode(state)) end)
end

local old = pg:FindFirstChild("DentinySummon")
if old then old:Destroy() end

local UIS = game:GetService("UserInputService")

local gui = Instance.new("ScreenGui")
gui.Name = "DentinySummon"
gui.ResetOnSpawn = false
gui.DisplayOrder = 999
gui.Parent = pg

local T = {
	Bg = Color3.fromRGB(10, 11, 15),
	Panel = Color3.fromRGB(19, 21, 27),
	Panel2 = Color3.fromRGB(29, 31, 39),
	Red = Color3.fromRGB(255, 48, 62),
	White = Color3.fromRGB(245, 246, 250),
	Muted = Color3.fromRGB(145, 150, 162),
}
local OFF, ON = T.Panel2, T.Red

local function make(class, parent, props)
	local o = Instance.new(class)
	for k, v in pairs(props) do o[k] = v end
	o.Parent = parent
	return o
end

local function round(o, r)
	make("UICorner", o, {CornerRadius = UDim.new(0, r or 8)})
	return o
end

local function stroke(o, transparency)
	make("UIStroke", o, {Color = T.Red, Thickness = 1, Transparency = transparency or 0.2})
end

local function button(parent, text, y)
	local b = make("TextButton", parent, {
		Size = UDim2.new(1, -24, 0, 38), Position = UDim2.new(0, 12, 0, y),
		BackgroundColor3 = OFF, TextColor3 = T.White, AutoButtonColor = false,
		Font = Enum.Font.GothamBold, TextSize = 13, Text = text
	})
	round(b, 10)
	stroke(b, 0.7)
	return b
end

local function paint(btn, name, on)
	btn.Text = name .. (on and " : ON" or " : OFF")
	btn.BackgroundColor3 = on and ON or OFF
end

local main = make("Frame", gui, {
	Size = UDim2.fromOffset(260, 284), Position = UDim2.new(0, 20, 0.12, 0),
	BackgroundColor3 = T.Bg, BorderSizePixel = 0
})
round(main, 14)
stroke(main, 0.2)

local uiScale = make("UIScale", main, {Scale = 1})
pcall(function()
	local v = workspace.CurrentCamera.ViewportSize
	uiScale.Scale = math.min(1, (v.X - 24) / 260, (v.Y - 40) / 284)
end)

-- แถบบน
local topbar = make("Frame", main, {
	Size = UDim2.new(1, 0, 0, 50), BackgroundColor3 = T.Panel, BorderSizePixel = 0
})
round(topbar, 14)
make("Frame", topbar, {
	Size = UDim2.new(1, 0, 0, 14), Position = UDim2.new(0, 0, 1, -14),
	BackgroundColor3 = T.Panel, BorderSizePixel = 0
})
make("Frame", topbar, {
	Size = UDim2.fromOffset(4, 30), Position = UDim2.fromOffset(12, 10),
	BackgroundColor3 = T.Red, BorderSizePixel = 0
})
make("TextLabel", topbar, {
	Size = UDim2.fromOffset(140, 22), Position = UDim2.fromOffset(24, 5),
	BackgroundTransparency = 1, Text = "DENTINY APL", TextColor3 = T.White,
	Font = Enum.Font.GothamBlack, TextSize = 16, TextXAlignment = Enum.TextXAlignment.Left
})
make("TextLabel", topbar, {
	Size = UDim2.fromOffset(150, 14), Position = UDim2.fromOffset(24, 28),
	BackgroundTransparency = 1, Text = "ANIME PIXEL LEGENDS", TextColor3 = T.Muted,
	Font = Enum.Font.GothamBold, TextSize = 9, TextXAlignment = Enum.TextXAlignment.Left
})

local minBtn = make("TextButton", topbar, {
	Size = UDim2.fromOffset(28, 28), Position = UDim2.new(1, -72, 0, 11),
	BackgroundColor3 = T.Panel2, TextColor3 = T.White, AutoButtonColor = false,
	Font = Enum.Font.GothamBold, TextSize = 16, Text = "—"
})
round(minBtn, 8)
local closeBtn = make("TextButton", topbar, {
	Size = UDim2.fromOffset(28, 28), Position = UDim2.new(1, -38, 0, 11),
	BackgroundColor3 = T.Red, TextColor3 = T.White, AutoButtonColor = false,
	Font = Enum.Font.GothamBold, TextSize = 18, Text = "×"
})
round(closeBtn, 8)

-- ลากที่แถบบน
local dragging, dragStart, startPos
topbar.InputBegan:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging, dragStart, startPos = true, i.Position, main.Position
	end
end)
UIS.InputChanged:Connect(function(i)
	if dragging and (i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseMovement) then
		local d = (i.Position - dragStart) / uiScale.Scale
		main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
	end
end)
UIS.InputEnded:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = false
	end
end)

local eventBtn = button(main, "ตู้อีเว้นท์ : OFF", 62)
local normalBtn = button(main, "ตู้ธรรมดา : OFF", 108)
local rushBtn = button(main, "Boss Rush : OFF", 154)
local raidBtn = button(main, "Krampus : OFF", 200)
local status = make("TextLabel", main, {
	Size = UDim2.new(1, -24, 0, 26), Position = UDim2.new(0, 12, 0, 248),
	BackgroundTransparency = 1, TextColor3 = T.Muted,
	Font = Enum.Font.Gotham, TextSize = 12, Text = "● พร้อมใช้งาน"
})

local openBtn = button(gui, "DENTINY", 0)
openBtn.Size = UDim2.fromOffset(90, 34)
openBtn.Position = UDim2.new(0, 20, 0.12, 0)
openBtn.BackgroundColor3 = T.Red
openBtn.Visible = false

minBtn.Activated:Connect(function() main.Visible, openBtn.Visible = false, true end)
openBtn.Activated:Connect(function() main.Visible, openBtn.Visible = true, false end)
closeBtn.Activated:Connect(function() gui:Destroy() end) -- ปิด = หยุดสคริปต์ทั้งหมด

-- Auto Summon
local banners = {
	event = {btn = eventBtn, name = "ตู้อีเว้นท์", call = function()
		return Roll:InvokeServer(50, "queenshounds", nil, nil, "normal")
	end},
	normal = {btn = normalBtn, name = "ตู้ธรรมดา", call = function()
		return Roll:InvokeServer(50, nil, nil, nil, "normal")
	end},
}
local session, count = 0, 0

local function startBanner(key)
	session += 1
	local my = session
	state.banner = key
	save()
	for k, b in pairs(banners) do paint(b.btn, b.name, key == k) end
	if not banners[key] then return end

	task.spawn(function()
		while session == my and gui.Parent do
			local ok, err = pcall(banners[key].call)
			if ok then
				count += 1
				status.Text = "● ส่งคำสั่งสุ่มแล้ว " .. count .. " ครั้ง"
				task.wait(DELAY)
			else
				status.Text = "● Error (ดู F9)"
				warn(err)
				task.wait(1)
			end
		end
	end)
end
eventBtn.Activated:Connect(function()
	startBanner(state.banner == "event" and "" or "event")
end)
normalBtn.Activated:Connect(function()
	startBanner(state.banner == "normal" and "" or "normal")
end)

-- Boss Rush / Krampus
local rushUntil = 0
local lastContinue, lastRaid, lastStart = 0, -math.huge, -math.huge

local function send(remote, ...)
	local ok, res = pcall(remote.InvokeServer, remote, ...)
	if ok and type(res) == "table" then
		print("[Auto]", remote.Name, ..., res.ok, res.msg)
		return res.ok == true
	end
	print("[Auto]", remote.Name, ..., ok, res)
	return false
end

local function shown(o)
	while o and o ~= pg do
		if o:IsA("GuiObject") and not o.Visible then return false end
		if o:IsA("ScreenGui") and not o.Enabled then return false end
		o = o.Parent
	end
	return true
end

local function gearFull()
	for _, o in ipairs(pg:GetDescendants()) do
		if o:IsA("TextLabel") and not o:IsDescendantOf(gui) and shown(o) then
			local t = o.Text:lower()
			local item = t:find("gear") or t:find("equipment") or t:find("inventory")
				or t:find("อุปกรณ์") or t:find("เกียร์")
			if item and (t:find("full") or t:find("เต็ม")) then return true end
		end
	end
	return false
end

local function paintModes()
	paint(rushBtn, "Boss Rush", state.rush)
	paint(raidBtn, "Krampus", state.raid)
end

local function leaveRush()
	send(Rush, "quit")
	task.wait(2)
	send(Rush, "leave")
	rushUntil = 0
	lastRaid = -math.huge
end

rushBtn.Activated:Connect(function()
	state.rush = not state.rush
	if not state.rush then
		state.nextRush = 0
	end
	paintModes()
	save()
end)

raidBtn.Activated:Connect(function()
	state.raid = not state.raid
	if state.raid then lastRaid = -math.huge end
	paintModes()
	save()
end)

task.spawn(function()
	while gui.Parent do
		-- หมดเวลา หรือปิดปุ่มระหว่างอยู่ใน Boss Rush
		if rushUntil > 0 and (os.clock() >= rushUntil or not state.rush) then
			leaveRush()
		end

		if state.rush and rushUntil == 0 and os.time() >= state.nextRush then
			send(Raid, "leave")
			task.wait(5)
			if state.rush and gui.Parent then
				if send(Rush, table.unpack(RUSH_ARGS)) then
					rushUntil = os.clock() + RUSH_TIME
					state.nextRush = os.time() + COOLDOWN
				else
					state.nextRush = os.time() + RECHECK
					lastRaid = -math.huge
				end
				save()
			end
		end

		if rushUntil > 0 then
			if os.clock() - lastContinue >= 3 then
				lastContinue = os.clock()
				send(Rush, "continue")
			end
		elseif state.raid then
			if os.clock() - lastRaid >= RAID_EVERY then
				lastRaid = os.clock()
				send(Raid, "soloWinter", 3, "krampus")
				task.wait(2)
				if state.raid and gui.Parent then send(Raid, "start") end
			end
			if state.raid and os.clock() - lastStart >= 10 and gearFull() then
				lastStart = os.clock()
				send(Raid, "start")
			end
		end

		if state.rush then
			local left = math.max(0, state.nextRush - os.time())
			rushBtn.Text = string.format("Boss Rush : ON %02d:%02d", left // 60, left % 60)
		end
		task.wait(1)
	end
end)

paintModes()
startBanner(state.banner)

-- Discord Webhook
local WEBHOOK = "ใส่ลิงก์ webhook ตรงนี้"
local RARE = {mythic = true, secret = true} -- เพิ่มระดับอื่นได้ (ตัวพิมพ์เล็ก)

local req = request or http_request or (syn and syn.request)
local function notify(text)
	if not req or not WEBHOOK:find("^https://") then return end
	task.spawn(function()
		pcall(req, {
			Url = WEBHOOK, Method = "POST",
			Headers = {["Content-Type"] = "application/json"},
			Body = Http:JSONEncode({content = text:sub(1, 1900)})
		})
	end)
end

-- แจ้งเข้า/ออก Boss Rush
local oldSend = send
send = function(remote, ...)
	local ok = oldSend(remote, ...)
	local action = ...
	if remote == Rush and action == "start" and ok then
		notify("⚔️ เข้า Boss Rush แล้ว")
	elseif remote == Rush and action == "quit" then
		notify("🏁 ออกจาก Boss Rush แล้ว")
	end
	return ok
end

-- แจ้งตัวหายากจากการสุ่ม
local pulls, printed = {}, false

local function scan(t, depth)
	if type(t) ~= "table" or depth > 5 then return end
	for _, v in pairs(t) do
		if type(v) == "string" and RARE[v:lower()] then
			local name = t.name or t.Name or t.unit or t.unitId or t.id or "?"
			table.insert(pulls, v .. " : " .. tostring(name))
			break
		end
	end
	for _, v in pairs(t) do scan(v, depth + 1) end
end

for _, b in pairs(banners) do
	local original = b.call
	b.call = function()
		local res = original()
		if not printed and type(res) == "table" then
			printed = true
			local ok, json = pcall(Http.JSONEncode, Http, res)
			print("[ROLL]", ok and json:sub(1, 900) or "แปลงไม่ได้")
		end
		scan(res, 1)
		return res
	end
end

task.spawn(function()
	while gui.Parent do
		task.wait(5)
		if #pulls > 0 then
			notify("🎉 ได้ตัวหายาก " .. #pulls .. " ตัว\n" .. table.concat(pulls, "\n"))
			table.clear(pulls)
		end
	end
end)

notify("✅ Dentiny APL เริ่มทำงาน")
