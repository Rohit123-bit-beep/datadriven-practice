def is_rotation(pattern, other):
  if (other+other).find(pattern)!=-1 and len(pattern)==len(other):
    return True
  else:
    return False
  
