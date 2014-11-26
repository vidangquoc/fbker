Then(/^The program handles facebook incoming friend requests on drop down$/) do
  
  facebook_login
  
  facebook_handle_incomming_friend_requests
    
end


def facebook_handle_incomming_friend_requests(manually=false)
  
  if manually
    
    inject_jquery_on_page
    
    inject_wait_button_on_page
    
  else
    
    with_internet_access_lock do
      
      facebook_open_friends_dropdown
      
      find('#fbRequestsFlyout #fbRequestsList .fbRequestList') #wait for requests list to be shown
      
      if page.all('.friendConfirmedNotifsUnitAggregated').length > 0
        
        inject_jquery_on_page
        
        page.execute_script <<-SCRIPT
          jQuery('.friendConfirmedNotifsUnitAggregated .xoutNotifsUnitButton').show().click();
        SCRIPT
        
      end
      
    end
    
  end
    
  requests = parse_facebook_incoming_friend_requests_on_dropdown

  requests.each do |request|

    buttons = page.all("div[id='#{request.facebook_account_id}_1_req_aux'] div.actions button")

    if buttons.any?

      if request.has_a_good_vietnamese_name? then
        buttons.first.click #accept
      else
        buttons.last.click #reject
      end

      request.account_id = @account.id
      request.request_type = FacebookFriendRequest::TYPES[:incomming]
      request.status = request.has_a_good_vietnamese_name? ? FacebookFriendRequest::STATUSES[:accepted] : FacebookFriendRequest::STATUSES[:rejected]
      request.save

    end

    wait dev: (2..3), pro: (5..10)
    
  end
  
  @account.update_fb_friend_requests_statistics
  
  wait dev: 3, pro: 10
  
  facebook_close_friends_dropdown
  
end

def parse_facebook_incoming_friend_requests_on_dropdown
  
  doc = Nokogiri::HTML.parse( find('#fbRequestsFlyout #fbRequestsList')['innerHTML'] )
  
  requests = []
  
  doc.css('.fbRequestList ul li').each do |li|
    
    request = FacebookFriendRequest.new
    
    request.name                       = ( li.css('div.requestStatusBlock span.title a').first.content rescue '' ).gsub(/(\s)+/,' ').strip    
    request.facebook_account_id        = li.css('.requestStatus').first['id'].scan(/^\d+/)[0] rescue ''
    
    requests << request if request.name != '' and request.facebook_account_id != ''
    
  end
  
  requests
  
end