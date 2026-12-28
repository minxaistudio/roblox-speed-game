local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

Players.PlayerAdded:Connect(function(player)
  player.CharacterAdded:Connect(function(char)
    local hum = char:WaitForChild("Humanoid", 5)
    local root = char:WaitForChild("HumanoidRootPart", 5)
    if not hum or not root then return end

    local lastHp = hum.Health
    hum.HealthChanged:Connect(function(hp)
      if hp < lastHp then
        local flash = Instance.new("Part", workspace)
        flash.Shape = Enum.PartType.Ball
        flash.Size = Vector3.new(1.5, 1.5, 1.5)
        flash.Position = root.Position
        flash.Anchored = true
        flash.CanCollide = false
        flash.Material = Enum.Material.Neon
        flash.Color = Color3.fromRGB(255, 50, 50)
        flash.Transparency = 0.3

        TweenService:Create(flash, TweenInfo.new(0.25), {
          Size = Vector3.new(6, 6, 6),
          Transparency = 1
        }):Play()
        game:GetService("Debris"):AddItem(flash, 0.3)
      end
      lastHp = hp
    end)
  end)
end)
