local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local seat = Instance.new("Seat", Workspace)
seat.Name = "VIPThrone"
seat.Size = Vector3.new(4, 2, 4)
seat.Position = Vector3.new(0, 40, -10)
seat.Anchored = true
seat.Material = Enum.Material.Neon
seat.Color = Color3.fromRGB(255, 200, 0)
task.spawn(function()
  while true do
    task.wait(5)
    local occ = seat.Occupant
    if occ then
      local p = Players:GetPlayerFromCharacter(occ.Parent)
      local ls = p and p:FindFirstChild("leaderstats")
      if ls and ls:FindFirstChild("Coins") then
        ls.Coins.Value += 50
      end
    end
  end
end)
