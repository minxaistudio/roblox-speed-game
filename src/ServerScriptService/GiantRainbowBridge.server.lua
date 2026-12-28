local Workspace = game:GetService("Workspace")
local bFolder = Workspace:FindFirstChild("RainbowBridge") or Instance.new("Folder", Workspace)
bFolder.Name = "RainbowBridge"
bFolder:ClearAllChildren()
local colors = {
  Color3.fromRGB(255,0,0), Color3.fromRGB(255,140,0), Color3.fromRGB(255,255,0),
  Color3.fromRGB(0,255,100), Color3.fromRGB(0,180,255), Color3.fromRGB(160,0,255)
}
for i = 1, 12 do
  local step = Instance.new("Part", bFolder)
  step.Size = Vector3.new(10, 1, 12)
  step.Position = Vector3.new(60 + (i * 12), 4 + math.sin(i * 0.5) * 3, 0)
  step.Anchored = true
  step.Material = Enum.Material.Neon
  step.Color = colors[((i - 1) % #colors) + 1]
end
