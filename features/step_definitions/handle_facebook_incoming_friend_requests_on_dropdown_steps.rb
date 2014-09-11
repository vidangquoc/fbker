Then(/^The program handles facebook incoming friend requests on drop down$/) do
  
  login_facebook(@account)
  
  handle_facebook_incoming_friend_requests_on_dropdown
    
  logout_facebook
  
end


def handle_facebook_incoming_friend_requests_on_dropdown

  open_facebook_friends_dropdown

  requests = parse_facebook_incoming_friend_requests_on_dropdown
  
  requests.each do |request|
    
    #TODO: check vietnamease
    within("#fbRequestsFlyout .fbRequestList") do
      buttons = page.all("div[id='#{request.facebook_account_id}_1_req_aux'] div.actions button")
      buttons.first.click if buttons.any?
    end
    
    FacebookFriendRequest.create(account_id: @account.id, facebook_account_id: request.facebook_account_id, status: 'confirmed', request_type: 'incomming')

    sleep [0.5, 0.6, 0.7, 0.8, 0.9, 1].sample
    
  end
  
end

def parse_facebook_incoming_friend_requests_on_dropdown
  
  doc = Nokogiri::HTML.parse( find('#fbRequestsFlyout .fbRequestList')['innerHTML'] )
  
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