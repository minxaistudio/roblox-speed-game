local Players = game:GetService("Players")
task.spawn(function()
  while true do
    task.wait(180)
    for _, p in ipairs(Players:GetPlayers()) do
      local ls = p:FindFirstChild("leaderstats")
      local c = ls and ls:FindFirstChild("Coins")
      if c and c.Value >= 500 then
        c.Value += math.min(500, math.floor(c.Value * 0.05))
      end
    end
  end
end)
