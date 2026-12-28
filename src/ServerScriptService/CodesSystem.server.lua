local ReplicatedStorage = game:GetService("ReplicatedStorage")
local codeEvent = ReplicatedStorage:FindFirstChild("CodeEvent") or Instance.new("RemoteEvent", ReplicatedStorage)
codeEvent.Name = "CodeEvent"

local CODES = {
  RELEASE = 500,
  SPEED2026 = 1000,
  MINX = 750,
}

local usedCodes = {}

codeEvent.OnServerEvent:Connect(function(player, inputCode)
  local code = string.upper(tostring(inputCode or ""))
  local ls = player:FindFirstChild("leaderstats")
  if not ls or not CODES[code] then
    codeEvent:FireClient(player, "Invalid Code!")
    return
  end
  usedCodes[player.UserId] = usedCodes[player.UserId] or {}
  if usedCodes[player.UserId][code] then
    codeEvent:FireClient(player, "Already Used!")
    return
  end
  usedCodes[player.UserId][code] = true
  ls.Coins.Value += CODES[code]
  codeEvent:FireClient(player, "Success! +" .. CODES[code] .. " Coins")
end)
