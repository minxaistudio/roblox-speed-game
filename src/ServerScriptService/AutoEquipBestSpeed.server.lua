local Players = game:GetService("Players")
Players.PlayerAdded:Connect(function(p)
  p.CharacterAdded:Connect(function(char)
    local hum = char:WaitForChild("Humanoid", 5)
    local ls = p:WaitForChild("leaderstats", 5)
    local spd = ls and ls:FindFirstChild("SpeedLevel")
    if hum and spd then
      hum.WalkSpeed = 16 + (spd.Value * 4)
    end
  end)
end)
