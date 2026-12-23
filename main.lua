--// VIOZXY HUB | Key + Menu + Auto
if not game:IsLoaded() then game.Loaded:Wait() end

local WEBHOOK = "ใส่ลิงก์ webhook ตรงนี้"

local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local Http = game:GetService("HttpService")
local UIS = game:GetService("UserInputService")
local pg = Players.LocalPlayer:WaitForChild("PlayerGui")

local Theme = {
	Main = Color3.fromRGB(12, 9, 22),
	Panel = Color3.fromRGB(25, 17, 42),
	Accent = Color3.fromRGB(155, 55, 255),
	Text = Color3.fromRGB(245, 240, 255),
	Muted = Color3.fromRGB(155, 140, 180),
}

for _, name in ipairs({"ViozxyKey", "ViozxyHub", "DentinySummon"}) do
	local o = pg:FindFirstChild(name)
	if o then o:Destroy() end
end

local function make(class, parent, props)
	local o = Instance.new(class)
	for k, v in pairs(props) do o[k] = v end
	Instance.new("UICorner", o).CornerRadius = UDim.new(0, 9)
	o.Parent = parent
	return o
end

local function screen(name)
	local g = Instance.new("ScreenGui")
	g.Name, g.ResetOnSpawn, g.DisplayOrder = name, false, 999
	g.Parent = pg
	return g
end

local function draggable(handle, frame)
	local active, start, pos
	handle.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.Touch
		or i.UserInputType == Enum.UserInputType.MouseButton1 then
			active, start, pos = i, i.Position, frame.Position
		end
	end)
	UIS.InputChanged:Connect(function(i)
		if active and (i == active or i.UserInputType == Enum.UserInputType.MouseMovement) then
			local d = i.Position - start
			frame.Position = UDim2.new(pos.X.Scale, pos.X.Offset + d.X, pos.Y.Scale, pos.Y.Offset + d.Y)
		end
	end)
	UIS.InputEnded:Connect(function(i)
		if i == active then active = nil end
	end)
end

--================ KEY SYSTEM ================
local KEY, KEYFILE = "VIOZXY2026", "Viozxy_Key.txt"
local ok, saved = pcall(function() return readfile(KEYFILE) end)

if not (ok and saved == KEY) then
	local keyGui = screen("ViozxyKey")
	local box = make("Frame", keyGui, {
		Size = UDim2.fromOffset(300, 190), Position = UDim2.new(0.5, -150, 0.5, -95),
		BackgroundColor3 = Theme.Main
	})
	local head = make("TextLabel", box, {
		Size = UDim2.new(1, 0, 0, 44), BackgroundColor3 = Theme.Panel,
		Text = "♛ VIOZXY HUB", TextColor3 = Theme.Text,
		Font = Enum.Font.GothamBlack, TextSize = 18
	})
	draggable(head, box)
	local x = make("TextButton", box, {
		Size = UDim2.fromOffset(30, 30), Position = UDim2.new(1, -37, 0, 7),
		BackgroundColor3 = Color3.fromRGB(90, 25, 55), Text = "×",
		TextColor3 = Theme.Text, TextSize = 20
	})
	local input = make("TextBox", box, {
		Size = UDim2.new(1, -30, 0, 40), Position = UDim2.fromOffset(15, 58),
		BackgroundColor3 = Theme.Panel, Text = "", PlaceholderText = "กรอก Key ของคุณ",
		TextColor3 = Theme.Text, TextSize = 14, ClearTextOnFocus = false
	})
	local verify = make("TextButton", box, {
		Size = UDim2.new(1, -30, 0, 38), Position = UDim2.fromOffset(15, 108),
		BackgroundColor3 = Theme.Accent, Text = "VERIFY KEY",
		TextColor3 = Theme.Text, Font = Enum.Font.GothamBold, TextSize = 14
	})
	local msg = make("TextLabel", box, {
		Size = UDim2.new(1, -30, 0, 24), Position = UDim2.fromOffset(15, 156),
		BackgroundTransparency = 1, Text = "รอใส่คีย์...",
		TextColor3 = Theme.Muted, TextSize = 12
	})

	local passed = false
	x.Activated:Connect(function() keyGui:Destroy() end)
	verify.Activated:Connect(function()
		if input.Text:gsub("%s+", ""):upper() == KEY then
			passed = true
			pcall(function() writefile(KEYFILE, KEY) end)
		else
			input.Text = ""
			msg.Text = "คีย์ไม่ถูกต้อง"
		end
	end)

	repeat task.wait(0.2) until passed or not keyGui.Parent
	if not passed then return end
	keyGui:Destroy()
end

--================ MENU ================
local OFF, ON = Theme.Panel, Theme.Accent
local RED, GREEN = Color3.fromRGB(200, 45, 60), Color3.fromRGB(35, 140, 85)
local gui = screen("ViozxyHub")

local main = make("Frame", gui, {
	Size = UDim2.fromOffset(330, 230), Position = UDim2.new(0, 20, 0.15, 0),
	BackgroundColor3 = Theme.Main
})
local title = make("TextLabel", main, {
	Size = UDim2.new(1, 0, 0, 40), BackgroundColor3 = Theme.Panel,
	Text = "✦ VIOZXY HUB", TextColor3 = Theme.Text,
	Font = Enum.Font.GothamBold, TextSize = 15
})
draggable(title, main)

local function button(parent, text, y)
	return make("TextButton", parent, {
		Size = UDim2.new(1, -16, 0, 36), Position = UDim2.new(0, 8, 0, y),
		BackgroundColor3 = OFF, TextColor3 = Theme.Text,
		Font = Enum.Font.GothamBold, TextSize = 13, Text = text
	})
end

local function paint(btn, name, on)
	btn.Text = name .. (on and " : ON" or " : OFF")
	btn.BackgroundColor3 = on and ON or OFF
end

local pages, tabs = {}, {}

local function openTab(name)
	for n, page in pairs(pages) do
		page.Visible = n == name
		tabs[n].button.BackgroundColor3 = n == name and tabs[n].color or OFF
	end
end

local function addTab(name, text, header, color, y)
	local tab = button(main, text, y)
	tab.Size = UDim2.fromOffset(100, 36)
	tab.TextSize = 12
	local page = make("Frame", main, {
		Size = UDim2.fromOffset(222, 150), Position = UDim2.fromOffset(108, 46),
		BackgroundTransparency = 1, Visible = false
	})
	make("TextLabel", page, {
		Size = UDim2.new(1, -16, 0, 28), Position = UDim2.fromOffset(8, 0),
		BackgroundColor3 = color, Text = header, TextColor3 = Theme.Text,
		Font = Enum.Font.GothamBold, TextSize = 12
	})
	pages[name], tabs[name] = page, {button = tab, color = color}
	tab.Activated:Connect(function() openTab(name) end)
	return page
end

local xmas = addTab("xmas", "🎄 Christmas", "🎅 Merry Christmas", RED, 46)
local boss = addTab("boss", "⚔️ Boss", "⚔️ Boss", Theme.Accent, 88)
local summon = addTab("summon", "🎁 Summon", "🎁 Summon", GREEN, 130)

local raidBtn = button(xmas, "Krampus : OFF", 36)
local rushBtn = button(boss, "Boss Rush : OFF", 36)
local eventBtn = button(summon, "ตู้อีเว้นท์ : OFF", 36)
local normalBtn = button(summon, "ตู้ธรรมดา : OFF", 80)

local status = make("TextLabel", main, {
	Size = UDim2.new(1, -16, 0, 26), Position = UDim2.new(0, 8, 1, -32),
	BackgroundTransparency = 1, TextColor3 = Theme.Muted,
	Font = Enum.Font.Gotham, TextSize = 12, Text = "พร้อมใช้งาน"
})

local minBtn = button(main, "—", 5)
minBtn.Size = UDim2.fromOffset(30, 30)
minBtn.Position = UDim2.new(1, -36, 0, 5)

local openBtn = button(gui, "เปิด", 0)
openBtn.Size = UDim2.fromOffset(60, 34)
openBtn.Position = UDim2.new(0, 20, 0.15, 0)
openBtn.Visible = false
minBtn.Activated:Connect(function() main.Visible, openBtn.Visible = false, true end)
openBtn.Activated:Connect(function() main.Visible, openBtn.Visible = true, false end)

openTab("xmas")

--================ AUTO ================
local Remotes = RS:WaitForChild("Remotes")
local Roll = Remotes:WaitForChild("Roll")
local Rush = Remotes:WaitForChild("Rush")
local Raid = Remotes:WaitForChild("Raid")

local RUSH_ARGS = {"start", "bijuu"}
local DELAY = 0.05
local RUSH_TIME = 10 * 60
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
				status.Text = "ส่งคำสั่งสุ่มแล้ว " .. count .. " ครั้ง"
				task.wait(DELAY)
			else
				status.Text = "Error (ดู F9)"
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

local rushUntil = 0
local lastContinue, lastRaid, lastStart = 0, -math.huge, -math.huge

--================ WEBHOOK ================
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

local function send(remote, ...)
	local ok, res = pcall(remote.InvokeServer, remote, ...)
	local success = false
	if ok and type(res) == "table" then
		print("[Auto]", remote.Name, ..., res.ok, res.msg)
		success = res.ok == true
	else
		print("[Auto]", remote.Name, ..., ok, res)
	end
	local action = ...
	if remote == Rush and action == "start" and success then
		notify("⚔️ เข้า Boss Rush แล้ว")
	elseif remote == Rush and action == "quit" then
		notify("🏁 ออกจาก Boss Rush แล้ว")
	end
	return success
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
	if not state.rush then state.nextRush = 0 end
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

--================ RARE PULLS ================
local RARE = {mythic = true, secret = true}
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
--================ HIDE GAME UI ================
local StarterGui = game:GetService("StarterGui")
local hiding = false
local core = {}

local hideBtn = button(main, "ซ่อน UI", 5)
hideBtn.Size = UDim2.fromOffset(70, 30)
hideBtn.Position = UDim2.fromOffset(5, 5)
hideBtn.TextSize = 11

local function hideAll()
	for _, o in ipairs(pg:GetChildren()) do
		-- เว้นเมนูของเรา และปุ่มเดินบนมือถือ
		if o:IsA("ScreenGui") and o ~= gui and o.Name ~= "TouchGui" and o.Enabled then
			hidden[o] = true
			o.Enabled = false
		end
	end
end

hideBtn.Activated:Connect(function()
	hiding = not hiding
	hideBtn.Text = hiding and "แสดง UI" or "ซ่อน UI"
	hideBtn.BackgroundColor3 = hiding and ON or OFF

	for _, name in ipairs({"Chat", "PlayerList", "Backpack", "Health", "EmotesMenu"}) do
		pcall(function()
			local kind = Enum.CoreGuiType[name]
			if hiding then
				core[kind] = StarterGui:GetCoreGuiEnabled(kind)
				StarterGui:SetCoreGuiEnabled(kind, false)
			elseif core[kind] then
				StarterGui:SetCoreGuiEnabled(kind, true)
			end
		end)
	end

	if hiding then
		task.spawn(function()
			while hiding and gui.Parent do
				hideAll()
				task.wait(1)
			end
		end)
	else
		for o in pairs(hidden) do
			if o.Parent then o.Enabled = true end
		end
		table.clear(hidden)
	end
end)
paintModes()
startBanner(state.banner)
notify("✅ Viozxy Hub เริ่มทำงาน")
