-- [[ QOTI HUB V35 | ADMIN TOOL BYPASS - حقوق قوطي ]] --
-- TikTok: k22v8_8 | Telegram: k22v8

local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
ScreenGui.Name = "QotiHub_V35_Privilege"

local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local bp = player:WaitForChild("Backpack")

-- 1. الواجهة المعتادة (نظام الفتح والإغلاق)
local Main = Instance.new("Frame", ScreenGui)
Main.Size = UDim2.new(0, 560, 0, 420); Main.Position = UDim2.new(0.5, -280, 0.5, -210)
Main.BackgroundColor3 = Color3.fromRGB(10, 10, 10); Main.Active = true; Main.Draggable = true; Main.Visible = false
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 15)
local Stroke = Instance.new("UIStroke", Main); Stroke.Color = Color3.fromRGB(255, 215, 0); Stroke.Thickness = 3 -- لون ذهبي ملكي

-- زر الفتح (QOTI V35)
local ToggleBtn = Instance.new("TextButton", ScreenGui)
ToggleBtn.Size = UDim2.new(0, 65, 0, 65); ToggleBtn.Position = UDim2.new(0, 15, 0.5, -32)
ToggleBtn.Text = "QOTI\nV35"; ToggleBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0); ToggleBtn.TextColor3 = Color3.fromRGB(255, 215, 0)
Instance.new("UICorner", ToggleBtn); Instance.new("UIStroke", ToggleBtn).Color = Color3.fromRGB(255, 215, 0)
ToggleBtn.MouseButton1Click:Connect(function() Main.Visible = not Main.Visible end)

-- 2. ميزة سحب أدوات الأدمن (Admin Tool Bypass)
local function GrabAdminTools()
    -- البحث في الأماكن التي يضع فيها المطورون أدوات الأدمن (بما في ذلك المجلدات المحمية)
    local locations = {game:GetService("ReplicatedStorage"), game:GetService("Lighting"), workspace}
    
    for _, loc in pairs(locations) do
        for _, item in pairs(loc:GetDescendants()) do
            -- التحقق من الكلمات الدليلية لأدوات الأدمن
            if item:IsA("Tool") and (item.Name:lower():find("admin") or item.Name:lower():find("ban") or item.Name:lower():find("mod") or item.Name:lower():find("panel")) then
                local clone = item:Clone()
                clone.Parent = bp
            end
        end
    end
    
    -- محاولة استدعاء ريموتات توزيع الأدوات (Remote Spy Bypass)
    for _, r in pairs(game:GetDescendants()) do
        if r:IsA("RemoteEvent") and (r.Name:lower():find("give") or r.Name:lower():find("tool") or r.Name:lower():find("admin")) then
            pcall(function() r:FireServer(item) end)
        end
    end
end

-- 3. الشات الذكي (نظام الحرفين)
local AdminInput = Instance.new("TextBox", Main)
AdminInput.Size = UDim2.new(0.9, 0, 0, 45); AdminInput.Position = UDim2.new(0.05, 0, 0.85, 0)
AdminInput.PlaceholderText = "اكتب الأمر (مثال: ;steal qy أو ;kill qy)"; AdminInput.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
AdminInput.TextColor3 = Color3.fromRGB(255, 255, 255); Instance.new("UICorner", AdminInput)

local function GetPlayerByShortName(short)
    for _, v in pairs(game.Players:GetPlayers()) do
        if v.Name:lower():sub(1, #short) == short:lower() then return v end
    end
end

AdminInput.FocusLost:Connect(function(enter)
    if enter then
        local args = AdminInput.Text:lower():split(" ")
        local cmd, targetShort = args[1], args[2]
        local target = GetPlayerByShortName(targetShort)
        
        if target then
            if cmd == ";steal" then
                for _, i in pairs(target.Character:GetChildren()) do if i:IsA("Tool") then i.Parent = bp end end
            elseif cmd == ";kill" then target.Character.Humanoid.Health = 0
            elseif cmd == ";bring" then target.Character.HumanoidRootPart.CFrame = char.HumanoidRootPart.CFrame end
        end
        AdminInput.Text = ""
    end
end)

-- أزرار الوصول السريع
local AdminToolBtn = Instance.new("TextButton", Main)
AdminToolBtn.Size = UDim2.new(0.4, 0, 0, 60); AdminToolBtn.Position = UDim2.new(0.05, 0, 0.2, 0)
AdminToolBtn.Text = "🚨 سحب أدوات الأدمن"; AdminToolBtn.BackgroundColor3 = Color3.fromRGB(150, 0, 0); AdminToolBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
AdminToolBtn.MouseButton1Click:Connect(pcall(GrabAdminTools))

local GrabAllBtn = Instance.new("TextButton", Main)
GrabAllBtn.Size = UDim2.new(0.4, 0, 0, 60); GrabAllBtn.Position = UDim2.new(0.55, 0, 0.2, 0)
GrabAllBtn.Text = "🎁 سحب أغراض الماب"; GrabAllBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 0); GrabAllBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
GrabAllBtn.MouseButton1Click:Connect(function() 
    for _, o in pairs(game:GetDescendants()) do if o:IsA("Tool") then o:Clone().Parent = bp end end
end)

-- قسم الحقوق (k22v8_8)
local Credits = Instance.new("TextLabel", Main)
Credits.Size = UDim2.new(1, 0, 0, 40); Credits.Position = UDim2.new(0, 0, 0.7, 0)
Credits.Text = "المطور: قوطي | TikTok: k22v8_8"; Credits.TextColor3 = Color3.fromRGB(255, 215, 0); Credits.BackgroundTransparency = 1; Credits.Font = Enum.Font.GothamBold

print("QOTI V35: ADMIN BYPASS ENABLED!")
