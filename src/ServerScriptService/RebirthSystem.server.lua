local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local rebirthEvent = ReplicatedStorage:FindFirstChild("RebirthEvent") or Instance.new("RemoteEvent", ReplicatedStorage)
rebirthEvent.Name = "RebirthEvent"

Players.PlayerAdded:Connect(function(player)
  local ls = player:WaitForChild("leaderstats", 10)
  if ls and not ls:FindFirstChild("Rebirths") then
    local r = Instance.new("IntValue", ls)
    r.Name = "Rebirths"
    r.Value = 0
  end
end)

rebirthEvent.OnServerEvent:Connect(function(player)
  local ls = player:FindFirstChild("leaderstats")
  if not ls then return end
  local coins = ls:FindFirstChild("Coins")
  local spd = ls:FindFirstChild("SpeedLevel")
  local reb = ls:FindFirstChild("Rebirths")
  if not coins or not spd or not reb then return end
  local cost = (reb.Value + 1) * 5000
  if coins.Value >= cost then
    coins.Value = 0
    spd.Value = 1
    reb.Value += 1
  end
end)
