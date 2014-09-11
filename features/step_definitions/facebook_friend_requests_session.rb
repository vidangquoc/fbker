When(/^Id of an account, facebook account of which has been registered, is passed to the program$/) do
  @account = Account.find(ENV['ACCOUNT_ID'])
end

Then(/^The program login with the account and invites friends/) do
  
  login_facebook(@account)
  
  begin
  
    handle_facebook_incoming_friend_requests_on_dropdown
    
  rescue Capybara::ElementNotFound => e
    SystemMessage.create(message_type: 'error', message: e.backtrace)
  end
  
  number_of_people_to_invite = @account.number_of_friend_requests_to_send_each_session
    
  if number_of_people_to_invite > 0
    
    invited_people = 0
   
    if facebook_welcome_page?
      
      invited_people = invite_people_on_facebook_welcome_page(number_of_people_to_invite)
      
    else
      
      from_facebook_home_to_friends_page
    
      invited_people = invite_people_on_facebook_friends_page(number_of_people_to_invite)
      
    end
    
    InvitationBatch.create(account_id: @account.id, invited_people: invited_people)
    
    @account.check_if_max_pending_fb_friend_requests_reached
      
  end
  
  logout_facebook
   
end


#def handle_received_facebook_friend_requests
#
#  open_facebook_friends_dropdown
#
#  requests = parse_facebook_received_friend_request_list(find('#fbRequestsFlyout .fbRequestList')['innerHTML'])
#  
#  requests.each do |request|
#    
#    #TODO: check vietnamease
#    within("div[id='#{request.facebook_account_id}_1_req_aux") do
#      page.all('div.actions button').first.click
#    end
#    
#    InvitedFacebookAccount.create(account_id: @account.id, facebook_account_id: request.facebook_account_id, status: 'confirmed')
#
#    sleep [0.5, 0.6, 0.7, 0.8, 0.9, 1].sample
#    
#  end
#  
#end
