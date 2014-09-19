Then(/^The program handles facebook incoming friend requests on drop down$/) do
  
  facebook_login(@account)
  
  handle_facebook_incoming_friend_requests_on_dropdown
    
end


def handle_facebook_incoming_friend_requests_on_dropdown

  open_facebook_friends_dropdown
    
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
      request.request_type = 'incomming'
      request.status = request.has_a_good_vietnamese_name? ? 'accepted' : 'rejected'
      request.save

    end

    sleep rand(20..30)/10.0
    
  end
  
  sleep 3
  
end

def parse_facebook_incoming_friend_requests_on_dropdown
  
  doc = Nokogiri::HTML.parse( find('#fbRequestsFlyout .fbRequestList', wait: 30)['innerHTML'] )
  
  requests = []
  
  doc.css('ul li').each do |li|
    
    request = FacebookFriendRequest.new
    
    request.name                       = ( li.css('div.requestStatusBlock span.title a').first.content rescue '' ).gsub(/(\s)+/,' ').strip    
    request.facebook_account_id        = li.css('.requestStatus').first['id'].scan(/^\d+/)[0] rescue ''
    
    requests << request if request.name != '' and request.facebook_account_id != ''
    
  end
  
  requests
  
end

def open_facebook_friends_dropdown
    
  within('#fbRequestsJewel') do
    find('a.jewelButton').click
  end
  
end