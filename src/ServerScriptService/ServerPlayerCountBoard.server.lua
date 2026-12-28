local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local board = Instance.new("Part", Workspace)
board.Name = "PlayerCountBoard"
board.Size = Vector3.new(10, 4, 1)
board.Position = Vector3.new(32, 7, -22)
board.Anchored = true
board.Color = Color3.fromRGB(15, 20, 30)
local sg = Instance.new("SurfaceGui", board)
sg.Face = Enum.NormalId.Front
local lbl = Instance.new("TextLabel", sg)
lbl.Size = UDim2.new(1, 0, 1, 0)
lbl.BackgroundTransparency = 1
lbl.TextColor3 = Color3.fromRGB(120, 255, 160)
lbl.Font = Enum.Font.GothamBold
lbl.TextScaled = true
task.spawn(function()
  while true do
    lbl.Text = "PLAYERS ONLINE\n" .. #Players:GetPlayers() .. " / " .. Players.MaxPlayers
    task.wait(5)
  end
end)
