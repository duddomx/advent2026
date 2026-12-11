-- parte 2

function load_map(filename)
  local file = io.open(filename, "r")
  local rows = {}
  if not file then
    print("Can't open the file")
    return rows
  end

  for line in file:lines() do
    -- Usiamo una variabile locale pulita per evitare problemi di costanza
    local clean_line = line:gsub("[%s\r]", "")
    if #clean_line > 0 then
      local cols = {}
      for i = 1, #clean_line do
        table.insert(cols, string.sub(clean_line, i, i))
      end
      table.insert(rows, cols)
    end
  end
  file:close()
  return rows
end

local mappa = load_map("map.txt")

-- 1. Raccogliamo tutti i punti '#' in una lista di coordinate
local points = {}
for y = 1, #mappa do
  for x = 1, #mappa[y] do
    if mappa[y][x] == "#" then
      table.insert(points, {x = x, y = y})
    end
  end
end

-- Funzione di supporto per verificare se una coordinata contiene '#'
local function is_hash(x, y)
  return mappa[y] and mappa[y][x] == "#"
end

local count = 0
local n = #points

-- 2. Controlliamo ogni coppia di punti (A, B) come primo lato del quadrato
for i = 1, n do
  for j = 1, n do
    if i ~= j then
      local A = points[i]
      local B = points[j]
      
      -- Il vettore del primo lato (dx, dy)
      local dx = B.x - A.x
      local dy = B.y - A.y
      
      -- Troviamo gli altri due vertici C e D applicando la rotazione di 90 gradi (-dy, dx)
      local cx = B.x - dy
      local cy = B.y + dx
      local dx_pt = A.x - dy
      local dy_pt = A.y + dx
      
      -- Se C e D esistono e sono '#', abbiamo trovato un lato valido del quadrato
      if is_hash(cx, cy) and is_hash(dx_pt, dy_pt) then
        count = count + 1
      end
    end
  end
end

-- Ogni quadrato viene intercettato 4 volte (una per ciascuno dei suoi 4 lati)
local total_squares = count / 4
print("Totale quadrati (normali e ruotati): " .. total_squares)
