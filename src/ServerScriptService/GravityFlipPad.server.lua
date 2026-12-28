local Workspace = game:GetService("Workspace")
local Debris = game:GetService("Debris")
local pad = Instance.new("Part", Workspace)
pad.Name = "SuperBouncePad"
pad.Size = Vector3.new(10, 1, 10)
pad.Position = Vector3.new(0, 3.6, 35)
pad.Anchored = true
pad.Material = Enum.Material.Neon
pad.Color = Color3.fromRGB(255, 0, 255)
pad.Touched:Connect(function(hit)
  local root = hit.Parent and hit.Parent:FindFirstChild("HumanoidRootPart")
  if root and not root:FindFirstChild("BounceCD") then
    local cd = Instance.new("BoolValue", root)
    cd.Name = "BounceCD"
    Debris:AddItem(cd, 1.2)
    local bv = Instance.new("BodyVelocity", root)
    bv.MaxForce = Vector3.new(0, 1e5, 0)
    bv.Velocity = Vector3.new(0, 135, 0)
    Debris:AddItem(bv, 0.25)
  end
end)
