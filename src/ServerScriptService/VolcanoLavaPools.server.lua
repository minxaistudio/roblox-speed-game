local Workspace = game:GetService("Workspace")
local lavaFolder = Workspace:FindFirstChild("LavaPools") or Instance.new("Folder", Workspace)
lavaFolder.Name = "LavaPools"
lavaFolder:ClearAllChildren()

local POOLS = {
  Vector3.new(-205, 3.6, -28),
  Vector3.new(-235, 3.6, 22),
}

for i, pos in ipairs(POOLS) do
  local pool = Instance.new("Part", lavaFolder)
  pool.Name = "LavaPool_" .. i
  pool.Shape = Enum.PartType.Cylinder
  pool.Size = Vector3.new(0.8, 18, 18)
  pool.Orientation = Vector3.new(0, 0, 90)
  pool.Position = pos
  pool.Anchored = true
  pool.Material = Enum.Material.Neon
  pool.Color = Color3.fromRGB(255, 65, 0)

  pool.Touched:Connect(function(hit)
    local hum = hit.Parent and hit.Parent:FindFirstChild("Humanoid")
    if hum and hum.Health > 0 then
      hum:TakeDamage(15)
    end
  end)
end
