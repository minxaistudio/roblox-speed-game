local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

local board = Instance.new("Part", Workspace)
board.Name = "TopLeaderboard"
board.Size = Vector3.new(16, 10, 1)
board.Position = Vector3.new(0, 9, -22)
board.Anchored = true
board.Color = Color3.fromRGB(20, 22, 30)
board.Material = Enum.Material.SmoothPlastic

local gui = Instance.new("SurfaceGui", board)
gui.Face = Enum.NormalId.Front
local text = Instance.new("TextLabel", gui)
text.Size = UDim2.new(1, 0, 1, 0)
text.BackgroundTransparency = 1
text.TextColor3 = Color3.fromRGB(255, 220, 0)
text.Font = Enum.Font.GothamBold
text.TextScaled = true
text.Text = "SPEED LOOT & OPEN\nTop Players"

local function updateBoard()
  local list = {}
  for _, p in ipairs(Players:GetPlayers()) do
    local ls = p:FindFirstChild("leaderstats")
    if ls then
      table.insert(list, { Name = p.Name, Coins = ls.Coins.Value, Lvl = ls.SpeedLevel.Value })
    end
  end
  table.sort(list, function(a, b) return a.Coins > b.Coins end)
  local str = "TOP PLAYERS\n"
  for i = 1, math.min(5, #list) do
    str ..= i .. ". " .. list[i].Name .. " | " .. list[i].Coins .. " Coins (Spd " .. list[i].Lvl .. ")\n"
  end
  text.Text = str
end

task.spawn(function()
  while true do
    updateBoard()
    task.wait(3)
  end
end)

Players.PlayerAdded:Connect(function(player)
  player.CharacterAdded:Connect(function(char)
    local head = char:WaitForChild("Head", 5)
    if not head then return end
    local bb = Instance.new("BillboardGui", head)
    bb.Size = UDim2.new(0, 160, 0, 45)
    bb.StudsOffset = Vector3.new(0, 3, 0)
    bb.AlwaysOnTop = true
    local lbl = Instance.new("TextLabel", bb)
    lbl.Size = UDim2.new(1, 0, 1, 0)
    lbl.BackgroundTransparency = 1
    lbl.TextColor3 = Color3.fromRGB(0, 255, 180)
    lbl.TextStrokeTransparency = 0
    lbl.Font = Enum.Font.GothamBold
    lbl.TextScaled = true
    lbl.Text = player.Name .. "\n[Speed Lv.1]"
    task.spawn(function()
      local ls = player:WaitForChild("leaderstats", 10)
      local spd = ls and ls:FindFirstChild("SpeedLevel")
      if spd then
        lbl.Text = player.Name .. "\n[Speed Lv." .. spd.Value .. "]"
        spd.Changed:Connect(function(v)
          lbl.Text = player.Name .. "\n[Speed Lv." .. v .. "]"
        end)
      end
    end)
  end)
end)
