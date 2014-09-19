Then(/^The program visits facebook friend requests page and add friends$/) do
  
  facebook_login(@account)
    
  number_of_people_to_invite = @account.number_of_friend_requests_to_send_each_session
    
  if number_of_people_to_invite > 0
    
    to_facebook_friend_requests_page
    
    invited_people = 0
   
    invited_people = add_facebook_friends_on_friend_requests_page(number_of_people_to_invite)
        
    InvitationBatch.create(account_id: @account.id, invited_people: invited_people)
    
    @account.check_if_max_pending_fb_friend_requests_reached
      
  end
  
end

def add_facebook_friends_on_friend_requests_page(max_number_of_people_to_invite)
  
  invited_people = 0
  
  sleep(5)
  
  3.times do |i|
    
    5.times{ scroll_page_down(2) }

    invited_people += invite_facebook_people(parse_facebook_people_list_on_facebook_friends_page, max_number_of_people_to_invite - invited_people)
    
    break if invited_people >= max_number_of_people_to_invite
    
  end
  
  invited_people

end

def invite_facebook_people(requests, max_number_of_people_to_invite)

  invited_people = 0

  requests.each do |request|

    if request.is_invitable? && @account.is_facebook_account_invitable?(request.facebook_account_id)

      scroll_to_and_click( find("#friendBrowserActionId_#{request.facebook_account_id} .FriendRequestAdd") )
      request.attributes = {account_id: @account.id, request_type: 'outgoing'}
      request.save

      invited_people += 1

      sleep rand(20..30)/10.0

      confirm_facebook_friend_inviting_warning_if_shown

    end

    break if invited_people >= max_number_of_people_to_invite

  end

  invited_people

end


def parse_facebook_people_list_on_facebook_friends_page()
    
  doc = Nokogiri::HTML.parse( find('#fbSearchResultsBox .friendBrowserCheckboxContentGrid')['innerHTML'] )
  
  requests = []
  
  doc.css('ul li').each do |li|
    
    request = FacebookFriendRequest.new
    
    request.name                       = ( li.css('.friendBrowserNameTitle a').first.content rescue '' ).gsub(/(\s)+/,' ').strip
    request.facebook_account_id        = ( li.css('.friendBrowserAddAsFriend').first['id'] rescue '' ).strip.scan(/\d+$/)[0] || ''
    request.works_at                   = (li.css('.friendBrowserMarginTopMini table tbody tr td:last-child').first.content rescue '' ).strip.sub(/^(.*tại)|(.*at)/,'').strip
    request.number_of_mutual_friends    = extract_number_of_mutual_friends( ( li.css('.friendBrowserMarginTopTiny').first.content.strip rescue '' ) )

    requests << request if request.name != '' and request.facebook_account_id != ''
    
  end

  requests.sort.reverse

end

def extract_number_of_mutual_friends(friends_string)

  if friends_string =~ /\d+/
    friends_string.scan(/\d+/)[0].to_i + 1
  elsif friends_string =~ /(and)|(và)/
    2
  else
    0
  end

end

def confirm_facebook_friend_inviting_warning_if_shown
  
  warning_css = '.confirm_dialog .dialog_buttons .uiButtonConfirm input[name=confirm]'
  
  buttons = page.all(warning_css)
  
  if buttons.length > 0
    
    SystemMessage.save_message('good', 'I saw friend inviting warning', @account.id)
    
    buttons.first.click
    
    SystemMessage.save_message('good', 'I clicked friend inviting warning', @account.id)
    
    @account.update_attribute :friend_invitation_warnings, @account.friend_invitation_warnings + 1
    
    sleep 3
    
  end
  
  suggestion_css = '.uiOverlayFooter a.layerCancel'
  
  buttons = page.all(suggestion_css)
   
  if buttons.length > 0
    
    SystemMessage.save_message('good', 'I saw friend suggestion dialog', @account.id)
    
    buttons.first.click
    
    SystemMessage.save_message('good', 'I saw friend suggestion dialog', @account.id)
    
    @account.update_attribute :friend_suggestion_dialogs, @account.friend_suggestion_dialogs + 1
    
    sleep 3
    
  end
  
end
