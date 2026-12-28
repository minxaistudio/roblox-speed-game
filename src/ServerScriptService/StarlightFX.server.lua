local Workspace = game:GetService("Workspace")
local starPart = Instance.new("Part", Workspace)
starPart.Name = "SkyStarEmitter"
starPart.Size = Vector3.new(400, 2, 400)
starPart.Position = Vector3.new(0, 120, 0)
starPart.Anchored = true
starPart.CanCollide = false
starPart.Transparency = 1

local pe = Instance.new("ParticleEmitter", starPart)
pe.Color = ColorSequence.new(Color3.fromRGB(255, 255, 200), Color3.fromRGB(150, 220, 255))
pe.Rate = 25
pe.Lifetime = NumberRange.new(5, 8)
pe.Speed = NumberRange.new(1, 3)
pe.Size = NumberSequence.new(0.6, 0.2)
pe.EmissionDirection = Enum.NormalId.Bottom
