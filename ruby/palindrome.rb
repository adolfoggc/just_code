#COMPLETE

def check_word(word)
  max_iteration = half_of_string_length(word)
  my_word = remove_spaces(word.downcase)
  if is_a_palindrome?(my_word, max_iteration)
    return "#{word} is a palindrome"
  else
    return "#{word} is not a palindrome"
  end
end

def half_of_string_length(str)
  return ((str.length)/2).to_i
end

def remove_spaces(str)
  new_str = str.gsub(/\s+|_+|^w+/, '')
  puts "Checking #{new_str}"
  return new_str
end

def is_a_palindrome?(str, max_iteration)
  
  position = 0
  oposite = -1
  max_iteration.times do
    return false if str[position] != str[oposite]

    position += 1
    oposite -= 1
  end

  return true
end
