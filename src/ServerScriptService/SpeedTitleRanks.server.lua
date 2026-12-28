local Players = game:GetService("Players")
local function getRank(lvl)
  if lvl >= 20 then return "SPEED GOD"
  elseif lvl >= 12 then return "LIGHTNING"
  elseif lvl >= 6 then return "PRO RUNNER"
  else return "ROOKIE" end
end
Players.PlayerAdded:Connect(function(p)
  local ls = p:WaitForChild("leaderstats", 10)
  if not ls then return end
  local rank = Instance.new("StringValue", p)
  rank.Name = "SpeedRank"
  local spd = ls:WaitForChild("SpeedLevel", 5)
  if spd then
    rank.Value = getRank(spd.Value)
    spd.Changed:Connect(function(v) rank.Value = getRank(v) end)
  end
end)
