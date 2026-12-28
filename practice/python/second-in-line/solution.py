def odd_positions(items):
  result=[]
  for idx,val in enumerate(items):
    if idx%2 != 0:
      result.append(val) 
  return result
