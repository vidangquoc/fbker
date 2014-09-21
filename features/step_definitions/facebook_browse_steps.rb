Then(/^The program logins with the account and browses facebook/) do
  
  facebook_login
  
  facebook_add_friends
  
  with_element_not_found_handler{ facebook_handle_incomming_friend_requests }
  
end
