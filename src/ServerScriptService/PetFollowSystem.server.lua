local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local function spawnPet(player)
  local char = player.Character
  local root = char and char:FindFirstChild("HumanoidRootPart")
  if not root then return end

  local pet = Instance.new("Part")
  pet.Name = player.Name .. "_Pet"
  pet.Shape = Enum.PartType.Ball
  pet.Size = Vector3.new(1.5, 1.5, 1.5)
  pet.Color = Color3.fromRGB(0, 220, 255)
  pet.Material = Enum.Material.Neon
  pet.CanCollide = false
  pet.Anchored = true
  pet.Parent = workspace

  local light = Instance.new("PointLight", pet)
  light.Color = pet.Color
  light.Range = 8
  light.Brightness = 2

  local conn
  conn = RunService.Heartbeat:Connect(function()
    if not char.Parent or not root.Parent then
      pet:Destroy()
      conn:Disconnect()
      return
    end
    local targetPos = root.Position + root.CFrame.RightVector * 3 + Vector3.new(0, 1.5, 0)
    pet.Position = pet.Position:Lerp(targetPos, 0.15)
  end)
end

Players.PlayerAdded:Connect(function(player)
  player.CharacterAdded:Connect(function()
    task.wait(1)
    spawnPet(player)
  end)
end)
