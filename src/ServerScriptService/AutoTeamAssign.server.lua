local Teams = game:GetService("Teams")
local Players = game:GetService("Players")
local function makeTeam(name, color)
  local t = Teams:FindFirstChild(name) or Instance.new("Team", Teams)
  t.Name = name
  t.TeamColor = BrickColor.new(color)
  t.AutoAssignable = (name == "Runners")
  return t
end
local runners = makeTeam("Runners", "Bright blue")
local legends = makeTeam("Legends", "Bright yellow")
Players.PlayerAdded:Connect(function(p)
  p.Team = runners
  local ls = p:WaitForChild("leaderstats", 10)
  local reb = ls and ls:WaitForChild("Rebirths", 10)
  if reb then
    reb.Changed:Connect(function(v)
      if v >= 1 then p.Team = legends end
    end)
  end
end)
