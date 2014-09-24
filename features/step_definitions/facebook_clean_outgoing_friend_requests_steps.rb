Then(/^The program helps to tidy up facebook pending outgoing requests$/) do
  
  facebook_login
    
  facebook_clean_outgoing_friend_requests
     
end

def facebook_clean_outgoing_friend_requests(manual=false)
  
  facebook_to_page :outgoing_friend_requests
  
  with_internet_access_lock{ click_more_link_on_facebook_pending_request_page_until_it_disappear }
  
  inject_jquery_on_page if manual
  
  inject_wait_button_on_page if manual
  
  pending_request_facebook_account_ids = parse_facebook_outgoing_requests
  
  mark_overdue_requests(pending_request_facebook_account_ids) if manual
  
  wait_for_session_to_stop if manual
  
  update_requests_status(pending_request_facebook_account_ids, manual)
  
  @account.update_fb_friend_requests_statistics
  @account.update_facebook_friend_requests_cleaned_at

end

def parse_facebook_outgoing_requests
    
  doc = Nokogiri::HTML.parse(find('#content')['innerHTML'])

  requests_container = doc.at_css('.ruUserBox').parent rescue nil

  facebook_account_ids = []

  requests_container.css('.ruUserBox').each do |div|

    facebook_account_id  = div.css('.FriendRequestOutgoing input[type=button]').first['data-profileid'].strip rescue ''

    facebook_account_ids << facebook_account_id if facebook_account_id != ''

  end if ! requests_container.nil?

  facebook_account_ids

end

def click_more_link_on_facebook_pending_request_page_until_it_disappear
  
  link_css    = "div[id^=outgoing_reqs_pager] a.uiMorePagerPrimary"
  loader_css  = "div[id^=outgoing_reqs_pager] span.uiMorePagerLoader"
  
  find(link_css)
     
  while page.all(link_css).length > 0 || page.all(loader_css).length > 0
     
    scroll_to_and_click find(link_css)
    
    wait dev: 2, pro: 10
  
  end
  
end

def update_requests_status(pending_request_facebook_account_ids, manual)
  
  if manual
    @account.facebook_friend_requests.with_facebook_account_id_in(pending_request_facebook_account_ids).overdue.update_all(status: 'canceled')
    @account.facebook_friend_requests.with_facebook_account_id_in(pending_request_facebook_account_ids).not_overdue.update_all(status: 'pending')
  else
    @account.facebook_friend_requests.with_facebook_account_id_in(pending_request_facebook_account_ids).update_all(status: 'pending')
  end
  
  @account.facebook_friend_requests.with_facebook_account_id_not_in(pending_request_facebook_account_ids).pending.update_all(status: 'confirmed')
  
  pending_request_facebook_account_ids.each do |facebook_account_id|
    request = FacebookFriendRequest.find_or_initialize_by facebook_account_id: facebook_account_id
    if request.new_record?
      request.account_id = @account.id
      request.request_type = 'outgoing'
      request.save
    end
  end
 
end

def mark_overdue_requests(pending_request_facebook_account_ids)
  
  overdueRequests = @account.facebook_friend_requests.with_facebook_account_id_in(pending_request_facebook_account_ids).overdue
  
  overdueRequests.each do |request|

    page.execute_script <<-SCRIP
    
      jQuery("input[data-profileid='#{request.facebook_account_id}']").closest("label").css({border: 'solid red 1px'})
      
    SCRIP
    
  end
  
end


