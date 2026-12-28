local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

local tradeEvent = ReplicatedStorage:FindFirstChild("TradeEvent") or Instance.new("RemoteEvent", ReplicatedStorage)
tradeEvent.Name = "TradeEvent"

local activeTrades = {}

tradeEvent.OnServerEvent:Connect(function(player, action, targetOrData)
  if action == "Request" then
    local target = Players:FindFirstChild(tostring(targetOrData))
    if target and target ~= player then
      activeTrades[target.UserId] = player.UserId
      tradeEvent:FireClient(target, "Incoming", player.Name)
    end
  elseif action == "Accept" then
    local senderId = activeTrades[player.UserId]
    local sender = senderId and Players:GetPlayerByUserId(senderId)
    if sender then
      activeTrades[player.UserId] = nil
      tradeEvent:FireClient(player, "Started", sender.Name)
      tradeEvent:FireClient(sender, "Started", player.Name)
    end
  elseif action == "SendCoins" then
    local target = Players:FindFirstChild(tostring(targetOrData.Target))
    local amount = math.floor(tonumber(targetOrData.Amount) or 0)
    local ls = player:FindFirstChild("leaderstats")
    local tLs = target and target:FindFirstChild("leaderstats")
    if target and target ~= player and amount > 0 and ls and tLs and ls.Coins.Value >= amount then
      ls.Coins.Value -= amount
      tLs.Coins.Value += amount
      tradeEvent:FireClient(player, "Success", "Sent " .. amount .. " Coins to " .. target.Name)
      tradeEvent:FireClient(target, "Success", "Received " .. amount .. " Coins from " .. player.Name)
    end
  end
end)
