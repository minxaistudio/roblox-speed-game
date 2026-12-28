local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local folder = Workspace:FindFirstChild("BossDrops") or Instance.new("Folder", Workspace)
folder.Name = "BossDrops"
task.spawn(function()
  while true do
    task.wait(90)
    local orb = Instance.new("Part", folder)
    orb.Name = "BossLootOrb"
    orb.Shape = Enum.PartType.Ball
    orb.Size = Vector3.new(3.5, 3.5, 3.5)
    orb.Position = Vector3.new(math.random(-20, 20), 6, math.random(-20, 20))
    orb.Anchored = true
    orb.CanCollide = false
    orb.Material = Enum.Material.Neon
    orb.Color = Color3.fromRGB(255, 50, 220)
    local hitOnce = false
    orb.Touched:Connect(function(hit)
      if hitOnce then return end
      local p = Players:GetPlayerFromCharacter(hit.Parent)
      local ls = p and p:FindFirstChild("leaderstats")
      if p and ls then
        hitOnce = true
        ls.Coins.Value += 350
        orb:Destroy()
      end
    end)
    game:GetService("Debris"):AddItem(orb, 45)
  end
end)
