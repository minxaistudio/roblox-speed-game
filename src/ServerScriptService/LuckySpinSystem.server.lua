local ReplicatedStorage = game:GetService("ReplicatedStorage")
local spinEvent = ReplicatedStorage:FindFirstChild("SpinEvent") or Instance.new("RemoteEvent", ReplicatedStorage)
spinEvent.Name = "SpinEvent"

local spinCD = {}
local REWARDS = {
  { Name = "100 Coins", Type = "Coins", Amount = 100 },
  { Name = "250 Coins", Type = "Coins", Amount = 250 },
  { Name = "500 Coins", Type = "Coins", Amount = 500 },
  { Name = "1000 JACKPOT!", Type = "Coins", Amount = 1000 },
  { Name = "+1 Speed Level!", Type = "Speed", Amount = 1 },
}

spinEvent.OnServerEvent:Connect(function(player)
  local now = os.clock()
  if spinCD[player.UserId] and now - spinCD[player.UserId] < 120 then
    local left = math.ceil(120 - (now - spinCD[player.UserId]))
    spinEvent:FireClient(player, "Wait " .. left .. "s for next spin!")
    return
  end
  spinCD[player.UserId] = now
  local ls = player:FindFirstChild("leaderstats")
  if not ls then return end

  local reward = REWARDS[math.random(1, #REWARDS)]
  if reward.Type == "Coins" then
    ls.Coins.Value += reward.Amount
  elseif reward.Type == "Speed" then
    ls.SpeedLevel.Value = math.min(25, ls.SpeedLevel.Value + reward.Amount)
  end
  spinEvent:FireClient(player, "LUCKY SPIN: You won " .. reward.Name)
end)
