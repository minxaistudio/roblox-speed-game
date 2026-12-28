local Workspace = game:GetService("Workspace")
task.spawn(function()
  while true do
    task.wait(180)
    for _, obj in ipairs(Workspace:GetChildren()) do
      if obj.Name == "BossLootOrb" or obj.Name == "LevelUpBurst" then
        obj:Destroy()
      end
    end
  end
end)
