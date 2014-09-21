module FacebookNavigator
    
  def facebook_to_page(page)
       
    case page
      
    when :home
      
      click_facebook_navigation_item(1) if !facebook_is_page?(:home)
    
    when :incoming_friend_requests
      
      if !facebook_is_page?(:incoming_friend_requests)
        
        open_facebook_friends_dropdown
        
        with_internet_access_lock{ find('#fbRequestsFlyout a[href*=friends\/requests]').click }
        
      end
      
    when :outgoing_friend_requests
      
      if !facebook_is_page?(:outgoing_friend_requests)
        
        with_internet_access_lock do
          
          visit 'https://www.facebook.com/friends/requests/?fcref=jwl&outgoing=1'
          
        end
        
      end
      
    when !facebook_is_page?(:profile) 
      
      click_facebook_navigation_item(0)
      
    else
      
      raise "An Unknown page was requested #{page}"
      
    end
      
  end
  
  def open_facebook_friends_dropdown
      
    within('#fbRequestsJewel') do
      find('a.jewelButton').click
    end
    
  end
  
  private
  
  def facebook_is_page?(page_name)
    
    right = !! case page_name
      
    when :home
      
      current_path_with_query == '' || current_path_with_query='/'
      
    when :incoming_friend_requests
      
      current_path_with_query =~ /friends\/requests/ && current_path_with_query != /outgoing=1/
      
    when :outgoing_friend_requests
      
      current_path_with_query =~ /friends\/requests.*outgoing=1/
      
    when :profile
      
      current_path_with_query =~ /profile\.php/ ||
      ( !@account.facebook_profile_name.nil? && current_path_with_query =~ /#{@account.facebook_profile_name}/)
      
    end
    
    facebook_navigator_log("CURRENT PATH: #{current_path_with_query}\nASKED: #{page_name}\nRESULT: #{right}\n\n")
    
    right
    
  end
    
  def click_facebook_navigation_item(index)
    
    with_internet_access_lock do
    
      within('ul[role=navigation]') do
        page.all('a._1ayn')[index].click
      end
      
    end
    
  end
  
  def current_path_with_query
    uri = URI.parse(current_url)
    "#{uri.path}#{uri.query.blank? ? '' : "?#{uri.query}"}"
  end
  
  def facebook_navigator_log(message)
    file_path = Rails.root.join('log','facebook_navigator.log')
    File.open(file_path, 'a') do |file|
      file.write message
    end
  end
  
end

World(FacebookNavigator)
