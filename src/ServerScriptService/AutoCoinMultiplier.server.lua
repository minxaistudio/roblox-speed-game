local Players = game:GetService("Players")
task.spawn(function()
  while true do
    task.wait(25)
    local mult = _G.GoldenHour and 3 or 1
    for _, p in ipairs(Players:GetPlayers()) do
      local ls = p:FindFirstChild("leaderstats")
      local c = ls and ls:FindFirstChild("Coins")
      if c then c.Value += 20 * mult end
    end
  end
end)
