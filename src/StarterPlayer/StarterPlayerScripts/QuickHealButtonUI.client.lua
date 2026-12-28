local Players = game:GetService("Players")
local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
gui.Name = "QuickHealUI"
gui.ResetOnSpawn = false
local btn = Instance.new("TextButton", gui)
btn.Size = UDim2.new(0, 110, 0, 36)
btn.Position = UDim2.new(0, 12, 0.5, 202)
btn.BackgroundColor3 = Color3.fromRGB(0, 200, 120)
btn.TextColor3 = Color3.new(1, 1, 1)
btn.Font = Enum.Font.GothamBlack
btn.TextScaled = true
btn.Text = "HEAL"
Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 10)
local cd = false
btn.MouseButton1Click:Connect(function()
  if cd then return end
  local hum = player.Character and player.Character:FindFirstChild("Humanoid")
  if hum and hum.Health > 0 then
    cd = true
    hum.Health = hum.MaxHealth
    btn.Text = "WAIT 20s"
    task.delay(20, function()
      cd = false
      btn.Text = "HEAL"
    end)
  end
end)
