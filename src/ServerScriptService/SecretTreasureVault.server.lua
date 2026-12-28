local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")

local vault = Instance.new("Part", Workspace)
vault.Name = "SecretVault"
vault.Size = Vector3.new(12, 10, 12)
vault.Position = Vector3.new(0, 5, 82)
vault.Anchored = true
vault.CanCollide = false
vault.Material = Enum.Material.Neon
vault.Color = Color3.fromRGB(255, 190, 0)
vault.Transparency = 0.55

local bb = Instance.new("BillboardGui", vault)
bb.Size = UDim2.new(0, 160, 0, 35)
bb.StudsOffset = Vector3.new(0, 8, 0)
bb.AlwaysOnTop = true
local lbl = Instance.new("TextLabel", bb)
lbl.Size = UDim2.new(1, 0, 1, 0)
lbl.BackgroundTransparency = 1
lbl.Text = "SECRET VAULT (+500)"
lbl.TextColor3 = Color3.fromRGB(255, 230, 50)
lbl.TextStrokeTransparency = 0
lbl.Font = Enum.Font.GothamBold
lbl.TextScaled = true

local vaultCD = {}
vault.Touched:Connect(function(hit)
  local player = Players:GetPlayerFromCharacter(hit.Parent)
  local ls = player and player:FindFirstChild("leaderstats")
  if not player or not ls then return end
  local now = os.clock()
  if vaultCD[player.UserId] and now - vaultCD[player.UserId] < 180 then return end
  vaultCD[player.UserId] = now
  ls.Coins.Value += 500
end)
