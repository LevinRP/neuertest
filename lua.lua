local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local LP = game.Players.LocalPlayer

-- =====================
-- SETTINGS
-- =====================
local InstantBuy = false

-- =====================
-- GUI
-- =====================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "Nexus"
ScreenGui.Parent = game:GetService("CoreGui")

local Frame = Instance.new("Frame", ScreenGui)
Frame.Size = UDim2.new(0, 260, 0, 120)
Frame.Position = UDim2.new(0.5, -130, 0.5, -60)
Frame.BackgroundColor3 = Color3.fromRGB(120, 0, 200)
Frame.BorderSizePixel = 0
Frame.Active = true
Frame.Draggable = true

local UICorner = Instance.new("UICorner", Frame)
UICorner.CornerRadius = UDim.new(0, 12)

-- Titel
local Title = Instance.new("TextLabel", Frame)
Title.Size = UDim2.new(1, -40, 0, 30)
Title.Position = UDim2.new(0, 10, 0, 5)
Title.Text = "Nexus"
Title.BackgroundTransparency = 1
Title.TextColor3 = Color3.new(1,1,1)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 18
Title.TextXAlignment = Enum.TextXAlignment.Left

-- Minimize Button
local MinBtn = Instance.new("TextButton", Frame)
MinBtn.Size = UDim2.new(0, 25, 0, 25)
MinBtn.Position = UDim2.new(1, -30, 0, 5)
MinBtn.Text = "-"
MinBtn.BackgroundColor3 = Color3.fromRGB(255,255,255)
MinBtn.TextColor3 = Color3.fromRGB(120,0,200)

local MinCorner = Instance.new("UICorner", MinBtn)
MinCorner.CornerRadius = UDim.new(0, 6)

-- Toggle Button
local Toggle = Instance.new("TextButton", Frame)
Toggle.Size = UDim2.new(0, 200, 0, 50)
Toggle.Position = UDim2.new(0.5, -100, 0.5, -10)
Toggle.Text = "Instant Buy: OFF"
Toggle.BackgroundColor3 = Color3.fromRGB(255,255,255)
Toggle.TextColor3 = Color3.fromRGB(120,0,200)

local ToggleCorner = Instance.new("UICorner", Toggle)
ToggleCorner.CornerRadius = UDim.new(0, 10)

-- Minimized Button
local Mini = Instance.new("TextButton", ScreenGui)
Mini.Size = UDim2.new(0, 40, 0, 40)
Mini.Position = UDim2.new(0, 10, 0.5, -20)
Mini.Text = "N"
Mini.Visible = false
Mini.BackgroundColor3 = Color3.fromRGB(120,0,200)
Mini.TextColor3 = Color3.new(1,1,1)
Mini.Active = true
Mini.Draggable = true

local MiniCorner = Instance.new("UICorner", Mini)
MiniCorner.CornerRadius = UDim.new(0, 8)

-- =====================
-- BUTTONS
-- =====================
Toggle.MouseButton1Click:Connect(function()
    InstantBuy = not InstantBuy
    Toggle.Text = InstantBuy and "Instant Buy: ON" or "Instant Buy: OFF"
end)

MinBtn.MouseButton1Click:Connect(function()
    Frame.Visible = false
    Mini.Visible = true
end)

Mini.MouseButton1Click:Connect(function()
    Frame.Visible = true
    Mini.Visible = false
end)

-- =====================
-- INSTANT BUY (UNVERÄNDERT!)
-- =====================
task.spawn(function()
    while task.wait(0.1) do
        pcall(function()
            if InstantBuy then
                for _, v in pairs(workspace:GetDescendants()) do
                    if v:IsA("ProximityPrompt") then
                        v.HoldDuration = 0
                        v.MaxActivationDistance = 20
                    end
                end
            end
        end)
    end
end)

workspace.DescendantAdded:Connect(function(v)
    if v:IsA("ProximityPrompt") and InstantBuy then
        v.HoldDuration = 0
        v.MaxActivationDistance = 20
    end
end)