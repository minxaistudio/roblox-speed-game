local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local folder = Workspace:FindFirstChild("LuckyBlocks") or Instance.new("Folder", Workspace)
folder.Name = "LuckyBlocks"
local function spawnBlock()
  if #folder:GetChildren() >= 5 then return end
  local b = Instance.new("Part", folder)
  b.Name = "LuckyBlock"
  b.Size = Vector3.new(4, 4, 4)
  b.Position = Vector3.new(math.random(-75, 75), 5, math.random(-75, 75))
  b.Anchored = true
  b.Material = Enum.Material.Neon
  b.Color = Color3.fromRGB(255, 225, 0)
  local sg = Instance.new("SurfaceGui", b)
  sg.Face = Enum.NormalId.Front
  local lbl = Instance.new("TextLabel", sg)
  lbl.Size = UDim2.new(1,0,1,0)
  lbl.BackgroundTransparency = 1
  lbl.Text = "?"
  lbl.TextColor3 = Color3.fromRGB(0,0,0)
  lbl.Font = Enum.Font.GothamBlack
  lbl.TextScaled = true
  local hitOnce = false
  b.Touched:Connect(function(hit)
    if hitOnce then return end
    local p = Players:GetPlayerFromCharacter(hit.Parent)
    local ls = p and p:FindFirstChild("leaderstats")
    if p and ls then
      hitOnce = true
      local r = math.random(1, 3)
      if r == 1 then ls.Coins.Value += 500
      elseif r == 2 then ls.SpeedLevel.Value = math.min(25, ls.SpeedLevel.Value + 1)
      else ls.Coins.Value += 150 end
      b:Destroy()
    end
  end)
end
task.spawn(function()
  while true do spawnBlock() task.wait(14) end
end)
