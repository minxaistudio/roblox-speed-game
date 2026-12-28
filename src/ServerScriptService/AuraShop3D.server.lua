local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")

local auraFolder = Workspace:FindFirstChild("AuraShop") or Instance.new("Folder", Workspace)
auraFolder.Name = "AuraShop"
auraFolder:ClearAllChildren()

local AURAS = {
  { Name = "Fire Aura", Pos = Vector3.new(18, 3.5, 18), Cost = 300, Color = Color3.fromRGB(255, 80, 0) },
  { Name = "Frost Aura", Pos = Vector3.new(28, 3.5, 18), Cost = 600, Color = Color3.fromRGB(80, 220, 255) },
  { Name = "Void Aura", Pos = Vector3.new(38, 3.5, 18), Cost = 1200, Color = Color3.fromRGB(160, 0, 255) },
}

for _, cfg in ipairs(AURAS) do
  local pad = Instance.new("Part", auraFolder)
  pad.Name = cfg.Name
  pad.Size = Vector3.new(6, 0.8, 6)
  pad.Position = cfg.Pos
  pad.Anchored = true
  pad.Material = Enum.Material.Neon
  pad.Color = cfg.Color

  local bb = Instance.new("BillboardGui", pad)
  bb.Size = UDim2.new(0, 120, 0, 35)
  bb.StudsOffset = Vector3.new(0, 4.5, 0)
  bb.AlwaysOnTop = true
  local lbl = Instance.new("TextLabel", bb)
  lbl.Size = UDim2.new(1, 0, 1, 0)
  lbl.BackgroundTransparency = 1
  lbl.Text = cfg.Name .. "\n(" .. cfg.Cost .. " Coins)"
  lbl.TextColor3 = cfg.Color
  lbl.TextStrokeTransparency = 0
  lbl.Font = Enum.Font.GothamBold
  lbl.TextScaled = true

  local cd = {}
  pad.Touched:Connect(function(hit)
    local player = Players:GetPlayerFromCharacter(hit.Parent)
    local root = hit.Parent and hit.Parent:FindFirstChild("HumanoidRootPart")
    local ls = player and player:FindFirstChild("leaderstats")
    if not player or not root or not ls then return end
    if cd[player.UserId] and os.clock() - cd[player.UserId] < 3 then return end
    cd[player.UserId] = os.clock()

    if ls.Coins.Value >= cfg.Cost then
      ls.Coins.Value -= cfg.Cost
      local old = root:FindFirstChild("EquippedAura")
      if old then old:Destroy() end
      local pe = Instance.new("ParticleEmitter", root)
      pe.Name = "EquippedAura"
      pe.Color = ColorSequence.new(cfg.Color)
      pe.Rate = 18
      pe.Lifetime = NumberRange.new(0.6, 1.2)
      pe.Speed = NumberRange.new(2, 4)
      pe.Size = NumberSequence.new(0.8, 0.1)
    end
  end)
end
