local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local pad = Instance.new("Part", Workspace)
pad.Name = "SpeedPotionPad"
pad.Shape = Enum.PartType.Ball
pad.Size = Vector3.new(3, 3, 3)
pad.Position = Vector3.new(12, 5, 22)
pad.Anchored = true
pad.CanCollide = false
pad.Material = Enum.Material.Neon
pad.Color = Color3.fromRGB(0, 255, 255)
local cd = {}
pad.Touched:Connect(function(hit)
  local p = Players:GetPlayerFromCharacter(hit.Parent)
  local hum = hit.Parent and hit.Parent:FindFirstChild("Humanoid")
  if not p or not hum then return end
  if cd[p.UserId] and os.clock() - cd[p.UserId] < 15 then return end
  cd[p.UserId] = os.clock()
  hum.WalkSpeed += 30
  task.delay(10, function()
    if hum and hum.Parent then hum.WalkSpeed = math.max(16, hum.WalkSpeed - 30) end
  end)
end)
