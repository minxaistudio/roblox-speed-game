local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ev = ReplicatedStorage:FindFirstChild("QuestEvent") or Instance.new("RemoteEvent", ReplicatedStorage)
ev.Name = "QuestEvent"
Players.PlayerAdded:Connect(function(p)
  local ls = p:WaitForChild("leaderstats", 10)
  local spd = ls and ls:WaitForChild("SpeedLevel", 10)
  local coins = ls and ls:WaitForChild("Coins", 10)
  if not spd or not coins then return end
  spd.Changed:Connect(function(v)
    if v % 5 == 0 then
      local reward = v * 100
      coins.Value += reward
      ev:FireClient(p, "MILESTONE! Speed Lv." .. v .. " (+ " .. reward .. " Coins)")
    end
  end)
end)
