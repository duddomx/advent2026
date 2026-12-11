#!/usr/bin/env python3

"""
rgbrgbrgbr -> 3
?rv        -> 2
o??v???y   -> 5
??bg?v??   -> 4
??b?????   -> 1
???        -> 1
TOTALE: 16 istruzioni
"""

def required_instructions(code):
  colors = ["r", "o", "y", "g", "b", "v"]

  n = len(code)
  for v in range(1, n+1):
    found = True
    for k in range(v):
      curr = set()
      for i in range(k, n, v):
          if code[i] != "?":
            curr.add(code[i])
      if len(curr) > 1:
          found = False
          break
    if found:
      return v


  print(curr)

filename = "dati.txt"
with open(filename, "r") as f:
  lines = f.read().splitlines()

sum = 0
for line in lines:
  sum += required_instructions(line)

print(sum)

filename = "dati.txt"
with open(filename, "r") as f:
  lines = f.read().splitlines()

sum = 0
line = "".join(lines)
sum += required_instructions(line)

print(sum)
