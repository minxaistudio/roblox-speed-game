local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

task.spawn(function()
  while true do
    for _, player in ipairs(Players:GetPlayers()) do
      local char = player.Character
      local root = char and char:FindFirstChild("HumanoidRootPart")
      if root then
        local fruits = Workspace:FindFirstChild("DevilFruits")
        if fruits then
          for _, item in ipairs(fruits:GetChildren()) do
            if item:IsA("BasePart") then
              local dist = (item.Position - root.Position).Magnitude
              if dist > 2 and dist <= 22 then
                item.Position = item.Position:Lerp(root.Position, 0.2)
              end
            end
          end
        end
      end
    end
    task.wait(0.1)
  end
end)
