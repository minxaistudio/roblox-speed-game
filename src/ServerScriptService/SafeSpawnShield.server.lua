local Players = game:GetService("Players")
Players.PlayerAdded:Connect(function(p)
  p.CharacterAdded:Connect(function(char)
    local ff = Instance.new("ForceField", char)
    ff.Name = "SpawnShield"
    ff.Visible = true
    game:GetService("Debris"):AddItem(ff, 5)
  end)
end)
