Then(/^The program clean facebook outgoing friend requests automatically$/) do
  
  facebook_login
  
  facebook_clean_outgoing_friend_requests_automatically
  
end

def facebook_clean_outgoing_friend_requests_automatically
  
  facebook_to_page :outgoing_friend_requests
  
  with_internet_access_lock{ click_more_link_on_facebook_pending_request_page_until_it_disappear }
  
  pending_request_facebook_account_ids = parse_facebook_outgoing_requests
  
  puts pending_request_facebook_account_ids.inspect
  
  canceled_request_facebook_account_ids = @account.overdue_pending_facebook_friend_requests.map(&:facebook_account_id) & pending_request_facebook_account_ids
  
  puts canceled_request_facebook_account_ids.inspect
    
  inject_jquery_on_page
  
  canceled_request_facebook_account_ids.each do |facebook_account_id|
    
    facebook_cancel_outgoing_request(facebook_account_id)
    
    @account.facebook_friend_requests.find_by(facebook_account_id: facebook_account_id).update_attribute(:status, FacebookFriendRequest::STATUSES[:canceled])
    
    wait dev: 1, pro: 2
    
  end
  
  update_requests_status(pending_request_facebook_account_ids, canceled_request_facebook_account_ids)
  
  @account.update_fb_friend_requests_statistics
  @account.update_facebook_friend_requests_cleaned_at
  
end

def facebook_cancel_outgoing_request(facebook_account_id)
  
  retried_times = 0
  
  begin
    
    facebook_click_cancel_request(facebook_account_id)
    
  rescue Capybara::ElementNotFound  => e
    
    raise e if retried_times == 3
    retried_times += 1
    retry
  
  end

  sleep 1 # wait for popup to be shown
  
  find('button.layerConfirm').click
  
end

def facebook_click_cancel_request(facebook_account_id)
  
  scroll_to_element find("input[data-profileid='#{facebook_account_id}']"), 300
  
  page.execute_script <<-SCRIPT
    jQuery('input[data-profileid=#{facebook_account_id}]').get(0).click();
  SCRIPT
  
  #jQuery('button[data-profileid=#{facebook_account_id}]').get(0).click()
  
  sleep 1 # wait for menu to be shown
  
  find('#friendFlyoutContent .FriendListCancel a', wait: 10).click
  
end