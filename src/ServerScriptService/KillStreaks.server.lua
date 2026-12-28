local Players = game:GetService("Players")
Players.PlayerAdded:Connect(function(p)
  local ls = p:WaitForChild("leaderstats", 10)
  if ls and not ls:FindFirstChild("Streak") then
    local st = Instance.new("IntValue", ls)
    st.Name = "Streak"
    st.Value = 0
  end
  p.CharacterAdded:Connect(function(char)
    local hum = char:WaitForChild("Humanoid", 5)
    if hum then
      hum.Died:Connect(function()
        local s = ls and ls:FindFirstChild("Streak")
        if s then s.Value = 0 end
      end)
    end
  end)
end)
