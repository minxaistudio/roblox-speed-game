local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")

local camp = Instance.new("Part", Workspace)
camp.Name = "HealingCampfire"
camp.Shape = Enum.PartType.Cylinder
camp.Size = Vector3.new(1.5, 8, 8)
camp.Orientation = Vector3.new(0, 0, 90)
camp.Position = Vector3.new(15, 3.8, -5)
camp.Anchored = true
camp.Material = Enum.Material.Neon
camp.Color = Color3.fromRGB(255, 130, 0)

local pe = Instance.new("ParticleEmitter", camp)
pe.Color = ColorSequence.new(Color3.fromRGB(255, 170, 0), Color3.fromRGB(255, 40, 0))
pe.Rate = 25
pe.Lifetime = NumberRange.new(0.8, 1.5)
pe.Speed = NumberRange.new(3, 6)
pe.Size = NumberSequence.new(1.2, 0.2)

local bb = Instance.new("BillboardGui", camp)
bb.Size = UDim2.new(0, 140, 0, 35)
bb.StudsOffset = Vector3.new(0, 5, 0)
bb.AlwaysOnTop = true
local lbl = Instance.new("TextLabel", bb)
lbl.Size = UDim2.new(1, 0, 1, 0)
lbl.BackgroundTransparency = 1
lbl.Text = "HEAL CAMPFIRE"
lbl.TextColor3 = Color3.fromRGB(100, 255, 140)
lbl.TextStrokeTransparency = 0
lbl.Font = Enum.Font.GothamBold
lbl.TextScaled = true

task.spawn(function()
  while true do
    for _, p in ipairs(Players:GetPlayers()) do
      local char = p.Character
      local root = char and char:FindFirstChild("HumanoidRootPart")
      local hum = char and char:FindFirstChild("Humanoid")
      if root and hum and hum.Health > 0 and (root.Position - camp.Position).Magnitude <= 14 then
        hum.Health = math.min(hum.MaxHealth, hum.Health + 8)
      end
    end
    task.wait(1)
  end
end)
