local Players = game:GetService("Players")
local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
gui.Name = "SprintToggleUI"
gui.ResetOnSpawn = false
local btn = Instance.new("TextButton", gui)
btn.Size = UDim2.new(0, 110, 0, 36)
btn.Position = UDim2.new(0, 12, 0.5, 26)
btn.BackgroundColor3 = Color3.fromRGB(255, 140, 0)
btn.TextColor3 = Color3.new(1, 1, 1)
btn.Font = Enum.Font.GothamBold
btn.TextScaled = true
btn.Text = "SPRINT: OFF"
Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 10)
local on = false
btn.MouseButton1Click:Connect(function()
  on = not on
  btn.Text = on and "SPRINT: ON" or "SPRINT: OFF"
  local hum = player.Character and player.Character:FindFirstChild("Humanoid")
  if hum then
    hum.WalkSpeed = on and (hum.WalkSpeed + 18) or math.max(16, hum.WalkSpeed - 18)
  end
end)
