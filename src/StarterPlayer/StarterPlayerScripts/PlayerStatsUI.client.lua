local Players = game:GetService("Players")
local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
gui.Name = "CompactStatsUI"
gui.ResetOnSpawn = false
local box = Instance.new("TextLabel", gui)
box.Size = UDim2.new(0, 180, 0, 52)
box.Position = UDim2.new(1, -192, 0, 12)
box.BackgroundColor3 = Color3.fromRGB(15, 20, 30)
box.BackgroundTransparency = 0.25
box.TextColor3 = Color3.fromRGB(255, 225, 80)
box.Font = Enum.Font.GothamBold
box.TextScaled = true
box.Text = "Loading stats..."
Instance.new("UICorner", box).CornerRadius = UDim.new(0, 10)
task.spawn(function()
  local ls = player:WaitForChild("leaderstats", 15)
  if not ls then return end
  while true do
    local c = ls:FindFirstChild("Coins") and ls.Coins.Value or 0
    local s = ls:FindFirstChild("SpeedLevel") and ls.SpeedLevel.Value or 1
    local r = ls:FindFirstChild("Rebirths") and ls.Rebirths.Value or 0
    box.Text = "Coins: " .. c .. "\nSpd: " .. s .. " | Reb: " .. r
    task.wait(0.5)
  end
end)
