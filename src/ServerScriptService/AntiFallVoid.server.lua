local Players = game:GetService("Players")

task.spawn(function()
  while true do
    for _, p in ipairs(Players:GetPlayers()) do
      local root = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
      if root and root.Position.Y < -25 then
        root.CFrame = CFrame.new(0, 8, 0)
      end
    end
    task.wait(0.8)
  end
end)
