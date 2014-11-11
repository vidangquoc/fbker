module FacebookNavigator
    
  def facebook_to_page(page)
       
    case page
      
    when :home
      
      click_facebook_navigation_item(1) if !facebook_is_page?(:home)
    
    when :incoming_friend_requests
      
      if !facebook_is_page?(:incoming_friend_requests)
        
        facebook_open_friends_dropdown
        
        with_internet_access_lock{ find('#fbRequestsFlyout a[href*=friends\/requests]').click }
        
      end
      
    when :outgoing_friend_requests
      
      if !facebook_is_page?(:outgoing_friend_requests)
        
        with_internet_access_lock do
          
          visit 'https://www.facebook.com/friends/requests/?fcref=jwl&outgoing=1'
          
        end
        
      end
      
    when :profile
      
      if !facebook_is_page?(:profile)
      
        click_facebook_navigation_item(0)
        
      end
      
    else
      
      raise "An Unknown page was requested #{page}"
      
    end
        
    #accept_browser_leaving_page_dialog
      
  end
  
  def facebook_open_friends_dropdown
    
    if page.all('#fbRequestsFlyout').length == 0 #if dropdown is not already opened
      find('#fbRequestsJewel a.jewelButton').click
    end
    
  end
  
  def facebook_close_friends_dropdown
    
    if page.all('#fbRequestsFlyout').length > 0 #if dropdown is not already closed
      
      if page.all('#fbRequestsJewel a.jewelButton').length > 0        
        page.all('#fbRequestsJewel a.jewelButton').first.click
      end
      
    end
    
  end
  
  def facebook_open_notifications_dropdown
    
    if page.all('#fbNotificationsFlyout').length == 0 #if dropdown is not already opened
      find('#fbNotificationsJewel a.jewelButton').click
    end
    
  end
  
  def facebook_close_notifications_dropdown
    
    if page.all('#fbNotificationsFlyout').length > 0 #if dropdown is not already closed
      
      if page.all('#fbNotificationsJewel a.jewelButton').length > 0        
        page.all('#fbNotificationsJewel a.jewelButton').first.click
      end
      
    end
    
  end
  
  def facebook_wait_for_notifications_dropdown_content
    page.has_selector?('#fbNotificationsFlyout .uiScrollableArea')
  end
  
  def is_on_facebook?
    !!(current_url =~ /facebook.com/)
  end
  
  def is_on_facebook_login?
    page.all('#email').length > 0 && page.all('#pass').length > 0 && page.all('#persist_box').length > 0
  end
  
  def is_facebook_login_loaded?
    page.has_selector?('#email') && page.has_selector?('#pass')
  end
  
  def page_loaded?
    page.has_selector?('body') 
  end
  
  
  private
  
  def facebook_is_page?(page_name)
    
    right = !! case page_name
      
    when :home
      
      current_path_with_query == '' || current_path_with_query == '/'
      
    when :incoming_friend_requests
      
      current_path_with_query =~ /friends\/requests/ && current_path_with_query !~ /outgoing=1/
      
    when :outgoing_friend_requests
      
      current_path_with_query =~ /friends\/requests.*outgoing=1/
      
    when :profile
      
      current_path_with_query =~ /profile\.php/ ||
      ( !@account.facebook_profile_name.nil? && current_path_with_query =~ /#{@account.facebook_profile_name}/)
    
    else
      
      raise "An Unknown page was requested #{page_name}"
      
    end
    
    Log.facebook_navigator("CURRENT PATH: #{current_path_with_query()}")
    Log.facebook_navigator("ASKED: #{page_name}")
    Log.facebook_navigator("RESULT: #{right}\n\n")
    
    right
    
  end
    
  def click_facebook_navigation_item(index)
    
    with_internet_access_lock do
    
      page.all('ul[role=navigation]').first.all('a._1ayn')[index].click
      
    end
    
  end
  
  def current_path_with_query
    uri = URI.parse(current_url)
    "#{uri.path}#{uri.query.blank? ? '' : "?#{uri.query}"}"
  end
  
  private
  
  def accept_browser_leaving_page_dialog
    
    sleep 2
     
    page.driver.browser.switch_to.alert.accept    
  
    page.all('button.layerConfirm[action="confirm"]').first.click
    
  rescue Selenium::WebDriver::Error::NoAlertPresentError, NoMethodError
  end
    
end

World(FacebookNavigator)
