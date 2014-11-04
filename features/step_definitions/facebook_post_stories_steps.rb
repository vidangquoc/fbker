Then(/^The program chooses a story for the account and post on facebook$/) do
  
  facebook_login
  
  facebook_post_stories
  
end

def facebook_post_stories
  
  post_form_css = %Q{form[action*="ajax/updatestatus.php"]}
  text_area_css = "#{post_form_css} .uiMentionsInput .innerWrap textarea"
  post_button_css = "#{post_form_css} button[type=submit]"
  file_field_css = "input[name^=composer_unpublished_photo]"
  file_field_mask_css = %Q{#{post_form_css} div[aria-label*="Add photos"]}
  file_field_mask_css2 = %Q{#{post_form_css} div[aria-label*="Thêm ảnh"]}
  
  if page.all(post_form_css).length == 0
    facebook_to_page :profile
  end
  
  page.has_css?(post_form_css)
  
  #story = @account.get_story_to_post
  
  #find(text_area_css).set(story.url)
  
  #post_image_css = "#{post_form_css} .uiScaledImageContainer img"
  
  #page.has_css? post_image_css, wait: 60
  
  #find(text_area_css).set(story.title.to_s)
  
  find(text_area_css).set('')
  
  inject_jquery_on_page
  
  wait_for [file_field_mask_css, file_field_mask_css2], 300
  #page.has_css? file_field_mask_css
  
  inject_wait_button_on_page

  page.execute_script(
    <<-SCRIP
      jQuery('#{file_field_css}').attr('style', 'top:0; left:0; opacity:1; z-index:5; width:auto; height:auto; font-size: 14px !important')    
    SCRIP
  )
    
  page.all(file_field_css).first.set('/home/vidaica/personal/images/fruits/jack_fruit.jpeg')
  
  puts 'SET'
  
  #attach_file 'composer_unpublished_photo[]', '/home/vidaica/personal/images/fruits/jack_fruit.jpeg'
  
  #post_button_css = "#{post_form_css} button[type=submit]"
  
  #find(post_button_css).click
    
end