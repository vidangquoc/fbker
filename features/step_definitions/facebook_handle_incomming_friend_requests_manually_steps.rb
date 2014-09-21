Then(/^The program waits for order to handle facebook incoming friend requests$/) do
  
  facebook_login
  
  facebook_handle_incomming_friend_requests(true)
  
end
