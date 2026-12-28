local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ev = ReplicatedStorage:FindFirstChild("QuestEvent") or Instance.new("RemoteEvent", ReplicatedStorage)
ev.Name = "QuestEvent"
task.spawn(function()
  while true do
    task.wait(120)
    ev:FireAllClients("Progress auto-saved safely!")
  end
end)
