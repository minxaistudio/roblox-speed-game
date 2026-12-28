local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")

local chestFolder = Workspace:FindFirstChild("TreasureChests") or Instance.new("Folder", Workspace)
chestFolder.Name = "TreasureChests"

local function spawnChest()
  if #chestFolder:GetChildren() >= 4 then return end
  local chest = Instance.new("Part", chestFolder)
  chest.Name = "GoldenChest"
  chest.Size = Vector3.new(4, 3, 3)
  chest.Position = Vector3.new(math.random(-70, 70), 4.5, math.random(-70, 70))
  chest.Anchored = true
  chest.Material = Enum.Material.Metal
  chest.Color = Color3.fromRGB(255, 200, 0)

  local light = Instance.new("PointLight", chest)
  light.Color = Color3.fromRGB(255, 215, 0)
  light.Range = 12
  light.Brightness = 3

  local opened = false
  chest.Touched:Connect(function(hit)
    if opened then return end
    local player = Players:GetPlayerFromCharacter(hit.Parent)
    local ls = player and player:FindFirstChild("leaderstats")
    if player and ls then
      opened = true
      local mult = (_G.GetWeatherMultiplier and _G.GetWeatherMultiplier()) or 1
      ls.Coins.Value += math.random(120, 350) * mult
      chest:Destroy()
    end
  end)
end

task.spawn(function()
  while true do
    spawnChest()
    task.wait(10)
  end
end)
