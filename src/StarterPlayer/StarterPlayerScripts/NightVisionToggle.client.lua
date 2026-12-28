local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local nv = false
UserInputService.InputBegan:Connect(function(input, gp)
  if gp then return end
  if input.KeyCode == Enum.KeyCode.N then
    nv = not nv
    Lighting.Brightness = nv and 4 or 2.5
    Lighting.OutdoorAmbient = nv and Color3.fromRGB(200, 255, 200) or Color3.fromRGB(120, 130, 150)
  end
end)
