local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
gui.Name = "BossHPUI"
gui.ResetOnSpawn = false
local bar = Instance.new("TextLabel", gui)
bar.Size = UDim2.new(0.4, 0, 0.05, 0)
bar.Position = UDim2.new(0.3, 0, 0.14, 0)
bar.BackgroundColor3 = Color3.fromRGB(180, 30, 30)
bar.TextColor3 = Color3.new(1, 1, 1)
bar.Font = Enum.Font.GothamBold
bar.TextScaled = true
bar.Visible = false
Instance.new("UICorner", bar).CornerRadius = UDim.new(0, 8)
task.spawn(function()
  while true do
    local enemies = Workspace:FindFirstChild("Enemies")
    local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
    local found = nil
    if enemies and root then
      for _, npc in ipairs(enemies:GetChildren()) do
        local nr = npc:FindFirstChild("HumanoidRootPart")
        local nh = npc:FindFirstChild("Humanoid")
        if nr and nh and nh.Health > 0 and (nr.Position - root.Position).Magnitude <= 50 then
          found = npc.Name .. ": " .. math.floor(nh.Health) .. "/" .. math.floor(nh.MaxHealth) .. " HP"
          break
        end
      end
    end
    bar.Visible = (found ~= nil)
    if found then bar.Text = found end
    task.wait(0.4)
  end
end)
