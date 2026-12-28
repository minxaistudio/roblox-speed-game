local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local zFolder = Workspace:FindFirstChild("MultiplierZones") or Instance.new("Folder", Workspace)
zFolder.Name = "MultiplierZones"
zFolder:ClearAllChildren()
local ZONES = {
  { Name = "Ice2xZone", Pos = Vector3.new(210, 4, 0), Radius = 45, Mult = 2, Color = Color3.fromRGB(0, 210, 255) },
  { Name = "Volcano3xZone", Pos = Vector3.new(-210, 4, 0), Radius = 45, Mult = 3, Color = Color3.fromRGB(255, 80, 0) },
}
for _, z in ipairs(ZONES) do
  local pad = Instance.new("Part", zFolder)
  pad.Name = z.Name
  pad.Shape = Enum.PartType.Cylinder
  pad.Size = Vector3.new(0.5, z.Radius * 2, z.Radius * 2)
  pad.Orientation = Vector3.new(0, 0, 90)
  pad.Position = z.Pos
  pad.Anchored = true
  pad.CanCollide = false
  pad.Material = Enum.Material.Neon
  pad.Color = z.Color
  pad.Transparency = 0.8
end
task.spawn(function()
  while true do
    task.wait(10)
    for _, p in ipairs(Players:GetPlayers()) do
      local root = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
      local ls = p:FindFirstChild("leaderstats")
      if root and ls and ls:FindFirstChild("Coins") then
        for _, z in ipairs(ZONES) do
          if (root.Position - z.Pos).Magnitude <= z.Radius then
            ls.Coins.Value += 25 * z.Mult
          end
        end
      end
    end
  end
end)
