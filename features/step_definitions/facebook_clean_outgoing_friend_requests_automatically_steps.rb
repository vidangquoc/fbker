Then(/^The program clean facebook outgoing friend requests automatically$/) do
  
  facebook_login
  
  facebook_clean_outgoing_friend_requests_automatically
  
end

def facebook_clean_outgoing_friend_requests_automatically
  
  facebook_to_page :outgoing_friend_requests
  
  with_internet_access_lock{ click_more_link_on_facebook_pending_request_page_until_it_disappear }
  
  pending_request_facebook_account_ids = parse_facebook_outgoing_requests
  
  canceled_request_facebook_account_ids = @account.facebook_account_ids_of_old_requests_for_cleaning(SystemConfiguration.facebook_friend_requests_max_hours) & pending_request_facebook_account_ids
  
  inject_jquery_on_page
  
  with_canceling_friend_requests_lock do
  
    canceled_request_facebook_account_ids.each do |facebook_account_id|
      
      facebook_cancel_outgoing_request(facebook_account_id)
      
      request = @account.facebook_friend_requests.find_or_initialize_by(facebook_account_id: facebook_account_id)
      
      if request.new_record?
        request.request_type = FacebookFriendRequest::TYPES[:outgoing]
        request.status =  FacebookFriendRequest::STATUSES[:canceled]
        request.save
      else
        request.update_attribute :status, FacebookFriendRequest::STATUSES[:canceled]
      end
      
      wait dev: 1, pro: 2
      
    end
    
  end
  
  update_requests_status(pending_request_facebook_account_ids, canceled_request_facebook_account_ids)
  
  @account.update_fb_friend_requests_statistics
  @account.update_facebook_friend_requests_cleaned_at
  
end

def facebook_cancel_outgoing_request(facebook_account_id)
  
  retried_times = 0
  clicked_cancel = false
  
  begin
    
    clicked_cancel = facebook_click_cancel_request(facebook_account_id)
    
  rescue Capybara::ElementNotFound  => e
    
    raise e if retried_times == 3
    retried_times += 1
    retry
  
  end

  wait dev: 1, pro: 1..3 # wait for popup to be shown
  
  find('button.layerConfirm').click if clicked_cancel
  
end

def facebook_click_cancel_request(facebook_account_id)
  
  return false if page.all("button[data-profileid='#{facebook_account_id}']").length == 0
  
  scroll_to_element find("button[data-profileid='#{facebook_account_id}']"), 300
  
  page.execute_script <<-SCRIPT
    jQuery('button[data-profileid=#{facebook_account_id}]').get(0).click();
  SCRIPT
  
  wait dev: 1, pro: 1..3 # wait for menu to be shown
  
  find('#friendFlyoutContent .FriendListCancel a', wait: 10).click
  
  true
  
end