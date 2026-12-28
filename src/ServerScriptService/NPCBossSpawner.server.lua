local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")

local npcFolder = Workspace:FindFirstChild("Enemies") or Instance.new("Folder", Workspace)
npcFolder.Name = "Enemies"
npcFolder:ClearAllChildren()

local BOSSES = {
  { Name = "Bandit Guard", Pos = Vector3.new(25, 6, -35), HP = 100, Reward = 60, Color = Color3.fromRGB(160, 50, 50), Size = 1 },
  { Name = "Ice Yeti", Pos = Vector3.new(220, 10, 20), HP = 350, Reward = 200, Color = Color3.fromRGB(110, 200, 255), Size = 1.6 },
  { Name = "Volcano Titan", Pos = Vector3.new(-220, 12, -20), HP = 800, Reward = 500, Color = Color3.fromRGB(255, 70, 0), Size = 2.2 },
}

local function spawnNPC(cfg)
  local model = Instance.new("Model", npcFolder)
  model.Name = cfg.Name

  local root = Instance.new("Part", model)
  root.Name = "HumanoidRootPart"
  root.Size = Vector3.new(3 * cfg.Size, 5 * cfg.Size, 2 * cfg.Size)
  root.Position = cfg.Pos
  root.Color = cfg.Color
  root.Material = Enum.Material.SmoothPlastic
  root.Anchored = false

  local hum = Instance.new("Humanoid", model)
  hum.MaxHealth = cfg.HP
  hum.Health = cfg.HP
  hum.WalkSpeed = 12

  model.PrimaryPart = root

  local bb = Instance.new("BillboardGui", root)
  bb.Size = UDim2.new(0, 140, 0, 40)
  bb.StudsOffset = Vector3.new(0, 4 * cfg.Size, 0)
  bb.AlwaysOnTop = true

  local lbl = Instance.new("TextLabel", bb)
  lbl.Size = UDim2.new(1, 0, 1, 0)
  lbl.BackgroundTransparency = 1
  lbl.TextColor3 = Color3.new(1, 1, 1)
  lbl.TextStrokeTransparency = 0
  lbl.TextScaled = true
  lbl.Font = Enum.Font.GothamBold
  lbl.Text = cfg.Name .. " [" .. cfg.HP .. " HP]"

  hum.HealthChanged:Connect(function(hp)
    lbl.Text = cfg.Name .. " [" .. math.max(0, math.floor(hp)) .. " HP]"
  end)

  hum.Died:Connect(function()
    for _, p in ipairs(Players:GetPlayers()) do
      local ls = p:FindFirstChild("leaderstats")
      local pRoot = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
      if ls and pRoot and (pRoot.Position - root.Position).Magnitude <= 40 then
        ls.Coins.Value += cfg.Reward
      end
    end
    task.wait(1)
    model:Destroy()
    task.wait(10)
    spawnNPC(cfg)
  end)

  task.spawn(function()
    while hum.Health > 0 and model.Parent do
      local nearest, dist = nil, 55
      for _, p in ipairs(Players:GetPlayers()) do
        local pRoot = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
        if pRoot then
          local d = (pRoot.Position - root.Position).Magnitude
          if d < dist then
            dist = d
            nearest = pRoot
          end
        end
      end
      if nearest then
        hum:MoveTo(nearest.Position)
        if dist < 6 * cfg.Size then
          local pHum = nearest.Parent:FindFirstChild("Humanoid")
          if pHum then pHum:TakeDamage(8) end
        end
      end
      task.wait(0.8)
    end
  end)
end

for _, cfg in ipairs(BOSSES) do
  spawnNPC(cfg)
end
