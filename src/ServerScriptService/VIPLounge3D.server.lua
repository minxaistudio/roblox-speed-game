local Workspace = game:GetService("Workspace")
local vipFolder = Workspace:FindFirstChild("VIPLounge") or Instance.new("Folder", Workspace)
vipFolder.Name = "VIPLounge"
vipFolder:ClearAllChildren()

local floor = Instance.new("Part", vipFolder)
floor.Name = "VIPPlatform"
floor.Size = Vector3.new(40, 2, 40)
floor.Position = Vector3.new(0, 38, 0)
floor.Anchored = true
floor.Material = Enum.Material.Glass
floor.Color = Color3.fromRGB(255, 200, 0)
floor.Transparency = 0.25

local light = Instance.new("PointLight", floor)
light.Color = Color3.fromRGB(255, 215, 0)
light.Range = 35
light.Brightness = 3

local bb = Instance.new("BillboardGui", floor)
bb.Size = UDim2.new(0, 180, 0, 45)
bb.StudsOffset = Vector3.new(0, 10, 0)
bb.AlwaysOnTop = true
local lbl = Instance.new("TextLabel", bb)
lbl.Size = UDim2.new(1, 0, 1, 0)
lbl.BackgroundTransparency = 1
lbl.Text = "SKY VIP LOUNGE"
lbl.TextColor3 = Color3.fromRGB(255, 225, 0)
lbl.TextStrokeTransparency = 0
lbl.Font = Enum.Font.GothamBlack
lbl.TextScaled = true

local tpPad = Instance.new("Part", vipFolder)
tpPad.Name = "ToVIPLounge"
tpPad.Size = Vector3.new(8, 1, 8)
tpPad.Position = Vector3.new(28, 3.5, -20)
tpPad.Anchored = true
tpPad.Material = Enum.Material.Neon
tpPad.Color = Color3.fromRGB(255, 215, 0)
tpPad.Touched:Connect(function(hit)
  local root = hit.Parent and hit.Parent:FindFirstChild("HumanoidRootPart")
  if root and not root:FindFirstChild("VIPCD") then
    local cd = Instance.new("BoolValue", root)
    cd.Name = "VIPCD"
    game:GetService("Debris"):AddItem(cd, 2)
    root.CFrame = CFrame.new(0, 42, 0)
  end
end)
