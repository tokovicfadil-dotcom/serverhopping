
-- SERVER HOP PRO UI
-- Roblox Studio | LocalScript

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "ServerHopPRO"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(310, 220)
main.Position = UDim2.new(0.5, -155, 0.5, -110)
main.BackgroundColor3 = Color3.fromRGB(13, 17, 29)
main.BorderSizePixel = 0
main.Parent = gui

Instance.new("UICorner", main).CornerRadius = UDim.new(0, 16)

local outline = Instance.new("UIStroke")
outline.Color = Color3.fromRGB(40, 130, 255)
outline.Thickness = 1.5
outline.Parent = main

-- DRAG SUPPORT
local drag = Instance.new("UIDragDetector")
drag.Parent = main

-- HEADER
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 55)
header.BackgroundColor3 = Color3.fromRGB(22, 30, 48)
header.BorderSizePixel = 0
header.Parent = main

Instance.new("UICorner", header).CornerRadius = UDim.new(0, 16)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -70, 1, 0)
title.Position = UDim2.fromOffset(16, 0)
title.BackgroundTransparency = 1
title.Text = "SERVER HOP PRO"
title.TextColor3 = Color3.fromRGB(255,255,255)
title.Font = Enum.Font.GothamBold
title.TextSize = 17
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

-- CLOSE BUTTON
local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(30, 30)
close.Position = UDim2.new(1, -42, 0, 12)
close.Text = "×"
close.TextSize = 22
close.Font = Enum.Font.GothamBold
close.TextColor3 = Color3.fromRGB(255,100,100)
close.BackgroundColor3 = Color3.fromRGB(45,35,48)
close.Parent = header

Instance.new("UICorner", close).CornerRadius = UDim.new(0, 8)

close.Activated:Connect(function()
    gui:Destroy()
end)

-- STATUS
local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -30, 0, 35)
status.Position = UDim2.fromOffset(15, 70)
status.BackgroundTransparency = 1
status.Text = "●  SYSTEM READY"
status.TextColor3 = Color3.fromRGB(70,220,150)
status.Font = Enum.Font.GothamMedium
status.TextSize = 13
status.TextXAlignment = Enum.TextXAlignment.Left
status.Parent = main

-- SERVER BUTTON
local button = Instance.new("TextButton")
button.Size = UDim2.new(1, -30, 0, 48)
button.Position = UDim2.fromOffset(15, 115)
button.BackgroundColor3 = Color3.fromRGB(35,110,235)
button.Text = "↻   SERVER HOP"
button.TextColor3 = Color3.new(1,1,1)
button.Font = Enum.Font.GothamBold
button.TextSize = 15
button.AutoButtonColor = false
button.Parent = main

Instance.new("UICorner", button).CornerRadius = UDim.new(0, 11)

button.MouseEnter:Connect(function()
    TweenService:Create(button, TweenInfo.new(0.2), {
        BackgroundColor3 = Color3.fromRGB(65,145,255)
    }):Play()
end)

button.MouseLeave:Connect(function()
    TweenService:Create(button, TweenInfo.new(0.2), {
        BackgroundColor3 = Color3.fromRGB(35,110,235)
    }):Play()
end)

-- MINIMIZE BUTTON
local minimize = Instance.new("TextButton")
minimize.Size = UDim2.new(1, -30, 0, 28)
minimize.Position = UDim2.fromOffset(15, 173)
minimize.BackgroundColor3 = Color3.fromRGB(28,35,52)
minimize.Text = "MINIMIZE"
minimize.TextColor3 = Color3.fromRGB(190,205,225)
minimize.Font = Enum.Font.GothamBold
minimize.TextSize = 11
minimize.Parent = main

Instance.new("UICorner", minimize).CornerRadius = UDim.new(0, 8)

local minimized = false

minimize.Activated:Connect(function()
    minimized = not minimized

    button.Visible = not minimized
    status.Visible = not minimized
    minimize.Text = minimized and "EXPAND" or "MINIMIZE"

    TweenService:Create(main, TweenInfo.new(0.2), {
        Size = minimized
            and UDim2.fromOffset(310, 55)
            or UDim2.fromOffset(310, 220)
    }):Play()
end)

print("SERVER HOP PRO UI loaded")

