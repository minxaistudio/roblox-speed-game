local Players = game:GetService("Players")

task.spawn(function()
  while true do
    task.wait(15)
    for _, player in ipairs(Players:GetPlayers()) do
      local ls = player:FindFirstChild("leaderstats")
      local coins = ls and ls:FindFirstChild("Coins")
      if coins then
        local mult = (_G.GetWeatherMultiplier and _G.GetWeatherMultiplier()) or 1
        coins.Value += 15 * mult
      end
    end
  end
end)
