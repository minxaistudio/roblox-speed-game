local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
gui.Name = "QuickRebirthUI"
gui.ResetOnSpawn = false
local btn = Instance.new("TextButton", gui)
btn.Size = UDim2.new(0, 110, 0, 36)
btn.Position = UDim2.new(0, 12, 0.5, 158)
btn.BackgroundColor3 = Color3.fromRGB(255, 170, 0)
btn.TextColor3 = Color3.fromRGB(20, 20, 20)
btn.Font = Enum.Font.GothamBlack
btn.TextScaled = true
btn.Text = "REBIRTH"
Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 10)
btn.MouseButton1Click:Connect(function()
  local ev = ReplicatedStorage:FindFirstChild("RebirthEvent")
  if ev and ev:IsA("RemoteEvent") then
    ev:FireServer()
  end
end)
