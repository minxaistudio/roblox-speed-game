local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local notifyEvent = ReplicatedStorage:FindFirstChild("QuestEvent") or Instance.new("RemoteEvent", ReplicatedStorage)
notifyEvent.Name = "QuestEvent"

local trackFolder = Workspace:FindFirstChild("RaceTrack") or Instance.new("Folder", Workspace)
trackFolder.Name = "RaceTrack"
trackFolder:ClearAllChildren()

local finishLine = Instance.new("Part", trackFolder)
finishLine.Name = "RaceFinish"
finishLine.Size = Vector3.new(20, 12, 2)
finishLine.Position = Vector3.new(0, 9, -155)
finishLine.Anchored = true
finishLine.CanCollide = false
finishLine.Material = Enum.Material.Neon
finishLine.Color = Color3.fromRGB(0, 255, 150)
finishLine.Transparency = 0.35

local bb = Instance.new("BillboardGui", finishLine)
bb.Size = UDim2.new(0, 180, 0, 40)
bb.StudsOffset = Vector3.new(0, 8, 0)
bb.AlwaysOnTop = true
local lbl = Instance.new("TextLabel", bb)
lbl.Size = UDim2.new(1, 0, 1, 0)
lbl.BackgroundTransparency = 1
lbl.Text = "RACE FINISH (+300)"
lbl.TextColor3 = Color3.fromRGB(100, 255, 180)
lbl.TextStrokeTransparency = 0
lbl.Font = Enum.Font.GothamBlack
lbl.TextScaled = true

local raceCD = {}
finishLine.Touched:Connect(function(hit)
  local player = Players:GetPlayerFromCharacter(hit.Parent)
  local ls = player and player:FindFirstChild("leaderstats")
  if not player or not ls then return end
  local now = os.clock()
  if raceCD[player.UserId] and now - raceCD[player.UserId] < 60 then return end
  raceCD[player.UserId] = now
  ls.Coins.Value += 300
  notifyEvent:FireClient(player, "RACE WON! +300 Bonus Coins!")
end)
