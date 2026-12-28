local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")

local GAMEPASS_2X_SPEED = 0 -- Studio mein apni Gamepass ID yahan daalen
local GAMEPASS_VIP = 0      -- Studio mein apni VIP Gamepass ID yahan daalen

local function applyPerks(player)
  local char = player.Character
  local hum = char and char:FindFirstChild("Humanoid")
  if not hum then return end
  if GAMEPASS_2X_SPEED > 0 then
    local ok, owns = pcall(function()
      return MarketplaceService:UserOwnsGamePassAsync(player.UserId, GAMEPASS_2X_SPEED)
    end)
    if ok and owns then
      hum.WalkSpeed = hum.WalkSpeed * 1.5
    end
  end
  if GAMEPASS_VIP > 0 then
    local ok, owns = pcall(function()
      return MarketplaceService:UserOwnsGamePassAsync(player.UserId, GAMEPASS_VIP)
    end)
    if ok and owns then
      hum.MaxHealth = 150
      hum.Health = 150
    end
  end
end

Players.PlayerAdded:Connect(function(player)
  player.CharacterAdded:Connect(function()
    task.wait(1)
    applyPerks(player)
  end)
end)
