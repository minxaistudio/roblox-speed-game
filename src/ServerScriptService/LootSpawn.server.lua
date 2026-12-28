local Debris = game:GetService("Debris")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local unboxEvent = ReplicatedStorage:FindFirstChild("UnboxEvent") or Instance.new("RemoteEvent", ReplicatedStorage)
unboxEvent.Name = "UnboxEvent"
local LOOT_TYPES = {
  { Name = "Common Orb", Color = Color3.fromRGB(180, 180, 180), Coins = 15, Chance = 60 },
  { Name = "Rare Chest", Color = Color3.fromRGB(0, 170, 255), Coins = 50, Chance = 30 },
  { Name = "Mythical Fruit", Color = Color3.fromRGB(255, 85, 0), Coins = 250, Chance = 10 },
}
local function pickLoot()
  local roll = math.random(1, 100)
  local total = 0
  for _, loot in ipairs(LOOT_TYPES) do
    total += loot.Chance
    if roll <= total then
      return loot
    end
  end
  return LOOT_TYPES[1]
end
local function spawnLoot()
  local loot = pickLoot()
  local orb = Instance.new("Part")
  orb.Name = loot.Name
  orb.Shape = Enum.PartType.Ball
  orb.Size = Vector3.new(2.5, 2.5, 2.5)
  orb.Material = Enum.Material.Neon
  orb.Color = loot.Color
  orb.Anchored = true
  orb.CanCollide = false
  orb.Position = Vector3.new(math.random(-80, 80), 4, math.random(-80, 80))
  orb.Parent = workspace
  local light = Instance.new("PointLight", orb)
  light.Color = loot.Color
  light.Range = 12
  light.Brightness = 3
  local touched = false
  orb.Touched:Connect(function(hit)
    if touched then return end
    local player = game.Players:GetPlayerFromCharacter(hit.Parent)
    if player and player:FindFirstChild("leaderstats") then
      touched = true
      player.leaderstats.Coins.Value += loot.Coins
      unboxEvent:FireClient(player, loot.Name, loot.Color, loot.Coins)
      orb:Destroy()
    end
  end)
  Debris:AddItem(orb, 30)
end
while true do
  spawnLoot()
  task.wait(2)
end
