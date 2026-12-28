local Players = game:GetService("Players")
local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
gui.Name = "WelcomeCardUI"
gui.ResetOnSpawn = false
local card = Instance.new("TextLabel", gui)
card.Size = UDim2.new(0.55, 0, 0.14, 0)
card.Position = UDim2.new(0.225, 0, 0.4, 0)
card.BackgroundColor3 = Color3.fromRGB(15, 20, 32)
card.BackgroundTransparency = 0.1
card.TextColor3 = Color3.fromRGB(255, 225, 80)
card.Font = Enum.Font.GothamBlack
card.TextScaled = true
card.Text = "WELCOME TO SPEED LOOT & OPEN!\nCollect Fruits, Beat Bosses & Upgrade Speed!"
Instance.new("UICorner", card).CornerRadius = UDim.new(0, 14)
task.delay(4.5, function()
  if gui then gui:Destroy() end
end)
