local Players = game:GetService("Players")

Players.PlayerAdded:Connect(function(player)
  player.Chatted:Connect(function(msg)
    local cmd = string.lower(msg)
    if cmd == ":spawn" or cmd == ":unstuck" or cmd == "/spawn" then
      local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
      if root then
        root.CFrame = CFrame.new(0, 8, 0)
      end
    end
  end)
end)
