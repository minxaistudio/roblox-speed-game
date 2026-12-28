local DataStoreService = game:GetService("DataStoreService")
local Players = game:GetService("Players")
local rewardStore = DataStoreService:GetDataStore("DailyRewards_v1")

Players.PlayerAdded:Connect(function(player)
  local ls = player:WaitForChild("leaderstats", 10)
  if not ls then return end
  local key = "Daily_" .. player.UserId
  local ok, lastTime = pcall(function()
    return rewardStore:GetAsync(key)
  end)
  local now = os.time()
  if ok and (not lastTime or (now - lastTime) >= 86400) then
    ls.Coins.Value += 250
    pcall(function()
      rewardStore:SetAsync(key, now)
    end)
  end
end)
