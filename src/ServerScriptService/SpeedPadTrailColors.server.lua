local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local pads = {
  { Pos = Vector3.new(-15, 3.5, 25), Color = Color3.fromRGB(255, 0, 100) },
  { Pos = Vector3.new(-25, 3.5, 25), Color = Color3.fromRGB(0, 255, 100) },
  { Pos = Vector3.new(-35, 3.5, 25), Color = Color3.fromRGB(180, 0, 255) },
}
for i, cfg in ipairs(pads) do
  local pad = Instance.new("Part", Workspace)
  pad.Name = "TrailColorPad_" .. i
  pad.Size = Vector3.new(6, 0.8, 6)
  pad.Position = cfg.Pos
  pad.Anchored = true
  pad.Material = Enum.Material.Neon
  pad.Color = cfg.Color
  pad.Touched:Connect(function(hit)
    local p = Players:GetPlayerFromCharacter(hit.Parent)
    local root = hit.Parent and hit.Parent:FindFirstChild("HumanoidRootPart")
    local tr = root and root:FindFirstChildOfClass("Trail")
    if p and tr then tr.Color = ColorSequence.new(cfg.Color) end
  end)
end
