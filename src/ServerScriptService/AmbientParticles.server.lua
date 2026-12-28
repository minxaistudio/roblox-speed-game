local Workspace = game:GetService("Workspace")
local fxFolder = Workspace:FindFirstChild("AmbientFX") or Instance.new("Folder", Workspace)
fxFolder.Name = "AmbientFX"
fxFolder:ClearAllChildren()

local function makeZone(name, pos, size, color, rate, speed, dir)
  local part = Instance.new("Part", fxFolder)
  part.Name = name
  part.Size = size
  part.Position = pos
  part.Anchored = true
  part.CanCollide = false
  part.Transparency = 1

  local pe = Instance.new("ParticleEmitter", part)
  pe.Color = ColorSequence.new(color)
  pe.Rate = rate
  pe.Lifetime = NumberRange.new(3, 5)
  pe.Speed = NumberRange.new(speed, speed + 2)
  pe.Size = NumberSequence.new(0.4, 0.1)
  pe.EmissionDirection = dir
end

makeZone("IceSnow", Vector3.new(220, 45, 0), Vector3.new(120, 2, 120), Color3.fromRGB(220, 245, 255), 35, 6, Enum.NormalId.Bottom)
makeZone("VolcanoEmbers", Vector3.new(-220, 8, 0), Vector3.new(120, 2, 120), Color3.fromRGB(255, 110, 0), 30, 5, Enum.NormalId.Top)
