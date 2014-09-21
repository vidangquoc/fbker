Then(/^The program handles facebook incoming friend requests on drop down$/) do
  
  facebook_login
  
  facebook_handle_incomming_friend_requests
    
end


def facebook_handle_incomming_friend_requests(manually=false)
  
  if manually
    
    inject_jquery_on_page
    
    div_html = File.read(Rails.root.join('features/support/html/handle_facebook_incoming_friend_requests.html')).gsub(/\n/,'')
    
    page.execute_script <<-SCRIPT
      
      jQuery('body').append("#{div_html}")
      
      jQuery('#handleOrderButton').mouseenter(function(){
        jQuery('#handle_requests_order').show()
      })
    
    SCRIPT
    
    while page.all('#handle_requests_order').length == 0
      sleep(2)
    end
    
  else
    
    with_internet_access_lock{ open_facebook_friends_dropdown }
    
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
      request.request_type = 'incomming'
      request.status = request.has_a_good_vietnamese_name? ? 'accepted' : 'rejected'
      request.save

    end

    sleep rand(20..30)/10.0
    
  end
  
  @account.update_fb_friend_requests_statistics
  
  sleep 3
  
end

def parse_facebook_incoming_friend_requests_on_dropdown
  
  find('#fbRequestsFlyout #fbRequestsList .fbRequestList') #wait for requests list to be shown
  
  doc = Nokogiri::HTML.parse( find('#fbRequestsFlyout #fbRequestsList')['innerHTML'] )
  
  requests = []
  
  doc.css('.fbRequestList ul li').each do |li|
    
    request = FacebookFriendRequest.new
    
    request.name                       = ( li.css('div.requestStatusBlock span.title a').first.content rescue '' ).gsub(/(\s)+/,' ').strip    
    request.facebook_account_id        = li.css('.requestStatus').first['id'].scan(/^\d+/)[0] rescue ''
    
    requests << request if request.name != '' and request.facebook_account_id != ''
    
  end
  
  puts requests.inspect
  
  requests
  
end