-- Zyrexdlc
-- Version 1.0

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local GUI = Instance.new("ScreenGui")
GUI.Name = "Zyrexdlc"
GUI.ResetOnSpawn = false
GUI.Parent = game:GetService("CoreGui")

local Main = Instance.new("Frame", GUI)
Main.Size = UDim2.fromOffset(520, 340)
Main.Position = UDim2.new(0.5, -260, 0.5, -170)
Main.BackgroundColor3 = Color3.fromRGB(20, 20, 28)
Main.BorderSizePixel = 0

local Title = Instance.new("TextLabel", Main)
Title.Size = UDim2.new(1, 0, 0, 50)
Title.BackgroundColor3 = Color3.fromRGB(115, 70, 210)
Title.Text = "Zyrexdlc"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.TextSize = 24
Title.Font = Enum.Font.GothamBold

local Tabs = {"Combat", "Movement", "Visuals"}

for i, name in ipairs(Tabs) do
    local Button = Instance.new("TextButton", Main)
    Button.Size = UDim2.fromOffset(145, 42)
    Button.Position = UDim2.fromOffset(15, 65 + (i-1)*52)
    Button.BackgroundColor3 = Color3.fromRGB(38, 38, 50)
    Button.TextColor3 = Color3.new(1, 1, 1)
    Button.Text = name
    Button.Font = Enum.Font.GothamBold
    Button.TextSize = 15
end

UIS.InputBegan:Connect(function(input, processed)
    if input.KeyCode == Enum.KeyCode.Tab then
        Main.Visible = not Main.Visible
    end
end)
