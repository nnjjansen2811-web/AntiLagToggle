
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")

if type(setfpscap) ~= "function" then
    warn("Your executor does not support setfpscap!")
    return
end

pcall(function()
    local old = CoreGui:FindFirstChild("SimpleFPSLimiter")
    if old then old:Destroy() end
end)

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "SimpleFPSLimiter"
gui.ResetOnSpawn = false

local success = pcall(function()
    gui.Parent = CoreGui
end)

if not success then
    gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
end

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(150, 76)
frame.Position = UDim2.new(0, 20, 0.5, -38)
frame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 8)
corner.Parent = frame

local function createButton(text, x, fps)
    local button = Instance.new("TextButton")
    button.Size = UDim2.fromOffset(63, 32)
    button.Position = UDim2.fromOffset(x, 34)
    button.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    button.Text = text
    button.TextSize = 14
    button.Font = Enum.Font.GothamBold
    button.BorderSizePixel = 0
    button.Parent = frame

    local radius = Instance.new("UICorner")
    radius.CornerRadius = UDim.new(0, 5)
    radius.Parent = button

    button.MouseButton1Click:Connect(function()
        setfpscap(fps)

        for _, child in ipairs(frame:GetChildren()) do
            if child:IsA("TextButton") then
                child.BackgroundColor3 =
                    Color3.fromRGB(45, 45, 55)
            end
        end

        button.BackgroundColor3 =
            Color3.fromRGB(40, 145, 95)
    end)
end

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 27)
title.BackgroundTransparency = 1
title.Text = "FPS LIMITER"
title.TextColor3 = Color3.fromRGB(220, 220, 230)
title.TextSize = 12
title.Font = Enum.Font.GothamBold
title.Parent = frame

createButton("16 FPS", 8, 16)
createButton("30 FPS", 79, 30)

-- Default limit
setfpscap(30)
frame:FindFirstChildWhichIsA("TextButton").BackgroundColor3 =
    Color3.fromRGB(40, 145, 95)
