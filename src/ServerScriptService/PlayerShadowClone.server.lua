local Players = game:GetService("Players")
local Debris = game:GetService("Debris")
Players.PlayerAdded:Connect(function(p)
  p.CharacterAdded:Connect(function(char)
    local root = char:WaitForChild("HumanoidRootPart", 5)
    if not root then return end
    task.spawn(function()
      while char.Parent and root.Parent do
        local ghost = Instance.new("Part", workspace)
        ghost.Size = Vector3.new(2, 4, 1)
        ghost.CFrame = root.CFrame
        ghost.Anchored = true
        ghost.CanCollide = false
        ghost.Material = Enum.Material.Neon
        ghost.Color = Color3.fromRGB(0, 180, 255)
        ghost.Transparency = 0.75
        Debris:AddItem(ghost, 0.35)
        task.wait(0.4)
      end
    end)
  end)
end)
