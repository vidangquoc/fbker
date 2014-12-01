Then(/^The program visits facebook friend requests page and add friends$/) do
  
  facebook_login
    
  facebook_add_friends
  
end

def facebook_add_friends
  
  return if ! @account.ready_for_friend_request?
  
  number_of_people_to_invite = @account.number_of_friend_requests_to_send_each_session
  
  requests_cleaned = false
    
  if number_of_people_to_invite > 0
    
    if ! SystemConfiguration.friend_requests_disabled
   
      facebook_to_page(:incoming_friend_requests)
      
      wait dev: 3, pro: 4
      
      invited_people = 0
      
      5.times do |i|
        
        with_internet_access_lock do
        
          3.times{ scroll_page_down(2) }
          
        end
    
        invited_people += invite_facebook_people(parse_facebook_people_list_on_facebook_friends_page, number_of_people_to_invite - invited_people)
        
        break if invited_people >= number_of_people_to_invite
        
      end
      
      InvitationBatch.create(account_id: @account.id, invited_people: invited_people, created_date: Date.today)
        
      @account.update_fb_friend_requests_statistics
    
    else
      
      SystemMessage.save_message('notice', "Try to add friends while adding friends is disabled, session: #{@session.id}", @account.id)
      
    end
    
  else
    
    if(!requests_cleaned &&
       @account.is_facebook_friend_requests_auto_cleanable #&&
       #@account.facebook_account_ids_of_old_requests_for_cleaning(SystemConfiguration.friend_requests_max_hours).count > 5
      )
      facebook_clean_outgoing_friend_requests_automatically
      requests_cleaned = true
      facebook_add_friends
    end
    
  end
  
rescue NoPeopleListOnFriendSuggestionPage
  
  SystemMessage.save_message('error', "No people list found on friend suggesstion page, session: #{@session.id}", @account.id)
  @account.update_attribute :ready_for_friend_request, false
  
end

def invite_facebook_people(requests, max_number_of_people_to_invite)

  invited_people = 0
  
  with_adding_friend_requests_lock do
  
    requests.each do |request|
  
      if request.is_invitable? && @account.is_facebook_account_invitable?(request.facebook_account_id)
  
        click_add_friend(request.facebook_account_id)
        
        request.attributes = {account_id: @account.id, request_type: FacebookFriendRequest::TYPES[:outgoing]}
        
        request.save
  
        invited_people += 1
  
        confirm_facebook_friend_inviting_warning_if_shown(dev: (3..5), pro: SystemConfiguration.friend_requests_wait_time)
  
      end
  
      break if invited_people >= max_number_of_people_to_invite
  
    end
    
  end
  
  invited_people

rescue Exception => e
  
  SystemConfiguration.friend_requests_disabled = true
    
  log_adding_friend_error
    
  #TODO send email
    
  raise e
    
end

def click_add_friend(facebook_account_id)
  
  already_retried = false
  
  begin
    
    scroll_to_and_click( find("#friendBrowserActionId_#{facebook_account_id} .FriendRequestAdd") )
  
  rescue Selenium::WebDriver::Error::UnknownError => e
    
    if !already_retried
      
      confirm_facebook_friend_inviting_warning_if_shown(dev: (2..2), pro: (2..2))
      
      already_retried = true
      
      log_adding_friend_error
      
      Log.send("#{@session.id}.add_friends.retry", "Retry click_add_friend, session_id #{@session.id}", 'cucumber')
      
      retry
    
    else
      
      raise e

    end
      
  end
  
end

def log_adding_friend_error
  
  SystemMessage.save_message('fatal', "Exception encountered while inviting facebook friends, session: #{@session.id}", @account.id)
  
  Log.send("#{@session.id}.add_friends", page.html, 'cucumber')
  
  if page.all('.dialog_buttons').length > 0
    Log.send("#{@session.id}.add_friends.dialog", page.all('.dialog_buttons').first['innerHTML'], 'cucumber')
  end
  
  page.save_screenshot( Rails.root.join('log','cucumber',"#{@session.id}.add_friends.png") )
  
end

def parse_facebook_people_list_on_facebook_friends_page()
  
  people_list_css = '#fbSearchResultsBox .friendBrowserCheckboxContentGrid'
  
  raise NoPeopleListOnFriendSuggestionPage if ! page.has_css? people_list_css
    
  doc = Nokogiri::HTML.parse( find(people_list_css)['innerHTML'] )
  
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
  elsif friends_string =~ /(is)|(là)/
    1
  else
    0
  end

end

def confirm_facebook_friend_inviting_warning_if_shown(options)
  
  wait_seconds = ( Rails.env.production? or Rails.env.test? ) ? rand(options.fetch(:pro)) : rand(options.fetch(:dev))
  
  start_time = Time.now
  
  while Time.now - start_time < wait_seconds
  
    warning_css = '#pop_content .dialog_buttons .uiButtonConfirm input[name=confirm]'
    warning_css2 = '#pop_content .dialog_buttons .uiButtonConfirm input[name=close]'
    
    buttons = page.all(warning_css)
    buttons2 = page.all(warning_css2)
    
    if buttons.length > 0 || buttons2.length > 0
      
      #SystemMessage.save_message('important', "I saw friend inviting warning, account: #{@account.id}", @account.id)
      
      buttons.first.click if buttons.length > 0
      buttons2.first.click if buttons2.length > 0
      
      #SystemMessage.save_message('important', "I clicked friend inviting warning, account: #{@account.id}", @account.id)
      
      @account.increase_friend_invitation_warnings
      
      wait dev: 3, pro: 10
      
    end
    
    suggestion_css = '.uiOverlayFooter a.layerCancel'
    
    buttons = page.all(suggestion_css)
     
    if buttons.length > 0
      
      #SystemMessage.save_message('good', "I saw friend suggestion dialog, account: #{@account.id}", @account.id)
      
      buttons.first.click
      
      #SystemMessage.save_message('good', "I clicked friend suggestion dialog, account: #{@account.id}", @account.id)
      
      @account.update_attribute :friend_suggestion_dialogs, @account.friend_suggestion_dialogs + 1
      
      wait dev: 3, pro: 10
      
    end
    
    wait dev: 1, pro: (1..2)
    
  end
  
end
