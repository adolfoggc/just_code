def verify_palindrome(str):
  print(f"Is {str} a palindrome?")
  max_length = len(str)/2
  iterator = 0
  is_a_palindrome = True
  while (iterator < max_length and is_a_palindrome):
    is_a_palindrome = str[iterator] == str[-1 - iterator]
    iterator += 1 
  if is_a_palindrome:
    print(f"{str} is a palindrome")
  else:
    print(f"{str} is not a palindrome")

