local Players = game:GetService("Players")
local player = Players.LocalPlayer
local function hook(char)
  local hum = char:WaitForChild("Humanoid", 5)
  if not hum then return end
  local last = hum.Health
  hum.HealthChanged:Connect(function(hp)
    if hp < last then
      local orig = hum.CameraOffset
      hum.CameraOffset = orig + Vector3.new(0.4, 0.3, 0)
      task.delay(0.08, function()
        if hum and hum.Parent then hum.CameraOffset = orig end
      end)
    end
    last = hp
  end)
end
if player.Character then hook(player.Character) end
player.CharacterAdded:Connect(hook)
