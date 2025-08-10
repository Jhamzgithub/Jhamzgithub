-- Wait for LocalPlayer
local player = game.Players.LocalPlayer or game.Players.PlayerAdded:Wait()
local playerGui = player:WaitForChild("PlayerGui")

-- Create the ScreenGui
local gui = Instance.new("ScreenGui")
gui.ResetOnSpawn = false
gui.Parent = playerGui

-- Background
local bg = Instance.new("Frame")
bg.Size = UDim2.new(1, 0, 1, 0)
bg.Position = UDim2.new(0, 0, 0, 0)
bg.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
bg.Parent = gui

-- Loading text
local loadingLabel = Instance.new("TextLabel")
loadingLabel.Size = UDim2.new(1, 0, 0.2, 0)
loadingLabel.Position = UDim2.new(0, 0, 0.4, 0)
loadingLabel.BackgroundTransparency = 1
loadingLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
loadingLabel.TextScaled = true
loadingLabel.Font = Enum.Font.SourceSansBold
loadingLabel.Text = "Loading 0%"
loadingLabel.Parent = bg

-- Animate loading to 100%
for i = 0, 100 do
    loadingLabel.Text = "Loading " .. i .. "%"
    wait(0.03)
end

-- Change text to "Thank you..."
loadingLabel.Text = "Thank you for executing this script"

-- JhamzscriptV4 label
local bottomLabel = Instance.new("TextLabel")
bottomLabel.Size = UDim2.new(1, 0, 0.1, 0)
bottomLabel.Position = UDim2.new(0, 0, 0.9, 0)
bottomLabel.BackgroundTransparency = 1
bottomLabel.TextColor3 = Color3.fromRGB(0, 0, 255)
bottomLabel.TextScaled = true
bottomLabel.Font = Enum.Font.SourceSansBold
bottomLabel.Text = "JhamzscriptV4"
bottomLabel.Parent = bg

-- Keep the screen stuck for 3 seconds
wait(3)
gui:Destroy()

-- Execute your main script
loadstring(game:HttpGet("https://raw.githubusercontent.com/Jhamzgithub/jhamzscript/refs/heads/main/jhamirzs"))()
