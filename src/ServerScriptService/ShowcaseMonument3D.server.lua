local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")

local base = Instance.new("Part", Workspace)
base.Name = "ShowcasePedestal"
base.Shape = Enum.PartType.Cylinder
base.Size = Vector3.new(3, 10, 10)
base.Orientation = Vector3.new(0, 0, 90)
base.Position = Vector3.new(-18, 4.5, -18)
base.Anchored = true
base.Material = Enum.Material.Marble
base.Color = Color3.fromRGB(30, 30, 38)

local orb = Instance.new("Part", Workspace)
orb.Name = "ShowcaseFruit"
orb.Shape = Enum.PartType.Ball
orb.Size = Vector3.new(3.5, 3.5, 3.5)
orb.Position = Vector3.new(-18, 9, -18)
orb.Anchored = true
orb.CanCollide = false
orb.Material = Enum.Material.Neon
orb.Color = Color3.fromRGB(180, 0, 255)

local light = Instance.new("PointLight", orb)
light.Color = orb.Color
light.Range = 18
light.Brightness = 4

local t = 0
RunService.Heartbeat:Connect(function(dt)
  t += dt
  orb.Position = Vector3.new(-18, 9 + math.sin(t * 2) * 1.2, -18)
  orb.Orientation = Vector3.new(0, t * 90, 0)
end)
