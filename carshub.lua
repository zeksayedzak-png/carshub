-- إنشاء الواجهة الأساسية
local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local ButtonsContainer = Instance.new("Frame")
local UIGridLayout = Instance.new("UIGridLayout")

-- إعداد الـ ScreenGui
ScreenGui.Name = "CarsHubGui"
ScreenGui.Parent = game.CoreGui -- ليظهر فوق واجهات اللعبة
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- إعداد اللوحة الرئيسية (السوداء والمربعة)
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20) -- أسود غامق
MainFrame.BorderSizePixel = 2
MainFrame.BorderColor3 = Color3.fromRGB(50, 50, 50)
MainFrame.Position = UDim2.new(0.5, -110, 0.5, -110) -- في منتصف الشاشة
MainFrame.Size = UDim2.new(0, 220, 0, 220) -- مربعة الشكل
MainFrame.Active = true
MainFrame.Draggable = true -- تفعيل السحب (متوافق مع الهواتف)

-- العنوان (Cars Hub)
Title.Name = "Title"
Title.Parent = MainFrame
Title.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Title.Size = UDim2.new(1, 0, 0, 30)
Title.Font = Enum.Font.GothamBold
Title.Text = "Cars Hub"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 18

-- حاوية الأزرار لتنظيمها (3-3-2)
ButtonsContainer.Name = "ButtonsContainer"
ButtonsContainer.Parent = MainFrame
ButtonsContainer.BackgroundTransparency = 1
ButtonsContainer.Position = UDim2.new(0, 5, 0, 40)
ButtonsContainer.Size = UDim2.new(1, -10, 1, -50)

-- تنظيم الأزرار بشكل شبكة
UIGridLayout.Parent = ButtonsContainer
UIGridLayout.CellPadding = UDim2.new(0, 5, 0, 5)
UIGridLayout.CellSize = UDim2.new(0, 65, 0, 50) -- حجم الزر
UIGridLayout.SortOrder = Enum.SortOrder.LayoutOrder

-- قائمة الإحداثيات التي أعطيتني إياها
local locations = {
    Vector3.new(-1713.8, 4.2, 4.1),
    Vector3.new(-1533.5, 4.2, -134.1),
    Vector3.new(-1640.9, 4.2, -190.1),
    Vector3.new(-1702.7, 4.2, -231.9),
    Vector3.new(-1838.6, 4.2, -290.5),
    Vector3.new(-1805.5, 4.2, -337.6),
    Vector3.new(-1801.5, 4.2, -441),
    Vector3.new(-1845.3, 4.2, -487.9)
}

-- وظيفة الانتقال
local function teleport(pos)
    local player = game.Players.LocalPlayer
    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        player.Character.HumanoidRootPart.CFrame = CFrame.new(pos + Vector3.new(0, 3, 0)) -- إضافة رفع بسيط لتجنب العلوق في الأرض
    end
end

-- إنشاء الأزرار الـ 8
for i = 1, 8 do
    local btn = Instance.new("TextButton")
    btn.Name = "Btn" .. i
    btn.Parent = ButtonsContainer
    btn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    btn.BorderSizePixel = 1
    btn.BorderColor3 = Color3.fromRGB(80, 80, 80)
    btn.Text = tostring(i)
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 20
    
    -- تأثير عند الضغط
    btn.MouseButton1Click:Connect(function()
        btn.BackgroundColor3 = Color3.fromRGB(100, 0, 0) -- يتغير لونه للأحمر لحظياً عند الضغط
        teleport(locations[i])
        wait(0.2)
        btn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    end)
end

-- زر إغلاق صغير (اختياري)
local CloseBtn = Instance.new("TextButton")
CloseBtn.Name = "CloseBtn"
CloseBtn.Parent = MainFrame
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
CloseBtn.Position = UDim2.new(1, -25, 0, 5)
CloseBtn.Size = UDim2.new(0, 20, 0, 20)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- كود إضافي لجعل السحب يعمل بسلاسة على الهواتف (Mobile Friendly Dragging)
local UserInputService = game:GetService("UserInputService")
local dragging, dragInput, dragStart, startPos

local function update(input)
    local delta = input.Position - dragStart
    MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

MainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
        
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

MainFrame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        update(input)
    end
end)
