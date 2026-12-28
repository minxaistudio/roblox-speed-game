local ReplicatedStorage = game:GetService("ReplicatedStorage")
local shopEvent = ReplicatedStorage:FindFirstChild("ShopEvent") or Instance.new("RemoteEvent", ReplicatedStorage)
shopEvent.Name = "ShopEvent"

shopEvent.OnServerEvent:Connect(function(player, item)
  local ls = player:FindFirstChild("leaderstats")
  if not ls then return end
  local coins = ls:FindFirstChild("Coins")
  local speedLevel = ls:FindFirstChild("SpeedLevel")
  if not coins or not speedLevel then return end

  if item == "SpeedUpgrade" then
    local cost = speedLevel.Value * 100
    if coins.Value >= cost and speedLevel.Value < 25 then
      coins.Value -= cost
      speedLevel.Value += 1
      shopEvent:FireClient(player, "Success", "Speed Level " .. speedLevel.Value .. "!")
    else
      shopEvent:FireClient(player, "Error", "Need " .. cost .. " Coins!")
    end
  end
end)
