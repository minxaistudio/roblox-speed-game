local Players = game:GetService("Players")
Players.PlayerAdded:Connect(function(p)
  local ls = p:WaitForChild("leaderstats", 10)
  if ls and not ls:FindFirstChild("Bounty") then
    local b = Instance.new("IntValue", ls)
    b.Name = "Bounty"
    b.Value = 0
  end
  task.spawn(function()
    while p.Parent do
      task.wait(20)
      local ls2 = p:FindFirstChild("leaderstats")
      if ls2 and ls2:FindFirstChild("Coins") and ls2:FindFirstChild("Bounty") then
        ls2.Bounty.Value = math.floor(ls2.Coins.Value * 0.25)
      end
    end
  end)
end)
