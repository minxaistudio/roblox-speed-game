local Players = game:GetService("Players")
Players.PlayerAdded:Connect(function(p)
  local ls = p:WaitForChild("leaderstats", 10)
  local spd = ls and ls:WaitForChild("SpeedLevel", 10)
  if not spd then return end
  spd.Changed:Connect(function()
    local hum = p.Character and p.Character:FindFirstChild("Humanoid")
    if hum and hum.Health > 0 then
      hum.Health = hum.MaxHealth
    end
  end)
end)
