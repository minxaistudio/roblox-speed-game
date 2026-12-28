local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lighting = game:GetService("Lighting")
local ev = ReplicatedStorage:FindFirstChild("QuestEvent") or Instance.new("RemoteEvent", ReplicatedStorage)
ev.Name = "QuestEvent"
_G.GoldenHour = false
task.spawn(function()
  while true do
    task.wait(300)
    _G.GoldenHour = true
    Lighting.OutdoorAmbient = Color3.fromRGB(255, 200, 90)
    ev:FireAllClients("GOLDEN HOUR! 3x Bonus Coins for 45 seconds!")
    task.wait(45)
    _G.GoldenHour = false
    Lighting.OutdoorAmbient = Color3.fromRGB(120, 130, 150)
  end
end)
