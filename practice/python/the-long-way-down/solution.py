import re 
def final_position(program):
  words=re.split(r'\n+\s*',program)
  sum=0
  for word in words:
    parts=word.split()
    if len(parts)==2:
      direction,steps=parts[0],parts[1]
      if direction=="UP":
        sum+=int(steps)
      else:
        sum-=int(steps)
  return sum
  
  
