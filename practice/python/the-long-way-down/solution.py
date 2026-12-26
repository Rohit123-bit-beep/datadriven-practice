import re 
def final_position(program):
  words=re.split(r'\n+\s*',program)
  result=[]
  for word in words:
    t=tuple(word.split())
    if len(t)==2:
      result.append(t)
  
  sum=0
  
  for word,val in result:
    if word=="UP":
      sum+=int(val)
    else:
      sum-=int(val)
  
  return sum
