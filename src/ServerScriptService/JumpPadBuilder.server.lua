local Workspace = game:GetService("Workspace")
local padFolder = Workspace:FindFirstChild("JumpPads") or Instance.new("Folder", Workspace)
padFolder.Name = "JumpPads"
padFolder:ClearAllChildren()

local PADS = {
  { Pos = Vector3.new(25, 3.6, 25), Power = 85, Color = Color3.fromRGB(0, 255, 170) },
  { Pos = Vector3.new(-25, 3.6, 25), Power = 110, Color = Color3.fromRGB(255, 170, 0) },
  { Pos = Vector3.new(220, 7.6, -20), Power = 120, Color = Color3.fromRGB(100, 200, 255) },
}

for i, cfg in ipairs(PADS) do
  local pad = Instance.new("Part", padFolder)
  pad.Name = "JumpPad_" .. i
  pad.Size = Vector3.new(8, 1, 8)
  pad.Position = cfg.Pos
  pad.Anchored = true
  pad.Material = Enum.Material.Neon
  pad.Color = cfg.Color

  pad.Touched:Connect(function(hit)
    local char = hit.Parent
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if root and not root:FindFirstChild("JumpCooldown") then
      local tag = Instance.new("BoolValue", root)
      tag.Name = "JumpCooldown"
      game:GetService("Debris"):AddItem(tag, 1)
      local bv = Instance.new("BodyVelocity", root)
      bv.MaxForce = Vector3.new(0, 1e5, 0)
      bv.Velocity = Vector3.new(0, cfg.Power, 0)
      game:GetService("Debris"):AddItem(bv, 0.2)
    end
  end)
end
