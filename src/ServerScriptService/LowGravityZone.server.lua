local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")

local zone = Instance.new("Part", Workspace)
zone.Name = "MoonJumpZone"
zone.Size = Vector3.new(35, 1, 35)
zone.Position = Vector3.new(0, 3.6, -55)
zone.Anchored = true
zone.Material = Enum.Material.Neon
zone.Color = Color3.fromRGB(160, 80, 255)
zone.Transparency = 0.4

local bb = Instance.new("BillboardGui", zone)
bb.Size = UDim2.new(0, 150, 0, 35)
bb.StudsOffset = Vector3.new(0, 6, 0)
bb.AlwaysOnTop = true
local lbl = Instance.new("TextLabel", bb)
lbl.Size = UDim2.new(1, 0, 1, 0)
lbl.BackgroundTransparency = 1
lbl.TextColor3 = Color3.fromRGB(220, 180, 255)
lbl.TextStrokeTransparency = 0
lbl.Font = Enum.Font.GothamBold
lbl.TextScaled = true
lbl.Text = "MOON JUMP ZONE"

zone.Touched:Connect(function(hit)
  local player = Players:GetPlayerFromCharacter(hit.Parent)
  local hum = hit.Parent and hit.Parent:FindFirstChild("Humanoid")
  if player and hum and not hum:FindFirstChild("MoonBoost") then
    local tag = Instance.new("BoolValue", hum)
    tag.Name = "MoonBoost"
    hum.JumpPower = 110
    hum.UseJumpPower = true
    task.delay(6, function()
      if hum and hum.Parent then hum.JumpPower = 50 end
      if tag and tag.Parent then tag:Destroy() end
    end)
  end
end)
