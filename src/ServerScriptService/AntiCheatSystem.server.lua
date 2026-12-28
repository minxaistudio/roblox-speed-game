local Players = game:GetService("Players")

Players.PlayerAdded:Connect(function(player)
  player.CharacterAdded:Connect(function(char)
    local hum = char:WaitForChild("Humanoid", 5)
    if not hum then return end
    task.spawn(function()
      while char.Parent and hum.Health > 0 do
        local ls = player:FindFirstChild("leaderstats")
        local lvl = ls and ls:FindFirstChild("SpeedLevel") and ls.SpeedLevel.Value or 1
        local maxAllowed = 16 + (lvl * 4) + 30
        if hum.WalkSpeed > maxAllowed then
          hum.WalkSpeed = maxAllowed
        end
        task.wait(2)
      end
    end)
  end)
end)
