local Players = game:GetService("Players")

local ADMINS = {
  ["RkmGamer99"] = true,
  ["minxaistudio"] = true,
}

Players.PlayerAdded:Connect(function(player)
  player.Chatted:Connect(function(msg)
    if player.UserId ~= game.CreatorId and not ADMINS[player.Name] then return end
    local args = string.split(msg, " ")
    local cmd = string.lower(args[1] or "")
    local ls = player:FindFirstChild("leaderstats")
    local char = player.Character
    local hum = char and char:FindFirstChild("Humanoid")

    if cmd == ":coins" and ls then
      local amt = tonumber(args[2]) or 1000
      ls.Coins.Value += amt
    elseif cmd == ":speed" and ls then
      local lvl = math.clamp(tonumber(args[2]) or 10, 1, 25)
      ls.SpeedLevel.Value = lvl
    elseif cmd == ":heal" and hum then
      hum.Health = hum.MaxHealth
    end
  end)
end)
