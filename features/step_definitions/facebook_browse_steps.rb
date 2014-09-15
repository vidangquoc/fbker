Then(/^The program logins with the account and browses facebook/) do
  
  login_facebook(@account)
  
  begin
  
    handle_facebook_incoming_friend_requests_on_dropdown
    
  rescue Capybara::ElementNotFound => e
    SystemMessage.create(message_type: 'error', message: e.backtrace)
  end
  
  number_of_people_to_invite = @account.number_of_friend_requests_to_send_each_session
    
  if number_of_people_to_invite > 0

    to_facebook_friend_requests_page
    
    invited_people = add_facebook_friends_on_friend_requests_page(number_of_people_to_invite)
      
    InvitationBatch.create(account_id: @account.id, invited_people: invited_people)
    
    @account.check_if_max_pending_fb_friend_requests_reached
      
  end
  
end
