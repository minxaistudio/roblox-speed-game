local Players = game:GetService("Players")
local SoundService = game:GetService("SoundService")
local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
gui.Name = "MuteUI"
gui.ResetOnSpawn = false
local btn = Instance.new("TextButton", gui)
btn.Size = UDim2.new(0, 110, 0, 36)
btn.Position = UDim2.new(0, 12, 0.5, 114)
btn.BackgroundColor3 = Color3.fromRGB(100, 90, 220)
btn.TextColor3 = Color3.new(1, 1, 1)
btn.Font = Enum.Font.GothamBold
btn.TextScaled = true
btn.Text = "SOUND: ON"
Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 10)
local muted = false
btn.MouseButton1Click:Connect(function()
  muted = not muted
  btn.Text = muted and "SOUND: OFF" or "SOUND: ON"
  SoundService.RespectFilteringEnabled = true
  for _, s in ipairs(SoundService:GetDescendants()) do
    if s:IsA("Sound") then s.Volume = muted and 0 or 0.5 end
  end
end)
