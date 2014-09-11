Then(/^The program handles facebook incoming friend requests on friend requests page$/) do
  
  #login_facebook(@account)
  
  handle_facebook_incoming_friend_requests_on_friend_requests_page
    
  #logout_facebook
  
end


def handle_facebook_incoming_friend_requests_on_friend_requests_page

  requests = parse_facebook_incoming_friend_requests_on_friend_requests_page
  
  requests.each do |request|
    
    puts request.inspect
    
    #TODO: check vietnamease
    #within("#fbRequestsFlyout .fbRequestList") do
    #  buttons = page.all("div[id='#{request.facebook_account_id}_1_req_aux'] div.actions button")
    #  buttons.first.click if buttons.any?
    #end
    #
    #FacebookFriendRequest.create(account_id: @account.id, facebook_account_id: request.facebook_account_id, status: 'confirmed', request_type: 'incomming')
    #
    #sleep [0.5, 0.6, 0.7, 0.8, 0.9, 1].sample
    
  end
  
end

def parse_facebook_incoming_friend_requests_on_friend_requests_page
    
  #doc = Nokogiri::HTML.parse(find('#content')['innerHTML'])
  
  doc = Nokogiri::HTML.parse( File.read( Rails.root.join('facebook_incoming_requests_all_page.html') ) )

  requests_container = doc.at_css('.ruUserBox').parent rescue nil

  requests = []

  requests_container.css('.ruUserBox').each do |div|
    
    puts 'Here'
    
    request = {}

    request[:facebook_account_id]        = div.css('.FriendRequestOutgoing input[type=button]').first['data-profileid'].strip rescue ''
    
    request[:name]                       = ''

    requests << request if request[:facebook_account_id] != '' and request[:name] != ''

  end if ! requests_container.nil?

  requests

end