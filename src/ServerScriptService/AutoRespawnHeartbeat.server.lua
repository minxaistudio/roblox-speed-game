local Players = game:GetService("Players")
Players.PlayerAdded:Connect(function(p)
  p.CharacterAdded:Connect(function(char)
    local hum = char:WaitForChild("Humanoid", 5)
    if hum then
      hum.Died:Connect(function()
        task.wait(3)
        if p.Parent then p:LoadCharacter() end
      end)
    end
  end)
end)
