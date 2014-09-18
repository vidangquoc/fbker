module FacebookNavigator
  
  def to_facebook_home
    
    click_facebook_navigation_item(1)
    
  end
  
  def to_facebook_profile
    
    click_facebook_navigation_item(0)
    
  end
    
  def from_facebook_home_to_friends_page
    
    page.all('.ego_section .uiHeaderActions').first.click   
  
  end

  def to_facebook_outgoing_friend_request_page

    visit 'https://www.facebook.com/friends/requests/?fcref=jwl&outgoing=1'

  end
  
  def to_facebook_friend_requests_page
    visit 'https://www.facebook.com/friends/requests/?fcref=ffb'
  end
  
  private
  
  def click_facebook_navigation_item(index)
    within('ul[role=navigation]') do
      page.all('a._1ayn')[index].click
    end
  end
  
end

World(FacebookNavigator)
