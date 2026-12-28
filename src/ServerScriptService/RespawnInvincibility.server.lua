local Players = game:GetService("Players")
Players.PlayerAdded:Connect(function(p)
  p.CharacterAdded:Connect(function(char)
    local hum = char:WaitForChild("Humanoid", 5)
    if hum then
      local oldMax = hum.MaxHealth
      hum.MaxHealth = math.max(oldMax, 130)
      hum.Health = hum.MaxHealth
    end
  end)
end)
