
-- SERVER HOP PRO | Modern UI
-- For Roblox Studio - LocalScript

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local TeleportService = game:GetService("TeleportService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("ServerHopPRO")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "ServerHopPRO"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(300, 190)
main.Position = UDim2.new(0.5, -150, 0.5, -95)
main.BackgroundColor3 = Color3.fromRGB(15, 19, 30)
main.Parent = gui

Instance.new("UICorner", main).CornerRadius = UDim.new(0, 16)

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(40, 135, 255)
stroke.Thickness = 1.5
stroke.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -25, 0, 35)
title.Position = UDim2.fromOffset(15, 12)
title.BackgroundTransparency = 1
title.Text = "SERVER HOP PRO"
title.TextColor3 = Color3.fromRGB(255,255,255)
title.Font = Enum.Font.GothamBold
title.TextSize = 19
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = main

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, -30, 0, 25)
subtitle.Position = UDim2.fromOffset(15, 49)
subtitle.BackgroundTransparency = 1
subtitle.Text = "Find a different game server"
subtitle.TextColor3 = Color3.fromRGB(145,155,175)
subtitle.Font = Enum.Font.Gotham
subtitle.TextSize = 12
subtitle.TextXAlignment = Enum.TextXAlignment.Left
subtitle.Parent = main

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -30, 0, 25)
status.Position = UDim2.fromOffset(15, 82)
status.BackgroundTransparency = 1
status.Text = "●  READY"
status.TextColor3 = Color3.fromRGB(65,220,145)
status.Font = Enum.Font.GothamMedium
status.TextSize = 12
status.TextXAlignment = Enum.TextXAlignment.Left
status.Parent = main

local button = Instance.new("TextButton")
button.Size = UDim2.new(1, -30, 0, 45)
button.Position = UDim2.fromOffset(15, 125)
button.BackgroundColor3 = Color3.fromRGB(35,115,245)
button.Text = "↻   FIND NEW SERVER"
button.TextColor3 = Color3.new(1,1,1)
button.Font = Enum.Font.GothamBold
button.TextSize = 14
button.AutoButtonColor = false
button.Parent = main

Instance.new("UICorner", button).CornerRadius = UDim.new(0, 10)

button.MouseEnter:Connect(function()
    TweenService:Create(button, TweenInfo.new(0.2), {
        BackgroundColor3 = Color3.fromRGB(65,140,255)
    }):Play()
end)

button.MouseLeave:Connect(function()
    TweenService:Create(button, TweenInfo.new(0.2), {
        BackgroundColor3 = Color3.fromRGB(35,115,245)
    }):Play()
end)

button.MouseButton1Click:Connect(function()
    button.Text = "CONNECTING..."
    status.Text = "●  SEARCHING FOR SERVER"
    status.TextColor3 = Color3.fromRGB(255,190,70)
    button.Active = false

    local success, err = pcall(function()
        TeleportService:Teleport(game.PlaceId, player)
    end)

    if not success then
        button.Text = "↻   TRY AGAIN"
        status.Text = "●  TELEPORT FAILED"
        status.TextColor3 = Color3.fromRGB(255,80,80)
        button.Active = true
        warn(err)
    end
end)

-- Smooth entrance
main.Size = UDim2.fromOffset(0, 0)
TweenService:Create(main, TweenInfo.new(
    0.4,
    Enum.EasingStyle.Back,
    Enum.EasingDirection.Out
), {
    Size = UDim2.fromOffset(300, 190)
}):Play()
