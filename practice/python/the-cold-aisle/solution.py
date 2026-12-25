def nth_highest_level(readings, n):
  readings = list(set(readings))
  if n <= 0 or n > len(readings):
      return None 
  def quickselect(left , right):
      pivot=readings[right]
      p=left
      
      for i in range(left,right):
        if readings[i] > pivot:
          readings[i],readings[p]=readings[p],readings[i]
          p+=1
      readings[p],readings[right]=readings[right],readings[p]
      
      if p==n-1:
        return readings[p]
      if p>n-1:
        return quickselect(left,p-1)
      else:
        return quickselect(p+1,right)
      
  return quickselect(0,len(readings)-1)
  
  
