local Lighting = game:GetService("Lighting")
task.spawn(function()
  while true do
    Lighting.ClockTime = (Lighting.ClockTime + 0.05) % 24
    task.wait(0.2)
  end
end)
