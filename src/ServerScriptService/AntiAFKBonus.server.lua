local Players = game:GetService("Players")
Players.PlayerAdded:Connect(function(p)
  local active = Instance.new("BoolValue", p)
  active.Name = "ActivePlayer"
  active.Value = true
end)
