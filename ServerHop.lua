-- ServerHop.lua
local TeleportService = game:GetService("TeleportService")
local Players = game:GetService("Players")

local player = Players.LocalPlayer
local placeId = game.PlaceId

local gui = Instance.new("ScreenGui")
gui.Name = "ServerHopGUI"
gui.ResetOnSpawn = false

local button = Instance.new("TextButton")
button.Size = UDim2.fromOffset(170, 45)
button.Position = UDim2.new(0.5, -85, 0.8, 0)
button.Text = "SERVER HOP"
button.Parent = gui

button.MouseButton1Click:Connect(function()
    TeleportService:Teleport(placeId, player)
end)

gui.Parent = player:WaitForChild("PlayerGui")