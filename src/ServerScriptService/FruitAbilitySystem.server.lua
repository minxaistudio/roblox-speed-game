local ReplicatedStorage = game:GetService("ReplicatedStorage")
local abilityEvent = ReplicatedStorage:FindFirstChild("AbilityEvent") or Instance.new("RemoteEvent", ReplicatedStorage)
abilityEvent.Name = "AbilityEvent"

local cooldowns = {}

abilityEvent.OnServerEvent:Connect(function(player, abilityName)
  local now = os.clock()
  if cooldowns[player.UserId] and now - cooldowns[player.UserId] < 5 then
    return
  end
  cooldowns[player.UserId] = now

  local char = player.Character
  local hum = char and char:FindFirstChild("Humanoid")
  local root = char and char:FindFirstChild("HumanoidRootPart")
  if not char or not hum or not root then return end

  if abilityName == "GiantTransform" then
    for _, name in ipairs({"BodyDepthScale", "BodyHeightScale", "BodyWidthScale", "HeadScale"}) do
      local scale = hum:FindFirstChild(name)
      if scale then scale.Value = 2.2 end
    end
    hum.WalkSpeed = math.max(hum.WalkSpeed, 30)
    task.delay(10, function()
      if hum and hum.Parent then
        for _, name in ipairs({"BodyDepthScale", "BodyHeightScale", "BodyWidthScale", "HeadScale"}) do
          local scale = hum:FindFirstChild(name)
          if scale then scale.Value = 1 end
        end
      end
    end)
  elseif abilityName == "SpeedDash" then
    local bv = Instance.new("BodyVelocity")
    bv.MaxForce = Vector3.new(1e5, 0, 1e5)
    bv.Velocity = root.CFrame.LookVector * 90
    bv.Parent = root
    game:GetService("Debris"):AddItem(bv, 0.25)
  end
end)
