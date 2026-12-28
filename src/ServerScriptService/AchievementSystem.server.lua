local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local notifyEvent = ReplicatedStorage:FindFirstChild("QuestEvent") or Instance.new("RemoteEvent", ReplicatedStorage)
notifyEvent.Name = "QuestEvent"

Players.PlayerAdded:Connect(function(player)
  local unlocked = {}
  local ls = player:WaitForChild("leaderstats", 10)
  if not ls then return end

  local function check(id, title, reward)
    if unlocked[id] then return end
    unlocked[id] = true
    ls.Coins.Value += reward
    notifyEvent:FireClient(player, "ACHIEVEMENT: " .. title .. " (+" .. reward .. " Coins)")
  end

  local coins = ls:WaitForChild("Coins", 5)
  local spd = ls:WaitForChild("SpeedLevel", 5)
  if coins then
    coins.Changed:Connect(function(v)
      if v >= 1000 then check("c1k", "Rich Runner", 200) end
      if v >= 5000 then check("c5k", "Coin Tycoon", 500) end
    end)
  end
  if spd then
    spd.Changed:Connect(function(v)
      if v >= 5 then check("s5", "Fast Feet", 150) end
      if v >= 15 then check("s15", "Lightning Legend", 600) end
    end)
  end
end)
