local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer
local unboxEvent = ReplicatedStorage:WaitForChild("UnboxEvent")
local gui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
gui.Name = "UnboxUI"
local label = Instance.new("TextLabel", gui)
label.Size = UDim2.new(0.6, 0, 0.1, 0)
label.Position = UDim2.new(0.2, 0, 0.15, 0)
label.BackgroundTransparency = 1
label.TextScaled = true
label.Font = Enum.Font.GothamBold
label.TextTransparency = 1
label.Text = ""
unboxEvent.OnClientEvent:Connect(function(name, color, coins)
  label.Text = "UNBOXED: " .. name .. " (+" .. coins .. " Coins!)"
  label.TextColor3 = color
  label.TextTransparency = 0
  local cam = workspace.CurrentCamera
  if cam then
    local orig = cam.CFrame
    for i = 1, 6 do
      cam.CFrame = orig * CFrame.new(math.random(-10, 10) / 30, math.random(-10, 10) / 30, 0)
      task.wait(0.03)
    end
    cam.CFrame = orig
  end
  TweenService:Create(label, TweenInfo.new(1.5), { TextTransparency = 1 }):Play()
end)
