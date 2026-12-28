local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local folder = Workspace:FindFirstChild("BoostCarpets") or Instance.new("Folder", Workspace)
folder.Name = "BoostCarpets"
folder:ClearAllChildren()
local SPOTS = {
  Vector3.new(0, 3.4, -35),
  Vector3.new(90, 3.4, 0),
  Vector3.new(-90, 3.4, 0),
}
for i, pos in ipairs(SPOTS) do
  local pad = Instance.new("Part", folder)
  pad.Name = "BoostCarpet_" .. i
  pad.Size = Vector3.new(10, 0.5, 16)
  pad.Position = pos
  pad.Anchored = true
  pad.Material = Enum.Material.Neon
  pad.Color = Color3.fromRGB(0, 255, 120)
  pad.Touched:Connect(function(hit)
    local p = Players:GetPlayerFromCharacter(hit.Parent)
    local hum = hit.Parent and hit.Parent:FindFirstChild("Humanoid")
    if p and hum and not hum:FindFirstChild("CarpetBoost") then
      local tag = Instance.new("BoolValue", hum)
      tag.Name = "CarpetBoost"
      hum.WalkSpeed += 25
      task.delay(4, function()
        if hum and hum.Parent then hum.WalkSpeed = math.max(16, hum.WalkSpeed - 25) end
        if tag and tag.Parent then tag:Destroy() end
      end)
    end
  end)
end
