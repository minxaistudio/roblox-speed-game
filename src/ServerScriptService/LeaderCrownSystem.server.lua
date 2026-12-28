local Players = game:GetService("Players")

task.spawn(function()
  while true do
    local topPlayer, maxCoins = nil, -1
    for _, p in ipairs(Players:GetPlayers()) do
      local ls = p:FindFirstChild("leaderstats")
      local coins = ls and ls:FindFirstChild("Coins")
      if coins and coins.Value > maxCoins then
        maxCoins = coins.Value
        topPlayer = p
      end
    end

    for _, p in ipairs(Players:GetPlayers()) do
      local head = p.Character and p.Character:FindFirstChild("Head")
      if head then
        local existing = head:FindFirstChild("KingCrown")
        if p == topPlayer and maxCoins > 0 then
          if not existing then
            local bb = Instance.new("BillboardGui", head)
            bb.Name = "KingCrown"
            bb.Size = UDim2.new(0, 60, 0, 35)
            bb.StudsOffset = Vector3.new(0, 4.8, 0)
            bb.AlwaysOnTop = true
            local lbl = Instance.new("TextLabel", bb)
            lbl.Size = UDim2.new(1, 0, 1, 0)
            lbl.BackgroundTransparency = 1
            lbl.Text = "#1 KING"
            lbl.TextColor3 = Color3.fromRGB(255, 215, 0)
            lbl.TextStrokeTransparency = 0
            lbl.Font = Enum.Font.GothamBlack
            lbl.TextScaled = true
          end
        elseif existing then
          existing:Destroy()
        end
      end
    end
    task.wait(3)
  end
end)
