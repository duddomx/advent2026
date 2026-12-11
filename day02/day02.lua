local program = "goovrrvvrorvyvyovoooyovgoyyovgrvgrgyorggogyyvyvroggrgygogrroyogoyvoyryrorgvogogvvoorgrogrrrggyvgrgovoovroygyrggrvrrrggyvvgyoyyvrrvryovyvrryrryoogrogovrrorrryyorroroovgorgvvgvrrrovgooryoyovgorvvogrvryyrrvgvgrrrygoyrryrrrvgvrvyyovrgvrorygrorgrrygrgoyoryyogrvvgrrygvoovvvyrrrgrrrvororrrorygrvvorrggrygyorovvrrrorvggrrgovgrorovogggooygrrgvvogvorgygorgrvogryrrrrrvvvyvvrgrgrorvoyogogooogrrgvvvvoyroorvvryggvorrryrorygvrryyvorgyorggovrrgororrvgvgoovooyvvvvyoyovogorrrrryovyrroggooorgvgroryrogggryygvygrrvygroyvrgogrvvogrvrgggggrgroogoryvgrvoororgogggvoyvoooyrvgyvgygovgvrygrvrvyryoyrygvgrvvvryvrggrvorvgyyryrroogovrvooryggvooyvrvrorvvgggyvogorgrrrroyovrrgrrooovovvrogrooyrgoovgvrrgorovgogvoggrorrorrovyggyorrrorrvrryrgorrroyorgrvryogovgvroovvrygvyvrrgrorroggvovooorrgyvgogyrooovyroyrrooyrgvgvoorogrvyvoyygorrrvorroroggrrovvrvrvrrgrorrrgyrygogvyrvrorovyvyrryrvryvrrrgggygrovvrroyvvyyoorvvvvogoyogvoogrrvggyrvgyrooorrrgovvgvyygorgrrvgrrryvrvroororyrorvyrvyvroorvgroor"

local sequence = {"r", "o", "y", "g", "b", "v"}
local current = "r"
local moves = 0

function tabelize(stringa)
  local source = {}
  for i=1, #stringa do
    table.insert(source, stringa:sub(i, i))
  end
  return source
end

function get_pos(ch, sequence)
  for i=1, #sequence do
    if ch == sequence[i] then
      return i
    end
  end
  return nil
end

function get_next(current, next, sequence)
  curr = get_pos(current, sequence)
  nxt = get_pos(next, sequence)
  local distance = (nxt - curr) % #sequence
  if distance == 0 then
    return #sequence
  else
    return distance
  end
end

function rearrange(prog, seq)
  local source = tabelize(prog)
  print(#source)
  local current = "r"
  local new = {}
  local movs = 0

  while #source > 0 do
    local max_dist = -1
    local best_idx = 1

    for i=1, #source do
      local candidate = source[i]
      local dist = get_next(current, candidate, seq)
      if dist > max_dist then
        max_dist = dist
        best_idx = i
      end
    end

    local scelta = table.remove(source, best_idx)
      table.insert(new, scelta)
      movs = movs + max_dist
      current = scelta
  end
  return new
end


local optimized = rearrange(program, sequence)

for i=1, #optimized do
  local next_step = optimized[i]
  moves = moves + get_next(current, next_step, sequence)
  current = next_step
end

print("Il robot ha compiuto " .. moves .. " movimenti.")

