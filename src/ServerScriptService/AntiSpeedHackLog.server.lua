local Players = game:GetService("Players")
Players.PlayerAdded:Connect(function(p)
  p.CharacterAdded:Connect(function(char)
    local hum = char:WaitForChild("Humanoid", 5)
    if not hum then return end
    task.spawn(function()
      while char.Parent and hum.Health > 0 do
        local ls = p:FindFirstChild("leaderstats")
        local lvl = ls and ls:FindFirstChild("SpeedLevel") and ls.SpeedLevel.Value or 1
        local cap = 16 + (lvl * 4) + 55
        if hum.WalkSpeed > cap then
          hum.WalkSpeed = cap
        end
        task.wait(3)
      end
    end)
  end)
end)
