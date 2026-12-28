local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local spinEvent = ReplicatedStorage:FindFirstChild("SpinEvent") or Instance.new("RemoteEvent", ReplicatedStorage)
spinEvent.Name = "SpinEvent"

local pad = Instance.new("Part", Workspace)
pad.Name = "LuckySpinPad"
pad.Shape = Enum.PartType.Cylinder
pad.Size = Vector3.new(1, 14, 14)
pad.Orientation = Vector3.new(0, 0, 90)
pad.Position = Vector3.new(-28, 3.5, -20)
pad.Anchored = true
pad.Material = Enum.Material.Neon
pad.Color = Color3.fromRGB(255, 0, 200)

local bb = Instance.new("BillboardGui", pad)
bb.Size = UDim2.new(0, 150, 0, 40)
bb.StudsOffset = Vector3.new(0, 6, 0)
bb.AlwaysOnTop = true
local lbl = Instance.new("TextLabel", bb)
lbl.Size = UDim2.new(1, 0, 1, 0)
lbl.BackgroundTransparency = 1
lbl.Text = "FREE LUCKY SPIN"
lbl.TextColor3 = Color3.fromRGB(255, 225, 0)
lbl.TextStrokeTransparency = 0
lbl.Font = Enum.Font.GothamBlack
lbl.TextScaled = true

local touchCD = {}
pad.Touched:Connect(function(hit)
  local player = Players:GetPlayerFromCharacter(hit.Parent)
  if not player then return end
  local now = os.clock()
  if touchCD[player.UserId] and now - touchCD[player.UserId] < 120 then return end
  touchCD[player.UserId] = now
  local ls = player:FindFirstChild("leaderstats")
  if ls then
    local bonus = math.random(100, 750)
    ls.Coins.Value += bonus
    spinEvent:FireClient(player, "LUCKY PAD: +" .. bonus .. " Coins!")
  end
end)
