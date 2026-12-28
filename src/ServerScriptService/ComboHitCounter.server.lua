local Players = game:GetService("Players")
Players.PlayerAdded:Connect(function(p)
  local ls = p:WaitForChild("leaderstats", 10)
  local coins = ls and ls:WaitForChild("Coins", 10)
  if not coins then return end
  local lastVal = coins.Value
  local lastTime = 0
  local combo = 0
  coins.Changed:Connect(function(v)
    if v > lastVal then
      local now = os.clock()
      if now - lastTime <= 4 then
        combo += 1
        if combo == 5 then
          combo = 0
          coins.Value += 100
        end
      else
        combo = 1
      end
      lastTime = now
    end
    lastVal = v
  end)
end)
