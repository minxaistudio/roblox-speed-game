local Players = game:GetService("Players")

local BASE_SPEED = 16
local SPEED_PER_LEVEL = 4
local MAX_SPEED_LEVEL = 25

Players.PlayerAdded:Connect(function(player)
local leaderstats = player:FindFirstChild("leaderstats") or Instance.new("Folder", player)
leaderstats.Name = "leaderstats"

local coins = Instance.new("IntValue", leaderstats)
coins.Name = "Coins"
coins.Value = 0

local speedLevel = Instance.new("IntValue", leaderstats)
speedLevel.Name = "SpeedLevel"
speedLevel.Value = 1

player.CharacterAdded:Connect(function(char)
local hum = char:WaitForChild("Humanoid")
hum.WalkSpeed = BASE_SPEED + ((speedLevel.Value - 1) * SPEED_PER_LEVEL)
end)

speedLevel.Changed:Connect(function(newVal)
local char = player.Character
local hum = char and char:FindFirstChild("Humanoid")
if hum then
local clamped = math.min(newVal, MAX_SPEED_LEVEL)
hum.WalkSpeed = BASE_SPEED + ((clamped - 1) * SPEED_PER_LEVEL)
end
end)
end)
