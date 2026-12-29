--// HyperCodeX Hub | Main
--// Original systems preserved

if not game:IsLoaded() then
    game.Loaded:Wait()
end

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
local RUSH_TIME = 10 * 60
local COOLDOWN = 60 * 60 + 10
local RECHECK = 5 * 60
local RAID_EVERY = 30

local FILE = "HyperCodeX_Hub.json"

local state = {
    banner = "",
    rush = false,
    raid = false,
    nextRush = 0
}

pcall(function()
    for k, v in pairs(Http:JSONDecode(readfile(FILE))) do
        state[k] = v
    end
end)

local function save()
    pcall(function()
        writefile(FILE, Http:JSONEncode(state))
    end)
end

--// Load UI from this repository
local UI_URL = "https://raw.githubusercontent.com/Viozxy/HyperCode.by_Viozxy/refs/heads/main/ui.lua"

local UI = loadstring(game:HttpGet(UI_URL))()

if not UI then
    warn("[HyperCodeX] UI failed to load")
    return
end

local gui = UI.gui
local status = UI.status
local paint = UI.paint

local eventBtn = UI.eventBtn
local normalBtn = UI.normalBtn
local rushBtn = UI.rushBtn
local raidBtn = UI.raidBtn

--// Auto Summon
local banners = {
    event = {
        btn = eventBtn,
        name = "ตู้อีเว้นท์",
        call = function()
            return Roll:InvokeServer(
                50,
                "masksandreapers",
                nil,
                nil,
                "normal"
            )
        end
    },

    normal = {
        btn = normalBtn,
        name = "ตู้ธรรมดา",
        call = function()
            return Roll:InvokeServer(
                50,
                nil,
                nil,
                nil,
                "normal"
            )
        end
    }
}

local session = 0
local count = 0

local function startBanner(key)
    session += 1
    local my = session

    state.banner = key
    save()

    for k, b in pairs(banners) do
        paint(b.btn, b.name, key == k)
    end

    if not banners[key] then
        return
    end

    task.spawn(function()
        while session == my and gui.Parent do
            local ok, err = pcall(banners[key].call)

            if ok then
                count += 1
                status.Text = "● ส่งคำสั่งสุ่มแล้ว " .. count .. " ครั้ง"
                task.wait(DELAY)
            else
                status.Text = "● Error (ดู F9)"
                warn("[HyperCodeX]", err)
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

--// Boss Rush / Krampus
local rushUntil = 0
local lastContinue = 0
local lastRaid = -math.huge
local lastStart = -math.huge

local function send(remote, ...)
    local ok, res = pcall(remote.InvokeServer, remote, ...)

    if ok and type(res) == "table" then
        print("[HyperCodeX]", remote.Name, ..., res.ok, res.msg)
        return res.ok == true
    end

    print("[HyperCodeX]", remote.Name, ..., ok, res)
    return false
end

local function shown(o)
    while o and o ~= pg do
        if o:IsA("GuiObject") and not o.Visible then
            return false
        end

        if o:IsA("ScreenGui") and not o.Enabled then
            return false
        end

        o = o.Parent
    end

    return true
end

local function gearFull()
    for _, o in ipairs(pg:GetDescendants()) do
        if o:IsA("TextLabel")
            and not o:IsDescendantOf(gui)
            and shown(o) then

            local t = o.Text:lower()

            local item =
                t:find("gear")
                or t:find("equipment")
                or t:find("inventory")
                or t:find("อุปกรณ์")
                or t:find("เกียร์")

            if item and (t:find("full") or t:find("เต็ม")) then
                return true
            end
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

    if state.raid then
        lastRaid = -math.huge
    end

    paintModes()
    save()
end)

task.spawn(function()
    while gui.Parent do

        if rushUntil > 0 and (
            os.clock() >= rushUntil
            or not state.rush
        ) then
            leaveRush()
        end

        if state.rush
            and rushUntil == 0
            and os.time() >= state.nextRush then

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

                if state.raid and gui.Parent then
                    send(Raid, "start")
                end
            end

            if state.raid
                and os.clock() - lastStart >= 10
                and gearFull() then

                lastStart = os.clock()
                send(Raid, "start")
            end
        end

        if state.rush then
            local left = math.max(0, state.nextRush - os.time())

            rushBtn.Text = string.format(
                "Boss Rush : ON %02d:%02d",
                left // 60,
                left % 60
            )
        end

        task.wait(1)
    end
end)

paintModes()
startBanner(state.banner)

--// Discord Webhook
local WEBHOOK = "ใส่ลิงก์ webhook ตรงนี้"
local RARE = {
    mythic = true,
    secret = true
}

local req = request or http_request or (syn and syn.request)

local function notify(message)
    if not req or not WEBHOOK:find("^https://") then
        return
    end

    task.spawn(function()
        pcall(req, {
            Url = WEBHOOK,
            Method = "POST",
            Headers = {
                ["Content-Type"] = "application/json"
            },
            Body = Http:JSONEncode({
                content = message:sub(1, 1900)
            })
        })
    end)
end

--// Boss Rush notifications
local oldSend = send

send = function(remote, ...)
    local ok = oldSend(remote, ...)
    local action = ...

    if remote == Rush and action == "start" and ok then
        notify("⚔️ HyperCodeX | เข้า Boss Rush แล้ว")
    elseif remote == Rush and action == "quit" then
        notify("🏁 HyperCodeX | ออกจาก Boss Rush แล้ว")
    end

    return ok
end

--// Rare summon scanner
local pulls = {}
local printed = false

local function scan(t, depth)
    if type(t) ~= "table" or depth > 5 then
        return
    end

    for _, v in pairs(t) do
        if type(v) == "string" and RARE[v:lower()] then
            local name =
                t.name
                or t.Name
                or t.unit
                or t.unitId
                or t.id
                or "?"

            table.insert(
                pulls,
                v .. " : " .. tostring(name)
            )

            break
        end
    end

    for _, v in pairs(t) do
        scan(v, depth + 1)
    end
end

for _, b in pairs(banners) do
    local original = b.call

    b.call = function()
        local res = original()

        if not printed and type(res) == "table" then
            printed = true

            local ok, json = pcall(Http.JSONEncode, Http, res)

            print(
                "[HyperCodeX ROLL]",
                ok and json:sub(1, 900) or "แปลงไม่ได้"
            )
        end

        scan(res, 1)
        return res
    end
end

task.spawn(function()
    while gui.Parent do
        task.wait(5)

        if #pulls > 0 then
            notify(
                "🎉 HyperCodeX | ได้ตัวหายาก "
                .. #pulls
                .. " ตัว\n"
                .. table.concat(pulls, "\n")
            )

            table.clear(pulls)
        end
    end
end)

notify("✅ HyperCodeX Hub เริ่มทำงาน")
print("[HyperCodeX] Main loaded successfully")
