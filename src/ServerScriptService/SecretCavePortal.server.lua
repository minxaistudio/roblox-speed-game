local Workspace = game:GetService("Workspace")
local p = Instance.new("Part", Workspace)
p.Name = "SecretCaveGate"
p.Size = Vector3.new(6, 8, 1.5)
p.Position = Vector3.new(-42, 7, -30)
p.Anchored = true
p.CanCollide = false
p.Material = Enum.Material.Neon
p.Color = Color3.fromRGB(160, 0, 255)
p.Touched:Connect(function(hit)
  local root = hit.Parent and hit.Parent:FindFirstChild("HumanoidRootPart")
  if root and not root:FindFirstChild("CaveCD") then
    local cd = Instance.new("BoolValue", root)
    cd.Name = "CaveCD"
    game:GetService("Debris"):AddItem(cd, 2)
    root.CFrame = CFrame.new(0, 8, 80)
  end
end)
