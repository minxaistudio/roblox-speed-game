local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local notifyEvent = ReplicatedStorage:FindFirstChild("QuestEvent") or Instance.new("RemoteEvent", ReplicatedStorage)
notifyEvent.Name = "QuestEvent"

Players.PlayerAdded:Connect(function(player)
  task.wait(1.5)
  notifyEvent:FireAllClients(player.Name .. " joined Speed Loot & Open!")
end)

Players.PlayerRemoving:Connect(function(player)
  notifyEvent:FireAllClients(player.Name .. " left the game.")
end)
