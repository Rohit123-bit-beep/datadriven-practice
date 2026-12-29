def highest_common_factor(first, second):
  while second!=0:
    first,second=second,first%second
  return abs(first)
