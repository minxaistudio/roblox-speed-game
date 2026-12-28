local Players = game:GetService("Players")

Players.PlayerAdded:Connect(function(player)
  local ls = player:WaitForChild("leaderstats", 10)
  local reb = ls and ls:WaitForChild("Rebirths", 10)
  if not reb then return end

  local function updateTrail()
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local trail = root and root:FindFirstChildOfClass("Trail")
    if trail and reb.Value >= 1 then
      trail.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 215, 0)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 0, 200)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 255, 255)),
      })
      trail.Lifetime = 0.6
    end
  end

  reb.Changed:Connect(updateTrail)
  player.CharacterAdded:Connect(function()
    task.wait(1)
    updateTrail()
  end)
end)
