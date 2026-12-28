local Players = game:GetService("Players")
task.spawn(function()
  while true do
    for _, p in ipairs(Players:GetPlayers()) do
      local char = p.Character
      local hum = char and char:FindFirstChild("Humanoid")
      if hum and hum.Health > 0 and hum.Health < hum.MaxHealth then
        hum.Health = math.min(hum.MaxHealth, hum.Health + 2)
      end
    end
    task.wait(1)
  end
end)
