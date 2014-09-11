Then(/^The program helps to tidy up facebook pending outgoing requests$/) do
  
  login_facebook(@account)
    
  erase_facebook_pending_friend_requests
     
  logout_facebook
  
end

def erase_facebook_pending_friend_requests
  
  InvitedFacebookAccount.start_cleaning_pending_requests(@account.id)

  to_facebook_outgoing_friend_request_page
  
  click_more_link_on_facebook_pending_request_page_until_it_disappear
    
  inject_jquery_on_page
  
  facebook_account_id_of_pending_requests = parse_facebook_outgoing_requests
  
  overdueRequests = @account.invited_facebook_accounts.with_facebook_account_id_in(facebook_account_id_of_pending_requests).overdue
  
  overdueRequests.each do |request|

    page.execute_script <<-SCRIP
    
      jQuery("input[data-profileid='#{request.facebook_account_id}']").closest("label").css({border: 'solid red 1px'})
      
    SCRIP
    
  end
  
  while InvitedFacebookAccount.is_pending_requests_being_cleaned?(@account.id)
    sleep 1
  end
  
  ActiveRecord::Base.transaction do
    @account.invited_facebook_accounts.with_facebook_account_id_in(facebook_account_id_of_pending_requests).overdue.update_all(status: 'canceled')
    @account.invited_facebook_accounts.with_facebook_account_id_not_in(facebook_account_id_of_pending_requests).not_confirmed.update_all(status: 'confirmed')
  end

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
  
  find('a.uiMorePagerPrimary:nth-of-type(1)', text: link_text_regx, wait:10)
  
  link_exist = true
   
  while link_exist
    
    begin
      
      find('a.uiMorePagerPrimary', text: link_text_regx, wait:2).click
      
      sleep 1
      
    rescue Capybara::ElementNotFound
      
      link_exist = false
      
    end
    
  end
  
end


