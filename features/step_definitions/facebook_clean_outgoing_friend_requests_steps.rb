Then(/^The program helps to tidy up facebook pending outgoing requests$/) do
  
  facebook_login
    
  facebook_clean_outgoing_friend_requests
     
end

def facebook_clean_outgoing_friend_requests
  
  facebook_to_page :outgoing_friend_requests
  
  with_internet_access_lock do
  
    click_more_link_on_facebook_pending_request_page_until_it_disappear
    
  end
    
  inject_jquery_on_page
  
  facebook_account_id_of_pending_requests = parse_facebook_outgoing_requests
  
  overdueRequests = @account.facebook_friend_requests.with_facebook_account_id_in(facebook_account_id_of_pending_requests).overdue
  
  overdueRequests.each do |request|

    page.execute_script <<-SCRIP
    
      jQuery("input[data-profileid='#{request.facebook_account_id}']").closest("label").css({border: 'solid red 1px'})
      
    SCRIP
    
  end
  
  while @session.reload.running?
    sleep 1
  end if !@session.nil?
  
  ActiveRecord::Base.transaction do    
    
    @account.facebook_friend_requests.with_facebook_account_id_in(facebook_account_id_of_pending_requests).overdue.update_all(status: 'canceled')
    @account.facebook_friend_requests.with_facebook_account_id_in(facebook_account_id_of_pending_requests).not_overdue.update_all(status: 'pending')
    @account.facebook_friend_requests.with_facebook_account_id_not_in(facebook_account_id_of_pending_requests).not_confirmed.update_all(status: 'confirmed')
    
    facebook_account_id_of_pending_requests.each do |facebook_account_id|
      request = FacebookFriendRequest.find_or_initialize_by facebook_account_id: facebook_account_id
      if request.new_record?
        request.account_id = @account.id
        request.request_type = 'outgoing'
        request.save
      end
    end
    
  end
  
  @account.update_fb_friend_requests_statistics

end

def parse_facebook_outgoing_requests
    
  doc = Nokogiri::HTML.parse(find('#content')['innerHTML'])

  requests_container = doc.at_css('.ruUserBox').parent rescue nil

  facebook_account_ids = []

  requests_container.css('.ruUserBox').each do |div|

    facebook_account_id        = div.css('.FriendRequestOutgoing input[type=button]').first['data-profileid'].strip rescue ''

    facebook_account_ids << facebook_account_id if facebook_account_id != ''

  end if ! requests_container.nil?

  facebook_account_ids

end

def click_more_link_on_facebook_pending_request_page_until_it_disappear
  
  link_text_regx = /(See More Requests)|(Xem thêm yêu cầu)/
  
  link_exist = true

  find('a.uiMorePagerPrimary', text: link_text_regx) rescue link_exist = false
  
  while link_exist
    
    begin
      
      with_internet_access_lock do
      
        scroll_to_and_click(find('a.uiMorePagerPrimary', text: link_text_regx, wait:30))
        
        sleep 2
      
      end 
      
    rescue Capybara::ElementNotFound
      
      link_exist = false
      
    end
    
  end
  
end


