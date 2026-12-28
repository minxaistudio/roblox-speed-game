local Workspace = game:GetService("Workspace")
local board = Instance.new("Part", Workspace)
board.Name = "UptimeBoard"
board.Size = Vector3.new(10, 4, 1)
board.Position = Vector3.new(18, 7, -22)
board.Anchored = true
board.Color = Color3.fromRGB(15, 20, 30)
local sg = Instance.new("SurfaceGui", board)
sg.Face = Enum.NormalId.Front
local lbl = Instance.new("TextLabel", sg)
lbl.Size = UDim2.new(1, 0, 1, 0)
lbl.BackgroundTransparency = 1
lbl.TextColor3 = Color3.fromRGB(0, 255, 180)
lbl.Font = Enum.Font.GothamBold
lbl.TextScaled = true
local start = os.time()
task.spawn(function()
  while true do
    local mins = math.floor((os.time() - start) / 60)
    lbl.Text = "SERVER UPTIME\n" .. mins .. " mins"
    task.wait(10)
  end
end)
