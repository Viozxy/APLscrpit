if not game:IsLoaded() then game.Loaded:Wait() end

local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local Http = game:GetService("HttpService")
local pg = Players.LocalPlayer:WaitForChild("PlayerGui")

--// DENTINY APL KEY SYSTEM
do
	local validKeys = {
		["V7K9M2Q4XP"] = true,
		["A8N3W6R5TZ"] = true,
		["P4X9C2L7BK"] = true,
		["H6D2Y8F3MW"] = true,
		["Q9J5T1V7NA"] = true,
		["R3B8K4Z6UP"] = true,
		["M2W7P9C5DX"] = true,
		["T5F1N8Q3LA"] = true,
		["Z6K4R2H9VC"] = true,
		["B9Y3M7X5JE"] = true
	}
	local KEYFILE = "Dentiny_Key.txt"
	local authorized = false

	pcall(function()
		local saved = readfile(KEYFILE):gsub("%s+", ""):upper()
		if validKeys[saved] then authorized = true end
	end)

	if not authorized then
		local keyGui = Instance.new("ScreenGui")
		keyGui.Name = "DentinyKeySystem"
		keyGui.ResetOnSpawn = false
		keyGui.DisplayOrder = 10000
		keyGui.Parent = pg

		local frame = Instance.new("Frame")
		frame.Size = UDim2.fromOffset(280, 170)
		frame.Position = UDim2.new(0.5, -140, 0.5, -85)
		frame.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
		frame.Parent = keyGui
		Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)

		local title = Instance.new("TextLabel")
		title.Size = UDim2.new(1, 0, 0, 40)
		title.BackgroundTransparency = 1
		title.Text = "DENTINY APL - KEY SYSTEM"
		title.TextColor3 = Color3.new(1, 1, 1)
		title.Font = Enum.Font.GothamBold
		title.TextSize = 15
		title.Parent = frame

		local input = Instance.new("TextBox")
		input.Size = UDim2.new(1, -30, 0, 38)
		input.Position = UDim2.new(0, 15, 0, 52)
		input.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
		input.TextColor3 = Color3.new(1, 1, 1)
		input.PlaceholderText = "กรอก Key ของคุณ"
		input.PlaceholderColor3 = Color3.fromRGB(160, 160, 160)
		input.Font = Enum.Font.Gotham
		input.TextSize = 13
		input.ClearTextOnFocus = false
		input.Parent = frame
		Instance.new("UICorner", input).CornerRadius = UDim.new(0, 7)

		local verify = Instance.new("TextButton")
		verify.Size = UDim2.new(1, -30, 0, 35)
		verify.Position = UDim2.new(0, 15, 0, 100)
		verify.BackgroundColor3 = Color3.fromRGB(40, 140, 80)
		verify.Text = "VERIFY KEY"
		verify.TextColor3 = Color3.new(1, 1, 1)
		verify.Font = Enum.Font.GothamBold
		verify.TextSize = 13
		verify.Parent = frame
		Instance.new("UICorner", verify).CornerRadius = UDim.new(0, 7)

		local message = Instance.new("TextLabel")
		message.Size = UDim2.new(1, -20, 0, 22)
		message.Position = UDim2.new(0, 10, 1, -25)
		message.BackgroundTransparency = 1
		message.Text = "กรุณากรอก Key"
		message.TextColor3 = Color3.fromRGB(180, 180, 180)
		message.Font = Enum.Font.Gotham
		message.TextSize = 11
		message.Parent = frame

		verify.Activated:Connect(function()
			local key = input.Text:gsub("%s+", ""):upper()
			if validKeys[key] then
				authorized = true
				pcall(function() writefile(KEYFILE, key) end)
				message.Text = "KEY ACCEPTED!"
				message.TextColor3 = Color3.fromRGB(80, 220, 120)
			else
				message.Text = "INVALID KEY - ลองอีกครั้ง"
				message.TextColor3 = Color3.fromRGB(255, 80, 80)
				input.Text = ""
			end
		end)

		repeat task.wait() until authorized
		task.wait(0.5)
		keyGui:Destroy()
	end
end

--// MAIN SCRIPT STARTS BELOW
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

local gui = Instance.new("ScreenGui")
gui.Name = "DentinySummon"
gui.ResetOnSpawn = false
gui.DisplayOrder = 999
gui.Parent = pg

local OFF, ON = Color3.fromRGB(45, 45, 55), Color3.fromRGB(40, 140, 80)

local function make(class, parent, props)
	local o = Instance.new(class)
	for k, v in pairs(props) do o[k] = v end
	Instance.new("UICorner", o).CornerRadius = UDim.new(0, 8)
	o.Parent = parent
	return o
end

local function button(parent, text, y)
	return make("TextButton", parent, {
		Size = UDim2.new(1, -16, 0, 34), Position = UDim2.new(0, 8, 0, y),
		BackgroundColor3 = OFF, TextColor3 = Color3.new(1, 1, 1),
		Font = Enum.Font.GothamBold, TextSize = 13, Text = text
	})
end

local function paint(btn, name, on)
	btn.Text = name .. (on and " : ON" or " : OFF")
	btn.BackgroundColor3 = on and ON or OFF
end

local main = make("Frame", gui, {
	Size = UDim2.fromOffset(220, 238), Position = UDim2.new(0, 20, 0.15, 0),
	BackgroundColor3 = Color3.fromRGB(22, 22, 28), Active = true, Draggable = true
})
make("TextLabel", main, {
	Size = UDim2.new(1, -44, 0, 30), Position = UDim2.new(0, 8, 0, 4),
	BackgroundTransparency = 1, TextColor3 = Color3.new(1, 1, 1),
	Font = Enum.Font.GothamBold, TextSize = 14, Text = "Dentiny APL"
})

local minBtn = button(main, "-", 5)
minBtn.Size = UDim2.fromOffset(30, 28)
minBtn.Position = UDim2.new(1, -36, 0, 5)

local eventBtn = button(main, "ตู้อีเว้นท์ : OFF", 40)
local normalBtn = button(main, "ตู้ธรรมดา : OFF", 80)
local rushBtn = button(main, "Boss Rush : OFF", 120)
local raidBtn = button(main, "Krampus : OFF", 160)
local status = make("TextLabel", main, {
	Size = UDim2.new(1, -16, 0, 30), Position = UDim2.new(0, 8, 0, 200),
	BackgroundTransparency = 1, TextColor3 = Color3.fromRGB(180, 180, 180),
	Font = Enum.Font.Gotham, TextSize = 12, Text = "พร้อมใช้งาน"
})

local openBtn = button(gui, "เปิด", 0)
openBtn.Size = UDim2.fromOffset(60, 34)
openBtn.Position = UDim2.new(0, 20, 0.15, 0)
openBtn.Visible = false
minBtn.Activated:Connect(function() main.Visible, openBtn.Visible = false, true end)
openBtn.Activated:Connect(function() main.Visible, openBtn.Visible = true, false end)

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
