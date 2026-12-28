local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ev = ReplicatedStorage:FindFirstChild("QuestEvent") or Instance.new("RemoteEvent", ReplicatedStorage)
ev.Name = "QuestEvent"
local EVENTS = {
  "Mini-Event: Check the Sky Islands for extra Sky Coins!",
  "Mini-Event: Mystery Egg is open at Spawn!",
  "Mini-Event: Stay inside Ice or Volcano zone for passive Coins!",
}
local idx = 1
task.spawn(function()
  while true do
    task.wait(360)
    ev:FireAllClients(EVENTS[idx])
    idx = (idx % #EVENTS) + 1
  end
end)
