local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer
local cam = workspace.CurrentCamera
RunService.RenderStepped:Connect(function()
  local char = player.Character
  local hum = char and char:FindFirstChild("Humanoid")
  if hum and cam then
    local target = 70 + math.clamp((hum.WalkSpeed - 16) * 0.4, 0, 22)
    cam.FieldOfView = cam.FieldOfView + (target - cam.FieldOfView) * 0.1
  end
end)
