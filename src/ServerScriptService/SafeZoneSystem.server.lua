local Workspace = game:GetService("Workspace")
local safeZone = Instance.new("Part", Workspace)
safeZone.Name = "SpawnSafeZone"
safeZone.Shape = Enum.PartType.Cylinder
safeZone.Size = Vector3.new(1, 55, 55)
safeZone.Orientation = Vector3.new(0, 0, 90)
safeZone.Position = Vector3.new(0, 3.2, 0)
safeZone.Anchored = true
safeZone.CanCollide = false
safeZone.Material = Enum.Material.Neon
safeZone.Color = Color3.fromRGB(0, 255, 130)
safeZone.Transparency = 0.75

safeZone.Touched:Connect(function(hit)
  local char = hit.Parent
  local hum = char and char:FindFirstChild("Humanoid")
  if hum and not char:FindFirstChildOfClass("ForceField") then
    local ff = Instance.new("ForceField", char)
    ff.Visible = false
    game:GetService("Debris"):AddItem(ff, 2)
  end
end)
