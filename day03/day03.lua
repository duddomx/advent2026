-- How many squares does the map contain?
--[[
  # . . . . # . . . . #
  . . . . . . . . . . .
  . . . . . . . . . . .
  . . . . . . . . . . .
  . . . . . . . . . . .   n = 3
  # . . . . # . . . . #
]]

function load_map(filename)
  -- carichiamo la mappa dal file e la inseriamo in una tabella,
  -- così abbiamo implicitamente la posizione delle righe e delle colonne
  local file = io.open(filename)
  local rows = {}
  if not file then
    print("Can't open the file")
    return rows
  end

  for line in file:lines() do
    if #line > 0 then
      local cols = {}
      for i = 1, #line do
        table.insert(cols, string.sub(line, i, i))
      end
      table.insert(rows, cols)
    end
  end
  file:close()
  return rows
end

local mappa = load_map("input.txt")

function check_square(x, y, dist)
  if not mappa[y+dist] or not mappa[y][x + dist] then
    return false
  end

  return mappa[y][x] == "#" and 
     mappa[y+dist][x] == "#" and
     mappa[y][x+dist] == "#" and
     mappa[y+dist][x+dist] == "#"
end

function check_rotated_square(x, y, dx, dy)
  local x2 = x + dx
  local y2 = y + dy
  local x3 = x + dx - dy
  local y3 = y + dy + dx
  local x4 = x - dy
  local y4 = y + dx
  
  local function isValid(px, py)
      return mappa[py] and mappa[py][px]
  end

  if isValid(x2, y2) and isValid(x3, y3) and isValid(x4, y4) then
    return mappa[y][x] == "#" and
           mappa[y2][x2] == "#" and
           mappa[y3][x3] == "#" and
           mappa[y4][x4] == "#"
  end
  return false

end

local count = 0
local num_rows = #mappa

for y=1, num_rows do
  local num_cols = #mappa[y]
  for x=1, num_cols do
    if mappa[y][x] == "#" then
      local max_dist = math.min(num_rows - y, num_cols - x)
      for dist = 1, max_dist do
        if check_square(x, y, dist) then
          count = count + 1
        end
      end
    end

  end
end

print(count)
