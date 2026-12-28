local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer
local abilityEvent = ReplicatedStorage:WaitForChild("AbilityEvent")
local shopEvent = ReplicatedStorage:WaitForChild("ShopEvent")

local gui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
gui.Name = "GameHUD"
gui.ResetOnSpawn = false

local function makeBtn(text, pos, color, callback)
  local btn = Instance.new("TextButton", gui)
  btn.Size = UDim2.new(0.22, 0, 0.08, 0)
  btn.Position = pos
  btn.BackgroundColor3 = color
  btn.TextColor3 = Color3.new(1, 1, 1)
  btn.Font = Enum.Font.GothamBold
  btn.TextScaled = true
  btn.Text = text
  Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 10)
  btn.MouseButton1Click:Connect(callback)
  return btn
end

makeBtn("SPEED +1", UDim2.new(0.03, 0, 0.72, 0), Color3.fromRGB(0, 170, 255), function()
  shopEvent:FireServer("SpeedUpgrade")
end)

makeBtn("DASH", UDim2.new(0.75, 0, 0.62, 0), Color3.fromRGB(255, 140, 0), function()
  abilityEvent:FireServer("SpeedDash")
end)

makeBtn("GIANT", UDim2.new(0.75, 0, 0.72, 0), Color3.fromRGB(200, 40, 40), function()
  abilityEvent:FireServer("GiantTransform")
end)
