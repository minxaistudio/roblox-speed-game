local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local folder = Workspace:FindFirstChild("BonusOrbs") or Instance.new("Folder", Workspace)
folder.Name = "BonusOrbs"
for i = 1, 6 do
  local orb = Instance.new("Part", folder)
  orb.Name = "MiniOrb_" .. i
  orb.Shape = Enum.PartType.Ball
  orb.Size = Vector3.new(2, 2, 2)
  orb.Position = Vector3.new(-60 + (i * 20), 5, 40)
  orb.Anchored = true
  orb.CanCollide = false
  orb.Material = Enum.Material.Neon
  orb.Color = Color3.fromRGB(255, 230, 0)
  local cd = {}
  orb.Touched:Connect(function(hit)
    local p = Players:GetPlayerFromCharacter(hit.Parent)
    local ls = p and p:FindFirstChild("leaderstats")
    if not p or not ls then return end
    if cd[p.UserId] and os.clock() - cd[p.UserId] < 15 then return end
    cd[p.UserId] = os.clock()
    ls.Coins.Value += 40
  end)
end
