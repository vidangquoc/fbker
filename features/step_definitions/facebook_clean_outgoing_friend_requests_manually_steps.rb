Then(/^The program waits for order to clean facebook outgoing friend requests$/) do
  
  facebook_login
  
  facebook_clean_outgoing_friend_requests(true)
  
end
