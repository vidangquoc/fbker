Then(/^The program visits facebook and likes stories$/) do
  
  facebook_login
    
  facebook_like_stories
  
end

def facebook_like_stories
  
  facebook_to_page :home
  
  like_buttons_css = 'span span a.UFILikeLink:last-child'
  
  if page.has_selector? like_buttons_css
    
    likes = 0
    
    expected_likes = [0,0,0,0,0,1,1,1,2,2,3].sample
    
    3.times do        
      
      like_buttons = page.all(like_buttons_css, text: /(Thích)|(Like)/)
      
      like_buttons.each do |button|
        
        break if likes >= expected_likes
        
        if rand(1..3) == 1
          
          if button.visible?
            
            scroll_to_and_click(button)
            
            likes += 1
            
            wait dev:(3..5), pro: (5..10)
            
          end
          
        end
        
      end
      
      with_internet_access_lock do
      
        scroll_page_down( rand(30..50)/10.0 )
        
      end
      
    end
  
  else
    
    SystemMessage.save_message 'warning', "No stories to like"
    
  end
  
end
