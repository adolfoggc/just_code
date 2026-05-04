//COMPLETE

function get_length_and_half_length(str){
  const full_length = str.length;
  const half_length = parseInt((str)/2);
  return { half_length: half_length, full_length: full_length }
}

function check_string(str){
  const no_space_string = str.replace(/\s+/g,'');
  const lowcase_str = no_space_string.toLowerCase();
  const lowcase_length, half_length = get_length_and_half_length(lowcase_str);
  
  let i = 0, test_status = true;
  for(; i < half_length; i++){
    if(low_case_str[i] != low_case_str[lowcase_length - 1 - i]){
      return false;
    }
  }
  console.log(`${str} is a palindrome`);
  return true;
}
