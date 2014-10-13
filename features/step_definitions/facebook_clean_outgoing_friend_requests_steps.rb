Then(/^The program helps to tidy up facebook pending outgoing requests$/) do
  
  facebook_login
    
  facebook_clean_outgoing_friend_requests
     
end

def facebook_clean_outgoing_friend_requests(manual=false)
  
  facebook_to_page :outgoing_friend_requests
  
  with_internet_access_lock{ click_more_link_on_facebook_pending_request_page_until_it_disappear }
  
  if manual
    
    inject_jquery_on_page
  
    inject_control_panel_and_wait_for_execution_permission
    
  end
  
  pending_request_facebook_account_ids = parse_facebook_outgoing_requests
  
  puts pending_request_facebook_account_ids.inspect
  
  canceled_request_facebook_account_ids = []
  
  if manual
    
    cleaning_schema = page.all('#cleaning_schema').first['value']
    
    canceled_request_facebook_account_ids = get_canceled_request_facebook_account_ids(cleaning_schema) & pending_request_facebook_account_ids
    
    mark_canceled_requests(canceled_request_facebook_account_ids)
    
    puts canceled_request_facebook_account_ids.inspect
    
    canceled_request_facebook_account_ids.each do |facebook_account_id|
    
      facebook_cancel_outgoing_request(facebook_account_id)
      
      @account.facebook_friend_requests.find_by(facebook_account_id: facebook_account_id).update_attribute(:status, FacebookFriendRequest::STATUSES[:canceled])
      
      wait dev: 1, pro: 2
      
    end
  
    wait_for_session_to_stop
      
    return if @session.status == 'stop_abnormally'
    
  end
  
  update_requests_status(pending_request_facebook_account_ids, canceled_request_facebook_account_ids)
  
  @account.update_fb_friend_requests_statistics
  @account.update_facebook_friend_requests_cleaned_at

end

def parse_facebook_outgoing_requests
    
  doc = Nokogiri::HTML.parse(find('#content')['innerHTML'])

  requests_container = doc.at_css('.ruUserBox').parent rescue nil

  facebook_account_ids = []

  requests_container.css('.ruUserBox').each do |div|

    facebook_account_id  = div.css('button.FriendRequestOutgoing').first['data-profileid'].strip rescue ''

    facebook_account_ids << facebook_account_id if facebook_account_id != ''

  end if ! requests_container.nil?

  facebook_account_ids

end

def click_more_link_on_facebook_pending_request_page_until_it_disappear
  
  link_css    = "div[id^=outgoing_reqs_pager] a.uiMorePagerPrimary"
  loader_css  = "div[id^=outgoing_reqs_pager] span.uiMorePagerLoader"
  
  find(link_css)
     
  while page.all(link_css).length > 0 || page.all(loader_css).length > 0
    
    scroll_to_and_click find(link_css) if page.all(link_css).length > 0
    
    wait dev: 2, pro: 3..6
  
  end
  
end

def update_requests_status(pending_request_facebook_account_ids, canceled_request_facebook_account_ids)
  
  @account.facebook_friend_requests.with_facebook_account_id_in(canceled_request_facebook_account_ids).update_all(status: FacebookFriendRequest::STATUSES[:canceled])
  @account.facebook_friend_requests.with_facebook_account_id_in(pending_request_facebook_account_ids - canceled_request_facebook_account_ids).update_all(status: FacebookFriendRequest::STATUSES[:pending])
  @account.facebook_friend_requests.with_facebook_account_id_not_in(pending_request_facebook_account_ids).pending.update_all(status: FacebookFriendRequest::STATUSES[:confirmed])
  
  pending_request_facebook_account_ids.each do |facebook_account_id|
    request = FacebookFriendRequest.find_or_initialize_by account_id: @account.id, facebook_account_id: facebook_account_id
    if request.new_record?
      request.account_id = @account.id
      request.request_type = 'outgoing'
      request.save
    end
  end
 
end

def mark_canceled_requests(canceled_request_facebook_account_ids)
  
  canceled_requests = @account.facebook_friend_requests.with_facebook_account_id_in(canceled_request_facebook_account_ids)
  
  canceled_requests.each do |request|

    page.execute_script <<-SCRIP
    
      jQuery("input[data-profileid='#{request.facebook_account_id}']").closest("label").css({border: 'solid red 1px'})
      
    SCRIP
    
  end
  
end

def inject_control_panel_and_wait_for_execution_permission
  
  
  div_html = File.read(Rails.root.join('features/support/html/manually_clean_outgoing_friend_requests.html')).gsub(/\n/,'')
    
  page.execute_script <<-SCRIPT
    
    (function($){
    
      $('body').append("#{div_html}")
    
      $('.clearing_schemas').mouseenter(function(){
        $('#cleaning_schema').val( $(this).val() )
      })
      
      $('#handleOrderButton').mouseenter(function(){
        $('#handle_requests_order').show()
      })
      
    })(jQuery)
  
  SCRIPT
  
  while page.all('#handle_requests_order').length == 0
    sleep 2
  end
  
end

def get_canceled_request_facebook_account_ids(cleaning_schema)
  
  cleaning_schema = 'all' if cleaning_schema.blank?
  splits = cleaning_schema.split('-')
  scheme = splits[0].strip.to_sym
  value  = splits[1].to_i
  
  case scheme
  when :all then @account.facebook_friend_requests.pending.map(&:facebook_account_id)
  when :rand then @account.facebook_friend_requests.pending.map(&:facebook_account_id).sample(value)
  when :over then @account.facebook_friend_requests.pending.older_than_hours(value).map(&:facebook_account_id)
  end
  
end


