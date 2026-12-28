local Players = game:GetService("Players")
Players.PlayerAdded:Connect(function(p)
  p.CharacterAdded:Connect(function(char)
    local head = char:WaitForChild("Head", 5)
    if not head then return end
    local bb = Instance.new("BillboardGui", head)
    bb.Name = "RankClanTag"
    bb.Size = UDim2.new(0, 140, 0, 30)
    bb.StudsOffset = Vector3.new(0, 3.2, 0)
    bb.AlwaysOnTop = true
    local lbl = Instance.new("TextLabel", bb)
    lbl.Size = UDim2.new(1, 0, 1, 0)
    lbl.BackgroundTransparency = 1
    lbl.TextColor3 = Color3.fromRGB(0, 225, 255)
    lbl.TextStrokeTransparency = 0
    lbl.Font = Enum.Font.GothamBold
    lbl.TextScaled = true
    task.spawn(function()
      while head.Parent and p.Parent do
        local r = p:FindFirstChild("SpeedRank") and p.SpeedRank.Value or "ROOKIE"
        local c = p:FindFirstChild("Clan") and p.Clan.Value or "None"
        lbl.Text = (c ~= "None" and ("[" .. c .. "] ") or "") .. r
        task.wait(2)
      end
    end)
  end)
end)
