local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local notifyEvent = ReplicatedStorage:FindFirstChild("QuestEvent") or Instance.new("RemoteEvent", ReplicatedStorage)
notifyEvent.Name = "QuestEvent"

local egg = Instance.new("Part", Workspace)
egg.Name = "MysteryEgg"
egg.Shape = Enum.PartType.Ball
egg.Size = Vector3.new(5, 6.5, 5)
egg.Position = Vector3.new(-28, 6.5, 18)
egg.Anchored = true
egg.Material = Enum.Material.Neon
egg.Color = Color3.fromRGB(255, 215, 0)

local bb = Instance.new("BillboardGui", egg)
bb.Size = UDim2.new(0, 150, 0, 40)
bb.StudsOffset = Vector3.new(0, 6, 0)
bb.AlwaysOnTop = true
local lbl = Instance.new("TextLabel", bb)
lbl.Size = UDim2.new(1, 0, 1, 0)
lbl.BackgroundTransparency = 1
lbl.Text = "MYSTERY EGG\n(400 Coins)"
lbl.TextColor3 = Color3.fromRGB(255, 235, 80)
lbl.TextStrokeTransparency = 0
lbl.Font = Enum.Font.GothamBlack
lbl.TextScaled = true

local prompt = Instance.new("ProximityPrompt", egg)
prompt.ActionText = "Hatch Egg"
prompt.ObjectText = "400 Coins"
prompt.HoldDuration = 0.5

local PETS = {
  { Name = "Common Slime", Bonus = 200 },
  { Name = "Rare Fox", Bonus = 500 },
  { Name = "Epic Dragon", Bonus = 1200 },
  { Name = "Mythic Phoenix", Bonus = 2500 },
}

prompt.Triggered:Connect(function(player)
  local ls = player:FindFirstChild("leaderstats")
  if not ls or ls.Coins.Value < 400 then
    notifyEvent:FireClient(player, "Need 400 Coins to hatch Egg!")
    return
  end
  ls.Coins.Value -= 400
  local pet = PETS[math.random(1, #PETS)]
  ls.Coins.Value += pet.Bonus
  notifyEvent:FireClient(player, "HATCHED: " .. pet.Name .. " (+" .. pet.Bonus .. " Coins value!)")
end)
