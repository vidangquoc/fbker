Then(/^The program handles facebook incoming friend requests on drop down$/) do
  
  login_facebook(@account)
  
  handle_facebook_incoming_friend_requests_on_dropdown
    
end


def handle_facebook_incoming_friend_requests_on_dropdown

  open_facebook_friends_dropdown

  requests = parse_facebook_incoming_friend_requests_on_dropdown

  #TODO: remove .first(2)
  requests.first(2).each do |request|

      within("#fbRequestsFlyout .fbRequestList") do

        buttons = page.all("div[id='#{request.facebook_account_id}_1_req_aux'] div.actions button")

        if buttons.any?

          if request.has_a_vietnamese_name? then
            buttons.first.click #accept
          else
            buttons.last.click #reject
          end

          request.account_id = @account.id
          request.request_type = 'incomming'
          request.status = request.has_a_vietnamese_name? ? 'accepted' : 'rejected'
          request.save

        end

      end

    sleep rand(10..20)/10.0
    
  end
  
end

def parse_facebook_incoming_friend_requests_on_dropdown
  
  doc = Nokogiri::HTML.parse( find('#fbRequestsFlyout .fbRequestList')['innerHTML'] )
  
  requests = []
  
  doc.css('ul li').each do |li|
    
    request = FacebookFriendRequest.new
    
    request.name                       = ( li.css('div.requestStatusBlock span.title a').first.content rescue '' ).gsub(/(\s)+/,' ').strip    
    request.facebook_account_id        = li.css('.requestStatus').first['id'].scan(/^\d+/)[0] rescue ''
    
    requests << request if request.name != '' and request.facebook_account_id != ''
    
  end
  
  requests
  
end