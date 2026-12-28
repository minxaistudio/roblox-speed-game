local Workspace = game:GetService("Workspace")

local fountain = Instance.new("Part", Workspace)
fountain.Name = "CoinFountain"
fountain.Shape = Enum.PartType.Cylinder
fountain.Size = Vector3.new(2, 10, 10)
fountain.Orientation = Vector3.new(0, 0, 90)
fountain.Position = Vector3.new(18, 4, -18)
fountain.Anchored = true
fountain.Material = Enum.Material.Marble
fountain.Color = Color3.fromRGB(240, 240, 245)

local emitterPart = Instance.new("Part", Workspace)
emitterPart.Name = "CoinSpray"
emitterPart.Size = Vector3.new(2, 1, 2)
emitterPart.Position = Vector3.new(18, 5.5, -18)
emitterPart.Anchored = true
emitterPart.CanCollide = false
emitterPart.Transparency = 1

local pe = Instance.new("ParticleEmitter", emitterPart)
pe.Color = ColorSequence.new(Color3.fromRGB(255, 215, 0), Color3.fromRGB(255, 160, 0))
pe.Rate = 16
pe.Lifetime = NumberRange.new(1.5, 2.5)
pe.Speed = NumberRange.new(14, 20)
pe.SpreadAngle = Vector2.new(35, 35)
pe.Size = NumberSequence.new(0.7, 0.3)
pe.EmissionDirection = Enum.NormalId.Top
pe.Acceleration = Vector3.new(0, -25, 0)
