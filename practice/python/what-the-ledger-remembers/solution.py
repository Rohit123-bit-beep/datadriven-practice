def longest_span(adjustments, target):
  
  prev_map={0:-1}
  max_len=0
  sum1=0
  
  for i in range(len(adjustments)):
    sum1+=adjustments[i]
    prev_prefix_sum=sum1-target
    
    if prev_prefix_sum in prev_map:
        max_len=max(max_len,(i-prev_map[prev_prefix_sum]))
    else:
      if sum1 not in prev_map:
        prev_map[sum1]=i
    
  if max_len==0 and len(adjustments)>0 and adjustments[-1]==target:
    return 1
          
  
  
  return max_len
