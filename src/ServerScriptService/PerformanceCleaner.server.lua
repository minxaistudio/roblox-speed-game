local Workspace = game:GetService("Workspace")

task.spawn(function()
  while true do
    task.wait(120)
    for _, obj in ipairs(Workspace:GetChildren()) do
      if obj.Name == "LevelUpBurst" then
        obj:Destroy()
      end
    end
  end
end)
