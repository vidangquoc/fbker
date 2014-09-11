Then(/^The program logs in facebook and add friends on welcome page$/) do
  
  login_facebook(@account)
  
  if facebook_welcome_page?
    
    number_of_people_to_invite = @account.number_of_friend_requests_to_send_each_session
      
    if number_of_people_to_invite > 0
      
      invited_people = 0
     
      invited_people = invite_people_on_facebook_welcome_page(number_of_people_to_invite)
          
      InvitationBatch.create(account_id: @account.id, invited_people: invited_people)
      
      @account.check_if_max_pending_fb_friend_requests_reached
        
    end
    
  end
  
  logout_facebook
  
end

def invite_people_on_facebook_welcome_page(max_number_of_people_to_invite)
    
  invited_people = 0
  
  5.times do
    
    invited_people += invite_facebook_people(parse_facebook_people_list_on_facebook_welcome_page, max_number_of_people_to_invite - invited_people)
    
    break if invited_people >= max_number_of_people_to_invite
    
    scroll_page_down
    
  end
  
  invited_people
  
end

def parse_facebook_people_list_on_facebook_welcome_page
  
  people = []

  within '#welcome_dashboard' do
            
    people = parse_facebook_people_list(find('.friendBrowserCheckboxContentGrid')['innerHTML'], :welcome)  
    
  end
  
  people
  
end