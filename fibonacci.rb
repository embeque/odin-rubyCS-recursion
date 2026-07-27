def fibi(num)
  if num == 0 or num == 1
    return num
  end
  result = [0, 1]
  first = 0
  second = 1
  (num-1).times do  
    sum = first + second
    result << sum
    first = second
    second = sum
  end
  return result
end
def fibs(num)
  return [] if num == 0
  return [0] if num == 1
  return [0,1] if num == 2

  answer = fibs(num-1)
  answer << answer[-1] + answer[-2]
end

print fibs(8)
puts
print fibi(8)