local Players = game:GetService("Players")
Players.PlayerAdded:Connect(function(p)
  local badge = Instance.new("StringValue", p)
  badge.Name = "PlayerBadge"
  badge.Value = (p.UserId == game.CreatorId) and "OWNER" or "PLAYER"
end)
