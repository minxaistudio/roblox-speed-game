local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")

local fruitFolder = Workspace:FindFirstChild("DevilFruits") or Instance.new("Folder", Workspace)
fruitFolder.Name = "DevilFruits"

local FRUITS = {
  { Name = "Flame Fruit", Color = Color3.fromRGB(255, 80, 0), Power = "SpeedBoost" },
  { Name = "Ice Fruit", Color = Color3.fromRGB(100, 220, 255), Power = "Shield" },
  { Name = "Dragon Fruit", Color = Color3.fromRGB(180, 0, 255), Power = "MegaCoin" },
}

local function spawnFruit()
  if #fruitFolder:GetChildren() >= 5 then return end
  local f = FRUITS[math.random(1, #FRUITS)]
  local part = Instance.new("Part", fruitFolder)
  part.Name = f.Name
  part.Shape = Enum.PartType.Ball
  part.Size = Vector3.new(2.2, 2.2, 2.2)
  part.Color = f.Color
  part.Material = Enum.Material.Neon
  part.Anchored = true
  part.Position = Vector3.new(math.random(-65, 65), 4.5, math.random(-65, 65))

  local light = Instance.new("PointLight", part)
  light.Color = f.Color
  light.Range = 14
  light.Brightness = 4

  local prompt = Instance.new("ProximityPrompt", part)
  prompt.ActionText = "Pick Up"
  prompt.ObjectText = f.Name
  prompt.HoldDuration = 0.5

  prompt.Triggered:Connect(function(player)
    local ls = player:FindFirstChild("leaderstats")
    if ls then
      if f.Power == "MegaCoin" then
        ls.Coins.Value += 300
      elseif f.Power == "SpeedBoost" then
        ls.SpeedLevel.Value = math.min(25, ls.SpeedLevel.Value + 1)
      else
        ls.Coins.Value += 150
      end
    end
    part:Destroy()
  end)
end

task.spawn(function()
  while true do
    spawnFruit()
    task.wait(12)
  end
end)
