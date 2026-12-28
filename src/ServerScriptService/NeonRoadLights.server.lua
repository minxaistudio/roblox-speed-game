local Workspace = game:GetService("Workspace")
local lFolder = Workspace:FindFirstChild("RoadLights") or Instance.new("Folder", Workspace)
lFolder.Name = "RoadLights"
lFolder:ClearAllChildren()
for i = -3, 3 do
  local pole = Instance.new("Part", lFolder)
  pole.Size = Vector3.new(1, 10, 1)
  pole.Position = Vector3.new(i * 18, 8, -12)
  pole.Anchored = true
  pole.Color = Color3.fromRGB(35, 35, 45)
  local lamp = Instance.new("Part", lFolder)
  lamp.Shape = Enum.PartType.Ball
  lamp.Size = Vector3.new(2, 2, 2)
  lamp.Position = Vector3.new(i * 18, 13.5, -12)
  lamp.Anchored = true
  lamp.Material = Enum.Material.Neon
  lamp.Color = Color3.fromRGB(255, 230, 120)
end
