local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")

local mapFolder = Workspace:FindFirstChild("GeneratedWorld") or Instance.new("Folder", Workspace)
mapFolder.Name = "GeneratedWorld"
mapFolder:ClearAllChildren()

Lighting.ClockTime = 14
Lighting.Brightness = 2
Lighting.Ambient = Color3.fromRGB(110, 120, 140)
local sky = Lighting:FindFirstChildOfClass("Sky") or Instance.new("Sky", Lighting)

local function makePart(name, size, pos, color, material, parent, shape)
  local p = Instance.new("Part")
  p.Name = name
  p.Size = size
  p.Position = pos
  p.Color = color
  p.Material = material or Enum.Material.Plastic
  p.Anchored = true
  p.Shape = shape or Enum.PartType.Block
  p.Parent = parent
  return p
end

local function makeIsland(name, center, radius, grassColor, rockColor)
  local island = Instance.new("Model", mapFolder)
  island.Name = name
  makePart("TopGrass", Vector3.new(radius * 2, 6, radius * 2), center, grassColor, Enum.Material.Grass, island, Enum.PartType.Cylinder).Orientation = Vector3.new(0, 0, 90)
  makePart("RockBase", Vector3.new(radius * 1.85, 22, radius * 1.85), center - Vector3.new(0, 13, 0), rockColor, Enum.Material.Rock, island, Enum.PartType.Cylinder).Orientation = Vector3.new(0, 0, 90)

  for i = 1, 10 do
    local angle = (i / 10) * math.pi * 2
    local dist = radius * math.random(45, 78) / 100
    local tx = center.X + math.cos(angle) * dist
    local tz = center.Z + math.sin(angle) * dist
    local trunkPos = Vector3.new(tx, center.Y + 9, tz)
    makePart("TreeTrunk", Vector3.new(2.5, 14, 2.5), trunkPos, Color3.fromRGB(105, 65, 35), Enum.Material.Wood, island)
    makePart("TreeLeaves", Vector3.new(11, 10, 11), trunkPos + Vector3.new(0, 8, 0), Color3.fromRGB(45, 145, 55), Enum.Material.Grass, island, Enum.PartType.Ball)
  end
end

local function makeBridge(p1, p2)
  local bridge = Instance.new("Model", mapFolder)
  bridge.Name = "Bridge"
  local dist = (p2 - p1).Magnitude
  local mid = (p1 + p2) / 2
  local deck = makePart("Deck", Vector3.new(12, 1.5, dist), mid, Color3.fromRGB(130, 85, 45), Enum.Material.WoodPlanks, bridge)
  deck.CFrame = CFrame.lookAt(mid, p2)
end

makePart("OceanWater", Vector3.new(1200, 4, 1200), Vector3.new(0, -14, 0), Color3.fromRGB(15, 115, 185), Enum.Material.Glass, mapFolder).Transparency = 0.2

local spawnCenter = Vector3.new(0, 0, 0)
local iceCenter = Vector3.new(220, 4, 0)
local volcanoCenter = Vector3.new(-220, 6, 0)

makeIsland("StarterIsland", spawnCenter, 95, Color3.fromRGB(65, 175, 75), Color3.fromRGB(95, 90, 85))
makeIsland("IceIsland", iceCenter, 75, Color3.fromRGB(190, 230, 255), Color3.fromRGB(120, 150, 180))
makeIsland("VolcanoIsland", volcanoCenter, 80, Color3.fromRGB(65, 40, 40), Color3.fromRGB(35, 30, 30))

makeBridge(spawnCenter + Vector3.new(90, 3, 0), iceCenter - Vector3.new(70, 1, 0))
makeBridge(spawnCenter - Vector3.new(90, -3, 0), volcanoCenter + Vector3.new(75, -3, 0))

local spawnPad = Instance.new("SpawnLocation", mapFolder)
spawnPad.Size = Vector3.new(16, 1, 16)
spawnPad.Position = Vector3.new(0, 3.6, 0)
spawnPad.Anchored = true
spawnPad.Material = Enum.Material.Neon
spawnPad.Color = Color3.fromRGB(0, 200, 255)
