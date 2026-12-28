local Players = game:GetService("Players")
Players.PlayerAdded:Connect(function(p)
  local ls = p:WaitForChild("leaderstats", 10)
  if ls and not ls:FindFirstChild("Jumps") then
    local j = Instance.new("IntValue", ls)
    j.Name = "Jumps"
    j.Value = 0
  end
  p.CharacterAdded:Connect(function(char)
    local hum = char:WaitForChild("Humanoid", 5)
    if hum then
      hum.Jumping:Connect(function(active)
        if active and ls and ls:FindFirstChild("Jumps") then
          ls.Jumps.Value += 1
        end
      end)
    end
  end)
end)
