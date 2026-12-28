local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ev = ReplicatedStorage:FindFirstChild("QuestEvent") or Instance.new("RemoteEvent", ReplicatedStorage)
ev.Name = "QuestEvent"
local folder = Workspace:FindFirstChild("CoinRain") or Instance.new("Folder", Workspace)
folder.Name = "CoinRain"
task.spawn(function()
  while true do
    task.wait(240)
    ev:FireAllClients("COIN RAIN EVENT! Catch falling gold coins!")
    for i = 1, 15 do
      local c = Instance.new("Part", folder)
      c.Shape = Enum.PartType.Cylinder
      c.Size = Vector3.new(0.6, 2.5, 2.5)
      c.Position = Vector3.new(math.random(-60, 60), 65, math.random(-60, 60))
      c.Material = Enum.Material.Neon
      c.Color = Color3.fromRGB(255, 215, 0)
      c.Anchored = false
      local taken = false
      c.Touched:Connect(function(hit)
        if taken then return end
        local p = Players:GetPlayerFromCharacter(hit.Parent)
        local ls = p and p:FindFirstChild("leaderstats")
        if p and ls then
          taken = true
          ls.Coins.Value += 100
          c:Destroy()
        end
      end)
      game:GetService("Debris"):AddItem(c, 20)
      task.wait(0.8)
    end
  end
end)
