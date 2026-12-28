local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local weatherEvent = ReplicatedStorage:FindFirstChild("WeatherEvent") or Instance.new("RemoteEvent", ReplicatedStorage)
weatherEvent.Name = "WeatherEvent"

local isBoostActive = false

task.spawn(function()
  while true do
    task.wait(60)
    isBoostActive = true
    Lighting.FogEnd = 250
    Lighting.Ambient = Color3.fromRGB(60, 80, 120)
    weatherEvent:FireAllClients("STORM EVENT! 2x Coins for 30 seconds!")
    task.delay(30, function()
      isBoostActive = false
      Lighting.FogEnd = 10000
      Lighting.Ambient = Color3.fromRGB(110, 120, 140)
      weatherEvent:FireAllClients("Clear Sky.")
    end)
    task.wait(40)
  end
end)

_G.GetWeatherMultiplier = function()
  return isBoostActive and 2 or 1
end
