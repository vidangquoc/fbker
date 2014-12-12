Then(/^The program chooses a story for the account and post on facebook$/) do
  
  facebook_login
  
  facebook_post_stories
  
end

def facebook_post_stories
  
  return if ! @account.can_post_story?
    
  story = @account.get_story_to_post
  
  post_form_css = %Q{form[action*="ajax/updatestatus.php"]}  
  text_area_css = "#{post_form_css} .uiMentionsInput .innerWrap textarea"
  
  if page.all(post_form_css).length == 0
    facebook_to_page :profile
  end
  
  page.has_css?(post_form_css)
    
  case story.story_type
    
  when 'url'
    
    post_button_css = "#{post_form_css} button[type=submit]:enabled"
    post_image_css = "#{post_form_css} .uiScaledImageContainer img"
    
    if_not_found_raise(text_area_css).set(story.url)
    
    wait dev: 1, pro: 3
    
    if ( find(text_area_css).value.to_s.strip == story.url.to_s.strip ) && page.has_css?(post_image_css)
      
        title = if_not_found_raise("#{post_form_css} .mbs span").text
               
        if !story.id_string.nil? && !title.include?(story.id_string)
          SystemMessage.save_message(:notice, "Url posting, Expected: #{title}, to include: #{find(text_area_css).value.to_s.strip}")
          return
        end

        if_not_found_raise(text_area_css).set(story.title.to_s)
        
        if_not_found_raise(post_button_css).click
      
        story.record_post(@account)
     
    else
      
      SystemMessage.save_message(:notice, "Url posting, Expected: #{story.url.to_s.strip}, Got: #{find(text_area_css).value.to_s.strip}")
      
      find(text_area_css).set('')
    
    end
  
  when 'image'
    
    file_field_css = "input[name^=composer_unpublished_photo]"
    file_field_mask_css = %Q{#{post_form_css} div[aria-label*="Add photos"]}
    file_field_mask_css2 = %Q{#{post_form_css} div[aria-label*="Thêm ảnh"]}    
    image_post_form_css = %Q{form[action*="photos/composer"]}
    image_post_button_css = "#{image_post_form_css} button[type=submit]:enabled"
    image_post_text_area_css = "#{image_post_form_css} .uiMentionsInput .innerWrap textarea"
  
    find(text_area_css).set('')  
    wait_for [file_field_mask_css, file_field_mask_css2]
    
    inject_jquery_on_page
    page.execute_script(
      <<-SCRIP
        jQuery('#{file_field_css}').attr('style', 'top:0; left:0; opacity:1; z-index:5; width:auto; height:auto; font-size: 14px !important')    
      SCRIP
    )
    
    story.with_image_temp_path do |image_tmp_path|
    
      if_not_found_raise(file_field_css).set(image_tmp_path)
      
      sleep 1          
      
      if_not_found_raise(image_post_button_css).click()
      
    end
    
    story.record_post(@account)
    
  when 'facebook_post'
    
    visit story.url
    
    wait_for ['a', {text: /(Like)|(Thích)/}]
       
    scroll_to_and_click( page.all('a', text: /(Like)|(Thích)/).last ) rescue nil
    
    wait dev: 1, pro: 2
    
    scroll_to_and_click( page.all('a', text: /(Share)|(Chia sẻ)/).last )
       
    if_not_found_raise('.uiOverlayFooter button.layerConfirm').click
    
    story.record_post(@account)
    
    wait dev: 1, pro: 3
    
  end
  
  wait dev: 2, pro: 5
  
rescue NoCssSelectorsMatch => e
    
  SystemMessage.save_message('error', "#{e.message}, session: #{@session.id}", @account.id)
  
end

def if_not_found_raise(css_selector, options = {})
  begin 
    find(css_selector, options)
  rescue Capybara::ElementNotFound  => e
    raise NoCssSelectorsMatch, e.message
  end
end