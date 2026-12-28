local Players = game:GetService("Players")

local function give3DKatana(player)
  local tool = Instance.new("Tool")
  tool.Name = "Shadow Katana"
  tool.RequiresHandle = true

  local handle = Instance.new("Part")
  handle.Name = "Handle"
  handle.Size = Vector3.new(0.4, 1.4, 0.4)
  handle.Color = Color3.fromRGB(25, 25, 30)
  handle.Material = Enum.Material.Fabric
  handle.Parent = tool

  local guard = Instance.new("Part")
  guard.Size = Vector3.new(1.1, 0.2, 0.7)
  guard.Color = Color3.fromRGB(255, 195, 0)
  guard.Material = Enum.Material.Metal
  guard.CanCollide = false
  guard.Parent = tool
  local gw = Instance.new("WeldConstraint", guard)
  gw.Part0 = handle
  gw.Part1 = guard
  guard.CFrame = handle.CFrame * CFrame.new(0, 0.75, 0)

  local blade = Instance.new("Part")
  blade.Size = Vector3.new(0.18, 4.5, 0.45)
  blade.Color = Color3.fromRGB(190, 235, 255)
  blade.Material = Enum.Material.Neon
  blade.CanCollide = false
  blade.Parent = tool
  local bw = Instance.new("WeldConstraint", blade)
  bw.Part0 = handle
  bw.Part1 = blade
  blade.CFrame = handle.CFrame * CFrame.new(0, 3.1, 0)

  local trailAtt0 = Instance.new("Attachment", blade)
  trailAtt0.Position = Vector3.new(0, -2, 0)
  local trailAtt1 = Instance.new("Attachment", blade)
  trailAtt1.Position = Vector3.new(0, 2.2, 0)
  local trail = Instance.new("Trail", blade)
  trail.Attachment0 = trailAtt0
  trail.Attachment1 = trailAtt1
  trail.Color = ColorSequence.new(Color3.fromRGB(0, 200, 255), Color3.fromRGB(180, 0, 255))
  trail.Lifetime = 0.25

  local cooldown = false
  tool.Activated:Connect(function()
    if cooldown then return end
    cooldown = true
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if root then
      for _, other in ipairs(Players:GetPlayers()) do
        if other ~= player and other.Character then
          local oRoot = other.Character:FindFirstChild("HumanoidRootPart")
          local oHum = other.Character:FindFirstChild("Humanoid")
          if oRoot and oHum and (oRoot.Position - root.Position).Magnitude <= 12 then
            oHum:TakeDamage(25)
          end
        end
      end
    end
    task.wait(0.45)
    cooldown = false
  end)

  tool.Parent = player:WaitForChild("Backpack")
end

Players.PlayerAdded:Connect(function(player)
  player.CharacterAdded:Connect(function()
    task.wait(0.5)
    give3DKatana(player)
  end)
end)
