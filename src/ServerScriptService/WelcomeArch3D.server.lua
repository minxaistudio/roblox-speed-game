local Workspace = game:GetService("Workspace")
local arch = Workspace:FindFirstChild("WelcomeArch") or Instance.new("Folder", Workspace)
arch.Name = "WelcomeArch"
arch:ClearAllChildren()

local function pillar(x, z)
  local p = Instance.new("Part", arch)
  p.Size = Vector3.new(2, 14, 2)
  p.Position = Vector3.new(x, 10, z)
  p.Anchored = true
  p.Material = Enum.Material.Neon
  p.Color = Color3.fromRGB(0, 210, 255)
end

pillar(-12, -16)
pillar(12, -16)

local top = Instance.new("Part", arch)
top.Size = Vector3.new(26, 2.5, 2.5)
top.Position = Vector3.new(0, 17, -16)
top.Anchored = true
top.Material = Enum.Material.SmoothPlastic
top.Color = Color3.fromRGB(20, 25, 35)

local sg = Instance.new("SurfaceGui", top)
sg.Face = Enum.NormalId.Front
local lbl = Instance.new("TextLabel", sg)
lbl.Size = UDim2.new(1, 0, 1, 0)
lbl.BackgroundTransparency = 1
lbl.Text = "SPEED LOOT & OPEN"
lbl.TextColor3 = Color3.fromRGB(255, 220, 0)
lbl.Font = Enum.Font.GothamBlack
lbl.TextScaled = true
