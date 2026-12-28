local Players = game:GetService("Players")

Players.PlayerAdded:Connect(function(player)
  player.CharacterAdded:Connect(function(char)
    local root = char:WaitForChild("HumanoidRootPart", 5)
    if not root then return end
    local a0 = Instance.new("Attachment", root)
    a0.Position = Vector3.new(0, 1.5, 0)
    local a1 = Instance.new("Attachment", root)
    a1.Position = Vector3.new(0, -1.5, 0)
    local trail = Instance.new("Trail", root)
    trail.Attachment0 = a0
    trail.Attachment1 = a1
    trail.Lifetime = 0.35
    trail.Color = ColorSequence.new(Color3.fromRGB(0, 220, 255), Color3.fromRGB(255, 85, 0))
    trail.LightEmission = 1
  end)
end)
