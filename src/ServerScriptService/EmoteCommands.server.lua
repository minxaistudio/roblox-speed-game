local Players = game:GetService("Players")
Players.PlayerAdded:Connect(function(p)
  p.Chatted:Connect(function(msg)
    local cmd = string.lower(msg)
    local hum = p.Character and p.Character:FindFirstChild("Humanoid")
    if not hum then return end
    if cmd == ":sit" then
      hum.Sit = true
    elseif cmd == ":jump" then
      hum.Jump = true
    end
  end)
end)
