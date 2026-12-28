local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local ringFolder = Workspace:FindFirstChild("SpeedRings") or Instance.new("Folder", Workspace)
ringFolder.Name = "SpeedRings"
ringFolder:ClearAllChildren()

local RINGS = {
  Vector3.new(115, 10, 0),
  Vector3.new(155, 10, 0),
  Vector3.new(-115, 10, 0),
  Vector3.new(-155, 10, 0),
  Vector3.new(0, 9, 45),
}

for i, pos in ipairs(RINGS) do
  local ring = Instance.new("Part", ringFolder)
  ring.Name = "SpeedRing_" .. i
  ring.Shape = Enum.PartType.Cylinder
  ring.Size = Vector3.new(1.5, 14, 14)
  ring.Position = pos
  ring.Orientation = Vector3.new(0, 90, 0)
  ring.Anchored = true
  ring.CanCollide = false
  ring.Material = Enum.Material.Neon
  ring.Color = Color3.fromRGB(255, 220, 0)
  ring.Transparency = 0.35

  ring.Touched:Connect(function(hit)
    local player = Players:GetPlayerFromCharacter(hit.Parent)
    local ls = player and player:FindFirstChild("leaderstats")
    if player and ls and not player:FindFirstChild("RingCD_" .. i) then
      local cd = Instance.new("BoolValue", player)
      cd.Name = "RingCD_" .. i
      game:GetService("Debris"):AddItem(cd, 8)
      local mult = (_G.GetWeatherMultiplier and _G.GetWeatherMultiplier()) or 1
      ls.Coins.Value += 50 * mult
    end
  end)
end
