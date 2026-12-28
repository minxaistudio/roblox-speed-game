local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
gui.Name = "NotificationBanner"
gui.ResetOnSpawn = false

local banner = Instance.new("TextLabel", gui)
banner.Size = UDim2.new(0.6, 0, 0.08, 0)
banner.Position = UDim2.new(0.2, 0, 0.05, 0)
banner.BackgroundColor3 = Color3.fromRGB(15, 20, 30)
banner.BackgroundTransparency = 0.2
banner.TextColor3 = Color3.fromRGB(255, 225, 80)
banner.Font = Enum.Font.GothamBold
banner.TextScaled = true
banner.Visible = false
Instance.new("UICorner", banner).CornerRadius = UDim.new(0, 12)

local function showMsg(msg)
  banner.Text = tostring(msg)
  banner.Visible = true
  task.delay(3.5, function()
    if banner.Text == tostring(msg) then
      banner.Visible = false
    end
  end)
end

for _, evName in ipairs({"QuestEvent", "WeatherEvent", "CodeEvent", "ShopEvent", "TradeEvent"}) do
  local ev = ReplicatedStorage:FindFirstChild(evName)
  if ev and ev:IsA("RemoteEvent") then
    ev.OnClientEvent:Connect(function(a, b)
      showMsg(b or a)
    end)
  end
end
