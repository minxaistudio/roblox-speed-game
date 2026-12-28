local Workspace = game:GetService("Workspace")
local housesFolder = Workspace:FindFirstChild("PlayerHouses") or Instance.new("Folder", Workspace)
housesFolder.Name = "PlayerHouses"
housesFolder:ClearAllChildren()

local function buildHouse(name, pos, wallColor, roofColor, cost)
  local model = Instance.new("Model", housesFolder)
  model.Name = name

  local floor = Instance.new("Part", model)
  floor.Size = Vector3.new(26, 1, 22)
  floor.Position = pos
  floor.Anchored = true
  floor.Material = Enum.Material.WoodPlanks
  floor.Color = Color3.fromRGB(120, 80, 45)

  local walls = {
    { Vector3.new(26, 12, 1), Vector3.new(0, 6.5, -10.5) },
    { Vector3.new(1, 12, 22), Vector3.new(-12.5, 6.5, 0) },
    { Vector3.new(1, 12, 22), Vector3.new(12.5, 6.5, 0) },
  }
  for _, w in ipairs(walls) do
    local p = Instance.new("Part", model)
    p.Size = w[1]
    p.Position = pos + w[2]
    p.Anchored = true
    p.Color = wallColor
    p.Material = Enum.Material.Concrete
  end

  local roof = Instance.new("Part", model)
  roof.Size = Vector3.new(28, 2, 24)
  roof.Position = pos + Vector3.new(0, 13.5, 0)
  roof.Anchored = true
  roof.Color = roofColor
  roof.Material = Enum.Material.Slate

  local signPart = Instance.new("Part", model)
  signPart.Size = Vector3.new(10, 3, 0.5)
  signPart.Position = pos + Vector3.new(0, 16.5, 10)
  signPart.Anchored = true
  signPart.Color = Color3.fromRGB(20, 20, 25)
  local gui = Instance.new("SurfaceGui", signPart)
  local lbl = Instance.new("TextLabel", gui)
  lbl.Size = UDim2.new(1, 0, 1, 0)
  lbl.BackgroundTransparency = 1
  lbl.TextColor3 = Color3.fromRGB(255, 220, 0)
  lbl.TextScaled = true
  lbl.Font = Enum.Font.GothamBold
  lbl.Text = name .. " (" .. cost .. " Coins)"
end

buildHouse("Starter Villa", Vector3.new(35, 3.6, 45), Color3.fromRGB(235, 235, 240), Color3.fromRGB(200, 60, 50), 250)
buildHouse("Royal Mansion", Vector3.new(-35, 3.6, 45), Color3.fromRGB(245, 240, 225), Color3.fromRGB(35, 95, 180), 1000)
