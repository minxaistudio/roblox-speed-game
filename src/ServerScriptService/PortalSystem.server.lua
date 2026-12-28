local Workspace = game:GetService("Workspace")
local portalFolder = Workspace:FindFirstChild("Portals") or Instance.new("Folder", Workspace)
portalFolder.Name = "Portals"
portalFolder:ClearAllChildren()

local PORTALS = {
  { Name = "To Ice Island", Pos = Vector3.new(50, 5, 0), Dest = Vector3.new(205, 10, 0), Color = Color3.fromRGB(0, 210, 255) },
  { Name = "To Volcano Island", Pos = Vector3.new(-50, 5, 0), Dest = Vector3.new(-205, 12, 0), Color = Color3.fromRGB(255, 70, 0) },
  { Name = "Back From Ice", Pos = Vector3.new(200, 9, 25), Dest = Vector3.new(0, 6, 0), Color = Color3.fromRGB(80, 255, 120) },
  { Name = "Back From Volcano", Pos = Vector3.new(-200, 11, 25), Dest = Vector3.new(0, 6, 0), Color = Color3.fromRGB(80, 255, 120) },
}

for _, cfg in ipairs(PORTALS) do
  local part = Instance.new("Part", portalFolder)
  part.Name = cfg.Name
  part.Size = Vector3.new(8, 10, 1.5)
  part.Position = cfg.Pos
  part.Anchored = true
  part.CanCollide = false
  part.Material = Enum.Material.Neon
  part.Color = cfg.Color
  part.Transparency = 0.25

  local bb = Instance.new("BillboardGui", part)
  bb.Size = UDim2.new(0, 140, 0, 35)
  bb.StudsOffset = Vector3.new(0, 7, 0)
  bb.AlwaysOnTop = true
  local lbl = Instance.new("TextLabel", bb)
  lbl.Size = UDim2.new(1, 0, 1, 0)
  lbl.BackgroundTransparency = 1
  lbl.TextColor3 = Color3.new(1, 1, 1)
  lbl.TextStrokeTransparency = 0
  lbl.Font = Enum.Font.GothamBold
  lbl.TextScaled = true
  lbl.Text = cfg.Name

  part.Touched:Connect(function(hit)
    local char = hit.Parent
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if root and not root:FindFirstChild("PortalCD") then
      local tag = Instance.new("BoolValue", root)
      tag.Name = "PortalCD"
      game:GetService("Debris"):AddItem(tag, 2)
      root.CFrame = CFrame.new(cfg.Dest)
    end
  end)
end
