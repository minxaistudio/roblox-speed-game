local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")

local runway = Instance.new("Part", Workspace)
runway.Name = "TurboRunway"
runway.Size = Vector3.new(16, 0.8, 70)
runway.Position = Vector3.new(0, 3.4, -95)
runway.Anchored = true
runway.Material = Enum.Material.Neon
runway.Color = Color3.fromRGB(0, 255, 220)

runway.Touched:Connect(function(hit)
  local player = Players:GetPlayerFromCharacter(hit.Parent)
  local hum = hit.Parent and hit.Parent:FindFirstChild("Humanoid")
  if player and hum and not hum:FindFirstChild("TurboCD") then
    local cd = Instance.new("BoolValue", hum)
    cd.Name = "TurboCD"
    local oldSpeed = hum.WalkSpeed
    hum.WalkSpeed = oldSpeed + 45
    task.delay(3.5, function()
      if hum and hum.Parent then hum.WalkSpeed = oldSpeed end
      if cd and cd.Parent then cd:Destroy() end
    end)
  end
end)
