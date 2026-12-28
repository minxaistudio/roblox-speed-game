local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local questEvent = ReplicatedStorage:FindFirstChild("QuestEvent") or Instance.new("RemoteEvent", ReplicatedStorage)
questEvent.Name = "QuestEvent"

Players.PlayerAdded:Connect(function(player)
  local ls = player:WaitForChild("leaderstats", 10)
  if not ls then return end
  local qFolder = Instance.new("Folder", player)
  qFolder.Name = "Quests"
  local goal = Instance.new("IntValue", qFolder)
  goal.Name = "CoinGoal"
  goal.Value = 500
  local claimed = Instance.new("BoolValue", qFolder)
  claimed.Name = "Claimed"
  claimed.Value = false

  ls.Coins.Changed:Connect(function(val)
    if not claimed.Value and val >= goal.Value then
      claimed.Value = true
      ls.Coins.Value += 250
      questEvent:FireClient(player, "Quest Complete! +250 Bonus Coins")
    end
  end)
end)
