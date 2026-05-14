def calculate_string(str)
  new_str = str #remove_spaces(str)
  has_first_tier_operators = new_str.include?("*") || new_str.include?("/")
  has_second_tier_operators = new_str.include?("+") || new_str.include?("-")
  must_operate = has_first_tier_operators || has_second_tier_operators

  while must_operate do
    puts "Check for #{new_str}"
    if has_first_tier_operators
      operation = new_str.match(/\d+[*,\/]\d+/).to_s
      new_str = new_str.sub(operation, operate(operation).to_s)

      has_first_tier_operators = new_str.match(/\d+[*,\/]\d+/)
    else
      operation = new_str.match(/\d+[+,\-]\d+/).to_s
      new_str = new_str.sub(operation, operate(operation).to_s)

      has_second_tier_operators = new_str.match(/\d+[+,\-]\d+/)
    end

    must_operate = has_first_tier_operators || has_second_tier_operators
    sleep 1
  end

  puts "Result #{new_str}"

  
  #resolve operations
    #get terms and operation
    # regex for a suitable operation \d+[+,\-,*,\/]\d+
    
    #check for * and /
    #check for + and -
end

def remove_spaces(str)
  return str.gsub(/\s+/, '')
end

def operate(operation)
  if operation.include?('+')
    terms = operation.split('+')
    return (terms[0].to_i) + (terms[1].to_i)
  elsif operation.include?('-')
    terms = operation.split('-')
    return (terms[0].to_i) - (terms[1].to_i)
  elsif operation.include?('*')
    terms = operation.split('*')
    return (terms[0].to_i) * (terms[1].to_i)
  else
    terms = operation.split('/')
    return (terms[0].to_i) / (terms[1].to_i)
  end
end
