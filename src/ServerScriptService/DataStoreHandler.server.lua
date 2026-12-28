local DataStoreService = game:GetService("DataStoreService")
local Players = game:GetService("Players")
local playerStore = DataStoreService:GetDataStore("SpeedLootData_v1")

local function saveData(player)
  local ls = player:FindFirstChild("leaderstats")
  if not ls then return end
  local data = {
    Coins = ls.Coins.Value,
    SpeedLevel = ls.SpeedLevel.Value
  }
  pcall(function()
    playerStore:SetAsync("User_" .. player.UserId, data)
  end)
end

Players.PlayerAdded:Connect(function(player)
  local ls = player:WaitForChild("leaderstats", 10)
  if not ls then return end
  local ok, data = pcall(function()
    return playerStore:GetAsync("User_" .. player.UserId)
  end)
  if ok and data then
    ls.Coins.Value = data.Coins or 0
    ls.SpeedLevel.Value = data.SpeedLevel or 1
  end
end)

Players.PlayerRemoving:Connect(saveData)

game:BindToClose(function()
  for _, player in ipairs(Players:GetPlayers()) do
    saveData(player)
  end
end)
