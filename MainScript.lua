-- MainScript.lua
-- Xentaur UI by ArmansyahOfc

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Import modules
local Modules = script.Parent:WaitForChild("Modules")
local ESP = require(Modules:WaitForChild("ESP"))
local Noclip = require(Modules:WaitForChild("Noclip"))
local Fly = require(Modules:WaitForChild("Fly"))
local Admin = require(Modules:WaitForChild("Admin"))
local Speed = require(Modules:WaitForChild("Speed"))

-- GUI
local screenGui = Instance.new("ScreenGui", playerGui)
screenGui.Name = "XentaurUI"

-- Loading
local loadingFrame = Instance.new("Frame", screenGui)
loadingFrame.Size = UDim2.new(1, 0, 1, 0)
loadingFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)

local loadingText = Instance.new("TextLabel", loadingFrame)
loadingText.Size = UDim2.new(1, 0, 1, 0)
loadingText.Text = "Xentaur by ArmansyahOfc"
loadingText.TextColor3 = Color3.fromRGB(255, 255, 255)
loadingText.BackgroundTransparency = 1
loadingText.TextScaled = true

task.wait(3)
TweenService:Create(loadingFrame, TweenInfo.new(1), {BackgroundTransparency = 1}):Play()
task.wait(1)
loadingFrame:Destroy()

-- Tombol logo
local logoButton = Instance.new("TextButton", screenGui)
logoButton.Size = UDim2.new(0, 100, 0, 50)
logoButton.Position = UDim2.new(0, 20, 0, 100)
logoButton.Text = "☰"
logoButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
logoButton.TextColor3 = Color3.fromRGB(255, 255, 255)

-- Frame menu
local menuFrame = Instance.new("Frame", screenGui)
menuFrame.Size = UDim2.new(0, 200, 0, 250)
menuFrame.Position = UDim2.new(0, 130, 0, 100)
menuFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
menuFrame.Visible = false

local title = Instance.new("TextLabel", menuFrame)
title.Size = UDim2.new(1, 0, 0, 40)
title.Text = "Xentaur"
title.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextScaled = true

-- Fungsi tombol 1x jalan
local function createButton(name, moduleFunc, order)
    local button = Instance.new("TextButton", menuFrame)
    button.Size = UDim2.new(1, -20, 0, 30)
    button.Position = UDim2.new(0, 10, 0, 40 + (order * 35))
    button.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    button.Text = name

    button.MouseButton1Click:Connect(function()
        moduleFunc() -- langsung jalanin fiturnya
    end)
end

-- Tambah fitur
createButton("ESP", ESP.Run, 1)
createButton("Noclip", Noclip.Run, 2)
createButton("UI Fly", Fly.Run, 3)
createButton("UI Admin Command", Admin.Run, 4)
createButton("Speed Hack", Speed.Run, 5)

-- Toggle menu
logoButton.MouseButton1Click:Connect(function()
    menuFrame.Visible = not menuFrame.Visible
end)