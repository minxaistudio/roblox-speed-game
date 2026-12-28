local Workspace = game:GetService("Workspace")
local pad = Instance.new("Part", Workspace)
pad.Name = "HealPad3D"
pad.Size = Vector3.new(8, 0.8, 8)
pad.Position = Vector3.new(22, 3.5, -10)
pad.Anchored = true
pad.Material = Enum.Material.Neon
pad.Color = Color3.fromRGB(50, 255, 100)
pad.Touched:Connect(function(hit)
  local hum = hit.Parent and hit.Parent:FindFirstChild("Humanoid")
  if hum and hum.Health > 0 and hum.Health < hum.MaxHealth then
    hum.Health = hum.MaxHealth
  end
end)
