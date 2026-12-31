--// HyperCodeX | Webhook
return function(gui, rushBtn)
    local Http = game:GetService("HttpService")
    local req = request or http_request or (syn and syn.request)
    local KEY = "HyperCodeX_webhook.txt"
    local url = ""

    local function valid(u)
        return u:find("^https://[%w%.]*discord[%w]*%.com/api/webhooks/") ~= nil
    end
    local function notify(message)
        if not req or not valid(url) then return end
        task.spawn(function()
            pcall(req, {
                Url = url, Method = "POST",
                Headers = {["Content-Type"] = "application/json"},
                Body = Http:JSONEncode({content = message:sub(1, 1900)})
            })
        end)
    end

    local host = rushBtn.Parent.Parent
    local nav
    for _, o in ipairs(host.Parent:GetChildren()) do
        if o:IsA("Frame") and o ~= host then nav = o end
    end

    local PURPLE = Color3.fromRGB(111, 65, 220)
    local DARK = Color3.fromRGB(43, 31, 65)

    local function new(class, parent, pos, size, props)
        local o = Instance.new(class)
        o.Position, o.Size, o.BorderSizePixel = pos, size, 0
        for k, v in pairs(props) do o[k] = v end
        Instance.new("UICorner", o).CornerRadius = UDim.new(0, 9)
        o.Parent = parent
        return o
    end

    local page = new("Frame", host, UDim2.fromOffset(0, 0), UDim2.fromScale(1, 1), {
        BackgroundTransparency = 1, Visible = false
    })
    local function row(class, y, text, color)
        return new(class, page, UDim2.fromOffset(14, y), UDim2.new(1, -28, 0, 40), {
            Text = text, TextColor3 = Color3.new(1, 1, 1), BackgroundColor3 = color or DARK,
            Font = Enum.Font.GothamBold, TextSize = 12
        })
    end

    row("TextLabel", 12, "DISCORD WEBHOOK", PURPLE)
    local box = row("TextBox", 58, "")
    box.PlaceholderText = "วางลิงก์ webhook ตรงนี้"
    box.ClearTextOnFocus = false
    box.ClipsDescendants = true
    local saveBtn = row("TextButton", 106, "บันทึก", PURPLE)
    local testBtn = row("TextButton", 154, "ส่งข้อความทดสอบ")
    local info = row("TextLabel", 202, "ยังไม่ได้ตั้งค่า")

    pcall(function()
        local saved = readfile(KEY)
        if valid(saved) then
            url = saved
            info.Text = "โหลดลิงก์ที่บันทึกไว้แล้ว"
        end
    end)

    saveBtn.Activated:Connect(function()
        local input = box.Text:gsub("%s+", "")
        if not valid(input) then
            info.Text = "ลิงก์ไม่ถูกต้อง"
            return
        end
        url = input
        box.Text = ""
        local ok = pcall(writefile, KEY, url)
        info.Text = ok and "บันทึกแล้ว" or "ใช้ได้รอบนี้ (บันทึกไฟล์ไม่ได้)"
    end)
    testBtn.Activated:Connect(function()
        if valid(url) then
            notify("🔔 ทดสอบ webhook")
            info.Text = "ส่งแล้ว เช็กใน Discord"
        else
            info.Text = "บันทึกลิงก์ก่อน"
        end
    end)

    local tab = new("TextButton", nav, UDim2.fromOffset(8, 169), UDim2.new(1, -16, 0, 36), {
        Text = "Webhook", TextColor3 = Color3.new(1, 1, 1), BackgroundColor3 = DARK,
        Font = Enum.Font.GothamBold, TextSize = 11
    })
    tab.Activated:Connect(function()
        for _, p in ipairs(host:GetChildren()) do
            if p:IsA("Frame") then p.Visible = p == page end
        end
        tab.BackgroundColor3 = PURPLE
    end)
    for _, b in ipairs(nav:GetChildren()) do
        if b:IsA("TextButton") and b ~= tab then
            b.Activated:Connect(function()
                page.Visible = false
                tab.BackgroundColor3 = DARK
            end)
        end
    end

    notify("✅ HyperCodeX Hub เริ่มทำงาน")
    return notify
end
