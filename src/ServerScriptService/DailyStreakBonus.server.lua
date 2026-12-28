local Players = game:GetService("Players")
Players.PlayerAdded:Connect(function(p)
  local ls = p:WaitForChild("leaderstats", 10)
  if ls and ls:FindFirstChild("Coins") then
    task.delay(4, function()
      if p.Parent then ls.Coins.Value += 200 end
    end)
  end
end)
