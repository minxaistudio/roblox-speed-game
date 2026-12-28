_G.RollCritDamage = function(base)
  if math.random(1, 100) <= 25 then
    return base * 2, true
  end
  return base, false
end
