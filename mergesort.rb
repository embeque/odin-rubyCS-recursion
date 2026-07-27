def mergesort(array)
  if array.empty?
    return []
  end
  if array.length == 1
    return array
  end

  half = (array.length/2).floor
  left = mergesort(array.slice!(0, half))
  right = mergesort(array)
  return merge(left, right)
end

def merge(left, right)
  result = []
  i = 0
  j = 0
  while i<left.length and j<right.length
    if left[i] < right[j]
      result << left[i]
      i += 1
    else
      result << right[j]
      j += 1
    end
  end
  while i<left.length
    result << left[i]
    i += 1
  end
  while j<right.length
    result << right[j]
    j += 1
  end
  return result
end

print mergesort([1,5,6,7,8,2,3,4,9])