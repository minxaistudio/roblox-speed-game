local Players = game:GetService("Players")

local PLOTS = {
  { Name = "StarterPlot", Cost = 250, IncomePerTick = 20 },
  { Name = "LuxuryVilla", Cost = 1000, IncomePerTick = 100 },
}

local ownedPlots = {}

Players.PlayerAdded:Connect(function(player)
  ownedPlots[player.UserId] = {}
  task.spawn(function()
    while player.Parent do
      task.wait(10)
      local ls = player:FindFirstChild("leaderstats")
      if ls then
        local totalIncome = 0
        for _, plot in ipairs(PLOTS) do
          if ownedPlots[player.UserId][plot.Name] then
            totalIncome += plot.IncomePerTick
          end
        end
        if totalIncome > 0 then
          ls.Coins.Value += totalIncome
        end
      end
    end
  end)
end)

Players.PlayerRemoving:Connect(function(player)
  ownedPlots[player.UserId] = nil
end)
