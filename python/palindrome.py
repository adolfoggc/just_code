def verify_palindrome(str):
  print(f"Is \"{str}\" a palindrome?")
  lower_str = str.lower().replace(" ", "")
  max_length = len(lower_str)/2
  iterator = 0
  is_a_palindrome = True
  while (iterator < max_length and is_a_palindrome):
    is_a_palindrome = lower_str[iterator] == lower_str[-1 - iterator]
    iterator += 1 
  if is_a_palindrome:
    print(f"\"{str}\" is a palindrome")
  else:
    print(f"\"{str}\" is not a palindrome")

verify_palindrome("ovo")
verify_palindrome("Ovo")
verify_palindrome("Socorram me subi no onibus em marrocos")
