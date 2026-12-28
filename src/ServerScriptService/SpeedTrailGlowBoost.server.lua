local Players = game:GetService("Players")
Players.PlayerAdded:Connect(function(p)
  local ls = p:WaitForChild("leaderstats", 10)
  local reb = ls and ls:WaitForChild("Rebirths", 10)
  if not reb then return end
  local function boost()
    local root = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
    local tr = root and root:FindFirstChildOfClass("Trail")
    if tr and reb.Value >= 2 then
      tr.LightEmission = 1
      tr.Lifetime = 0.85
    end
  end
  reb.Changed:Connect(boost)
  p.CharacterAdded:Connect(function()
    task.wait(1)
    boost()
  end)
end)
