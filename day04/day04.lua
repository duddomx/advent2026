-- part 1

function required_instructions(barcode)
  local n = #barcode
  for v = 1, n do
    local found = true
    for k = 0, v - 1 do
      local curr = {}

      for i = k + 1, n, v do
        if barcode:sub(i, i) ~= "?" then
          curr[barcode:sub(i, i)] = true
        end
      end
      local count = 0
      for _ in pairs(curr) do
        count = count + 1
      end
      if count > 1 then
        found = false
        break
      end
    end
    if found then
      return v
    end
  end
end

local filename = "dati.txt"
local f = io.open(filename, "r")

if not f then
  print("Missing file. Please, provide the data file")
  return
else
  local content = f:read("*a")
  f:close()

  local lines = {}
  for line in content:gmatch("[^\r\n]+") do
    table.insert(lines, line)
  end

  local sum = 0
  for _, line in ipairs(lines) do
     sum = sum + required_instructions(line)
  end

  print("Total number of required instructions: " .. sum)

  -- Part 2
  local barcode = table.concat(lines, "")
  local barcode_sum = required_instructions(barcode)
  print("Total number of required instructions for the giant barcode: " .. barcode_sum)
end
