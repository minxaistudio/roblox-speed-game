local Players = game:GetService("Players")
Players.PlayerAdded:Connect(function(p)
  local clan = Instance.new("StringValue", p)
  clan.Name = "Clan"
  clan.Value = "None"
  p.Chatted:Connect(function(msg)
    local args = string.split(msg, " ")
    if string.lower(args[1] or "") == ":clan" and args[2] then
      clan.Value = string.sub(args[2], 1, 12)
    end
  end)
end)
