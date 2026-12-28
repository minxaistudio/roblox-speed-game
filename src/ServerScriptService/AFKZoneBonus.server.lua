local Players = game:GetService("Players")
task.spawn(function()
  while true do
    task.wait(30)
    for _, p in ipairs(Players:GetPlayers()) do
      local ls = p:FindFirstChild("leaderstats")
      local c = ls and ls:FindFirstChild("Coins")
      if c then c.Value += 15 end
    end
  end
end)
