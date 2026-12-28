local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

Players.PlayerAdded:Connect(function(player)
  local ls = player:WaitForChild("leaderstats", 10)
  local spd = ls and ls:WaitForChild("SpeedLevel", 10)
  if not spd then return end

  spd.Changed:Connect(function()
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return end

    local ring = Instance.new("Part", workspace)
    ring.Name = "LevelUpBurst"
    ring.Shape = Enum.PartType.Ball
    ring.Size = Vector3.new(2, 2, 2)
    ring.Position = root.Position
    ring.Anchored = true
    ring.CanCollide = false
    ring.Material = Enum.Material.Neon
    ring.Color = Color3.fromRGB(255, 215, 0)
    ring.Transparency = 0.2

    local tw = TweenService:Create(ring, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
      Size = Vector3.new(22, 22, 22),
      Transparency = 1
    })
    tw:Play()
    game:GetService("Debris"):AddItem(ring, 0.7)
  end)
end)
