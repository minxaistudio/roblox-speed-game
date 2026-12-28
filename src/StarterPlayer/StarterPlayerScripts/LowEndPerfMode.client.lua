local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
gui.Name = "PerfModeUI"
gui.ResetOnSpawn = false
local btn = Instance.new("TextButton", gui)
btn.Size = UDim2.new(0, 110, 0, 36)
btn.Position = UDim2.new(0, 12, 0.5, 70)
btn.BackgroundColor3 = Color3.fromRGB(40, 180, 90)
btn.TextColor3 = Color3.new(1, 1, 1)
btn.Font = Enum.Font.GothamBold
btn.TextScaled = true
btn.Text = "LOW GFX: OFF"
Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 10)
local low = false
btn.MouseButton1Click:Connect(function()
  low = not low
  btn.Text = low and "LOW GFX: ON" or "LOW GFX: OFF"
  Lighting.GlobalShadows = not low
end)
