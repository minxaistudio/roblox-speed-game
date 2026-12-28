local ReplicatedStorage = game:GetService("ReplicatedStorage")
local tipEvent = ReplicatedStorage:FindFirstChild("QuestEvent") or Instance.new("RemoteEvent", ReplicatedStorage)
tipEvent.Name = "QuestEvent"

local TIPS = {
  "Tip: Use code SPEED2026 for 1000 free Coins!",
  "Tip: Jump through Golden Speed Rings for bonus Coins!",
  "Tip: Defeat Ice Yeti & Volcano Titan for huge rewards!",
  "Tip: Grab glowing Devil Fruits to boost your Speed!",
}

local idx = 1
task.spawn(function()
  while true do
    task.wait(180)
    tipEvent:FireAllClients(TIPS[idx])
    idx = (idx % #TIPS) + 1
  end
end)
