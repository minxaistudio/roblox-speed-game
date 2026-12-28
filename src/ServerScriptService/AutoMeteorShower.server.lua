local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local folder = Workspace:FindFirstChild("Meteors") or Instance.new("Folder", Workspace)
folder.Name = "Meteors"
task.spawn(function()
  while true do
    task.wait(45)
    local m = Instance.new("Part", folder)
    m.Name = "CoinMeteor"
    m.Shape = Enum.PartType.Ball
    m.Size = Vector3.new(6, 6, 6)
    m.Position = Vector3.new(math.random(-80, 80), 90, math.random(-80, 80))
    m.Material = Enum.Material.Neon
    m.Color = Color3.fromRGB(255, 110, 0)
    m.Anchored = false
    local collected = false
    m.Touched:Connect(function(hit)
      if collected then return end
      local p = Players:GetPlayerFromCharacter(hit.Parent)
      local ls = p and p:FindFirstChild("leaderstats")
      if p and ls then
        collected = true
        ls.Coins.Value += 400
        m:Destroy()
      end
    end)
    game:GetService("Debris"):AddItem(m, 25)
  end
end)
