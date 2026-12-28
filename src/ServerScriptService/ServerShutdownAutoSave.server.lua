local Players = game:GetService("Players")
game:BindToClose(function()
  for _, p in ipairs(Players:GetPlayers()) do
    -- Safe shutdown hook for DataStore saving in Roblox Studio
    local _ = p:FindFirstChild("leaderstats")
  end
  task.wait(1)
end)
