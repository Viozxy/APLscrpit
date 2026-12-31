--// HyperCodeX Hub | Main
if not game:IsLoaded() then game.Loaded:Wait() end

local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local Http = game:GetService("HttpService")
local pg = Players.LocalPlayer:WaitForChild("PlayerGui")
local Remotes = RS:WaitForChild("Remotes")
local Roll = Remotes:WaitForChild("Roll")
local Rush = Remotes:WaitForChild("Rush")
local Raid = Remotes:WaitForChild("Raid")

local UI_URL = "https://raw.githubusercontent.com/Viozxy/HyperCode.by_Viozxy/refs/heads/main/ui.lua"
local WEBHOOK = "ใส่ลิงก์ webhook ตรงนี้"
local RARE = {mythic = true, secret = true}
local RUSH_ARGS = {"start", "bijuu"}
local KRAMPUS_ARGS = {"soloWinter", 3, "krampus"}
local OWL_ARGS = {"create", 3, "rb_owl"}
local DELAY = 0.05
local RUSH_TIME = 10 * 60
local COOLDOWN = 60 * 60 + 10
local RECHECK = 5 * 60
local RAID_EVERY = 30
local FILE = "HyperCodeX_Hub.json"

local state = {banner = "", rush = false, raid = false, owl = false, nextRush = 0}
pcall(function()
	for k, v in pairs(Http:JSONDecode(readfile(FILE))) do state[k] = v end
end)
local function save()
	pcall(function() writefile(FILE, Http:JSONEncode(state)) end)
end

local req = request or http_request or (syn and syn.request)
local function notify(message)
	if not req or not WEBHOOK:find("^https://") then return end
	task.spawn(function()
		pcall(req, {
			Url = WEBHOOK, Method = "POST",
			Headers = {["Content-Type"] = "application/json"},
			Body = Http:JSONEncode({content = message:sub(1, 1900)}),
		})
	end)
end

local UI = loadstring(game:HttpGet(UI_URL .. "?v=" .. os.time()))()
if not UI or not UI.owlBtn then
	warn("[HyperCodeX] ui.lua โหลดไม่ได้ หรือเป็นเวอร์ชันเก่า")
	return
end
local gui, status, paint = UI.gui, UI.status, UI.paint
local eventBtn, normalBtn = UI.eventBtn, UI.normalBtn
local rushBtn, raidBtn, owlBtn = UI.rushBtn, UI.raidBtn, UI.owlBtn

-- Auto Summon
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

local banners = {
	event = {btn = eventBtn, name = "ตู้อีเว้นท์", call = function()
		return Roll:InvokeServer(50, "masksandreapers", nil, nil, "normal")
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
			local ok, res = pcall(banners[key].call)
			if ok and type(res) == "table" and res.ok == false then
				status.Text = "● " .. tostring(res.msg)
				task.wait(2)
			elseif ok then
				if not printed and type(res) == "table" then
					printed = true
					local good, json = pcall(Http.JSONEncode, Http, res)
					print("[HyperCodeX ROLL]", good and json:sub(1, 900) or "แปลงไม่ได้")
				end
				scan(res, 1)
				count += 1
				status.Text = "● ส่งคำสั่งสุ่มแล้ว " .. count .. " ครั้ง"
				task.wait(DELAY)
			else
				status.Text = "● Error (ดู F9)"
				warn("[HyperCodeX]", res)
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

-- Boss Rush / Raid
local rushUntil, lastContinue = 0, 0
local lastRaid, lastStart, lastScan = -math.huge, -math.huge, 0
local activeRaid = nil

local function send(remote, ...)
	local action = ...
	local ok, res = pcall(remote.InvokeServer, remote, ...)
	local success = false
	if ok and type(res) == "table" then
		success = res.ok == true
		print("[HyperCodeX]", remote.Name, action, res.ok, res.msg)
	else
		print("[HyperCodeX]", remote.Name, action, ok, res)
	end
	if remote == Rush and action == "start" and success then
		notify("⚔️ HyperCodeX | เข้า Boss Rush แล้ว")
	elseif remote == Rush and action == "quit" then
		notify("🏁 HyperCodeX | ออกจาก Boss Rush แล้ว")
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
	paint(owlBtn, "Raid Owl", state.owl)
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
	if state.raid then
		state.owl = false
		lastRaid = -math.huge
	end
	paintModes()
	save()
end)
owlBtn.Activated:Connect(function()
	state.owl = not state.owl
	if state.owl then
		state.raid = false
		lastRaid = -math.huge
	end
	paintModes()
	save()
end)

paintModes()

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
		elseif state.raid or state.owl then
			local want = state.owl and "owl" or "krampus"
			if activeRaid and activeRaid ~= want then
				send(Raid, "leave")
				task.wait(2)
				lastRaid = -math.huge
			end
			activeRaid = want

			if os.clock() - lastRaid >= RAID_EVERY then
				lastRaid = os.clock()
				send(Raid, table.unpack(want == "owl" and OWL_ARGS or KRAMPUS_ARGS))
				task.wait(2)
				if (state.raid or state.owl) and gui.Parent then send(Raid, "start") end
			end

			if os.clock() - lastStart >= 10 and os.clock() - lastScan >= 3 then
				lastScan = os.clock()
				if gearFull() then
					lastStart = os.clock()
					send(Raid, "start")
				end
			end
		end

		if state.rush then
			local left = math.max(0, state.nextRush - os.time())
			rushBtn.Text = string.format("Boss Rush : ON %02d:%02d", left // 60, left % 60)
		end
		task.wait(1)
	end
end)

local Webhook = loadstring(game:HttpGet("https://raw.githubusercontent.com/Viozxy/HyperCode.by_Viozxy/refs/heads/main/webhook.lua?v=" .. os.time()))()
notify = Webhook(gui, rushBtn)
task.spawn(function()
	while gui.Parent do
		task.wait(5)
		if #pulls > 0 then
			notify("🎉 HyperCodeX | ได้ตัวหายาก " .. #pulls .. " ตัว\n" .. table.concat(pulls, "\n"))
			table.clear(pulls)
		end
	end
end)

startBanner(state.banner)
notify("✅ HyperCodeX Hub เริ่มทำงาน")           
