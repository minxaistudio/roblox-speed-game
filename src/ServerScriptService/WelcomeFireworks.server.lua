local Players = game:GetService("Players")
local Debris = game:GetService("Debris")
Players.PlayerAdded:Connect(function(p)
  p.CharacterAdded:Connect(function(char)
    local root = char:WaitForChild("HumanoidRootPart", 5)
    if not root then return end
    local burst = Instance.new("Part", workspace)
    burst.Size = Vector3.new(1, 1, 1)
    burst.Position = root.Position + Vector3.new(0, 6, 0)
    burst.Anchored = true
    burst.CanCollide = false
    burst.Transparency = 1
    local pe = Instance.new("ParticleEmitter", burst)
    pe.Color = ColorSequence.new(Color3.fromRGB(255, 215, 0), Color3.fromRGB(0, 220, 255))
    pe.Rate = 50
    pe.Lifetime = NumberRange.new(0.8, 1.4)
    pe.Speed = NumberRange.new(12, 20)
    pe.SpreadAngle = Vector2.new(180, 180)
    task.delay(0.4, function() pe.Enabled = false end)
    Debris:AddItem(burst, 2.5)
  end)
end)
