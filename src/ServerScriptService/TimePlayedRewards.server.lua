local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local notifyEvent = ReplicatedStorage:FindFirstChild("QuestEvent") or Instance.new("RemoteEvent", ReplicatedStorage)
notifyEvent.Name = "QuestEvent"

Players.PlayerAdded:Connect(function(player)
  local ls = player:WaitForChild("leaderstats", 10)
  if not ls then return end

  task.spawn(function()
    while player.Parent do
      task.wait(600) -- 10 minutes
      if player.Parent and ls:FindFirstChild("Coins") then
        ls.Coins.Value += 500
        notifyEvent:FireClient(player, "LOYALTY BONUS: +500 Coins for playing 10 mins!")
      end
    end
  end)
end)
