Then(/^The program handles facebook incoming friend requests on drop down$/) do
  
  login_facebook(@account)
  
  begin
  
    handle_facebook_incoming_friend_requests_on_dropdown
    
  rescue Capybara::ElementNotFound => e
    SystemMessage.create(message_type: 'error', message: e.backtrace)
  end
  
  logout_facebook
  
end


def handle_facebook_incoming_friend_requests_on_dropdown

  open_facebook_friends_dropdown

  requests = parse_facebook_incoming_friend_requests_on_dropdown(find('#fbRequestsFlyout .fbRequestList')['innerHTML'])
  
  requests.each do |request|
    
    #TODO: check vietnamease
    within("div[id='#{request.facebook_account_id}_1_req_aux") do
      page.all('div.actions button').first.click
    end
    
    InvitedFacebookAccount.create(account_id: @account.id, facebook_account_id: request.facebook_account_id, status: 'confirmed')

    sleep [0.5, 0.6, 0.7, 0.8, 0.9, 1].sample
    
  end
  
end

def parse_facebook_incoming_friend_requests_on_dropdown(html)
  
  doc = Nokogiri::HTML.parse(html)
  
  requests = []
  
  doc.css('ul li').each do |li|
    
    request = FriendRequest.new
    
    request.name                       = ( li.css('div.requestStatusBlock span.title a').first.content rescue '' ).gsub(/(\s)+/,' ').strip    
    request.facebook_account_id        = li.css('.requestStatus').first['id'].scan(/^\d+/)[0] rescue ''
    
    requests << request if request.name != '' and request.facebook_account_id != ''
    
  end
  
  requests
  
end

 FriendRequest = Struct.new(:name, :facebook_account_id)