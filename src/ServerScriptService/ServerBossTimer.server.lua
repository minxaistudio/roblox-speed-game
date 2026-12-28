local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ev = ReplicatedStorage:FindFirstChild("QuestEvent") or Instance.new("RemoteEvent", ReplicatedStorage)
ev.Name = "QuestEvent"
task.spawn(function()
  while true do
    task.wait(300)
    ev:FireAllClients("WORLD BOSS ALERT: Volcano Titan & Ice Yeti are active!")
  end
end)
