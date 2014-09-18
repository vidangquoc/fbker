Then(/^The program visits facebook and likes stories$/) do
  
  facebook_login(@account)
    
  facebook_like_stories
  
end

def facebook_like_stories
  
  like_buttons_css = 'span span a.UFILikeLink:last-child'
  
  if page.has_selector? like_buttons_css
    
    likes = 0
    
    expected_likes = rand(1..3)
    
    3.times do        
      
      like_buttons = page.all(like_buttons_css, text: /(Thích)|(Like)/)
      
      like_buttons.each do |button|
        
        if rand(1..3) == 1
          
          if button.visible?
            
            scroll_to_and_click(button)
            
            likes += 1
            
            sleep rand(30..50)/10.0
            
          end
          
        end
        
        break if likes >= expected_likes
        
      end
      
      scroll_page_down( rand(30..50)/10.0 )
      
    end
  
  else
    
    SystemMessage.save_message 'warning', "No stories to like"
    
  end
  
end
