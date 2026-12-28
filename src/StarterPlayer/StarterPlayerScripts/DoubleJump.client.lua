local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local player = Players.LocalPlayer

local canDoubleJump = false
local hasDoubleJumped = false

local function setup(char)
  local hum = char:WaitForChild("Humanoid", 5)
  if not hum then return end
  hum.StateChanged:Connect(function(_, newState)
    if newState == Enum.HumanoidStateType.Landed then
      canDoubleJump = false
      hasDoubleJumped = false
    elseif newState == Enum.HumanoidStateType.Freefall then
      if not hasDoubleJumped then
        canDoubleJump = true
      end
    end
  end)
end

if player.Character then setup(player.Character) end
player.CharacterAdded:Connect(setup)

UserInputService.JumpRequest:Connect(function()
  local char = player.Character
  local hum = char and char:FindFirstChild("Humanoid")
  if hum and canDoubleJump and not hasDoubleJumped then
    hasDoubleJumped = true
    canDoubleJump = false
    hum:ChangeState(Enum.HumanoidStateType.Jumping)
  end
end)
