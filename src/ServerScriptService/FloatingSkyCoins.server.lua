local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")

local skyFolder = Workspace:FindFirstChild("SkyIslands") or Instance.new("Folder", Workspace)
skyFolder.Name = "SkyIslands"
skyFolder:ClearAllChildren()

local SPOTS = {
  Vector3.new(40, 18, -35),
  Vector3.new(55, 28, -50),
  Vector3.new(35, 38, -68),
}

for i, pos in ipairs(SPOTS) do
  local plat = Instance.new("Part", skyFolder)
  plat.Name = "SkyPlat_" .. i
  plat.Size = Vector3.new(12, 2, 12)
  plat.Position = pos
  plat.Anchored = true
  plat.Material = Enum.Material.SmoothPlastic
  plat.Color = Color3.fromRGB(120, 180, 255)

  local bonus = Instance.new("Part", skyFolder)
  bonus.Name = "SkyCoin_" .. i
  bonus.Shape = Enum.PartType.Ball
  bonus.Size = Vector3.new(2.5, 2.5, 2.5)
  bonus.Position = pos + Vector3.new(0, 3.5, 0)
  bonus.Anchored = true
  bonus.CanCollide = false
  bonus.Material = Enum.Material.Neon
  bonus.Color = Color3.fromRGB(255, 220, 0)

  local cd = {}
  bonus.Touched:Connect(function(hit)
    local p = Players:GetPlayerFromCharacter(hit.Parent)
    local ls = p and p:FindFirstChild("leaderstats")
    if not p or not ls then return end
    if cd[p.UserId] and os.clock() - cd[p.UserId] < 45 then return end
    cd[p.UserId] = os.clock()
    ls.Coins.Value += 150 * i
  end)
end
