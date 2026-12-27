def sort_ascending(nums):
  if len(nums)<1:
    return nums
  
  pivot=nums[len(nums)//2]
  left =[]
  middle=[]
  right=[]
  
  for num in nums:
    if num > pivot:
      right.append(num)
    elif num < pivot:
      left.append(num)
    else:
      middle.append(num)
  
  
  return sort_ascending(left) + middle + sort_ascending(right)
  
