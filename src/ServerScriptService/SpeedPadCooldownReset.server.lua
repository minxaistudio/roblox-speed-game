local Workspace = game:GetService("Workspace")
local pad = Instance.new("Part", Workspace)
pad.Name = "CooldownResetPad"
pad.Size = Vector3.new(8, 0.8, 8)
pad.Position = Vector3.new(-10, 3.5, 25)
pad.Anchored = true
pad.Material = Enum.Material.Neon
pad.Color = Color3.fromRGB(255, 255, 0)
pad.Touched:Connect(function(hit)
  local char = hit.Parent
  local hum = char and char:FindFirstChild("Humanoid")
  local root = char and char:FindFirstChild("HumanoidRootPart")
  if hum then
    for _, v in ipairs({"TurboCD", "MoonBoost", "CarpetBoost"}) do
      local obj = hum:FindFirstChild(v)
      if obj then obj:Destroy() end
    end
  end
  if root then
    for _, v in ipairs({"JumpCooldown", "PortalCD", "VIPCD", "BounceCD"}) do
      local obj = root:FindFirstChild(v)
      if obj then obj:Destroy() end
    end
  end
end)
