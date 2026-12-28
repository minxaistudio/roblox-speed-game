local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local Debris = game:GetService("Debris")
local player = Players.LocalPlayer

local dashCD = false

local function doDash()
  if dashCD then return end
  local char = player.Character
  local root = char and char:FindFirstChild("HumanoidRootPart")
  if not root then return end

  dashCD = true
  local bv = Instance.new("BodyVelocity", root)
  bv.MaxForce = Vector3.new(1e5, 0, 1e5)
  bv.Velocity = root.CFrame.LookVector * 85
  Debris:AddItem(bv, 0.22)

  task.delay(2.5, function()
    dashCD = false
  end)
end

UserInputService.InputBegan:Connect(function(input, gp)
  if gp then return end
  if input.KeyCode == Enum.KeyCode.LeftShift or input.KeyCode == Enum.KeyCode.Q then
    doDash()
  end
end)
