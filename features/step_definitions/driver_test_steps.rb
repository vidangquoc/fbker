When(/^I visit a web page to test driver$/) do
  
  #@account = Account.find(4)
  
  visit 'http://localhost:3000/drivers/test'
  
  #sleep 10
  
  #create_cookie('vidaica', 'AAAAAAAAAAAAA')
  
  #create_cookie('camconuong', 'AAAAAAAAAAAAA')
  #facebook_login
  
  #cookies =   [
  #              {:name=>"datr", :value=>"aR1KVB_2cHa8tvnnPeLgjGs7", :path=>"/", :domain=>".facebook.com", :expires=>'Sun, 23 Oct 2016 09:35:38 +0000', :secure=>false},
  #              {:name=>"c_user", :value=>"100006717348604", :path=>"/", :domain=>".facebook.com", :expires=>nil, :secure=>true},
  #              {:name=>"fr", :value=>"0Bw0NyqMvm0rq8j9S.AWUclgTEW2-Rwhz-rejPk6frs8g.BUSh1t.NP.AAA.0.AWVQDVGK", :path=>"/", :domain=>".facebook.com", :expires=>'Sun, 23 Nov 2014 09:35:38 +0000', :secure=>false},
  #              {:name=>"xs", :value=>"135%3AfuYs8qc_7vpLlQ%3A2%3A1414143341%3A4988", :path=>"/", :domain=>".facebook.com", :expires=>nil, :secure=>true},
  #              {:name=>"csm", :value=>"2", :path=>"/", :domain=>".facebook.com", :expires=>nil, :secure=>false},
  #              {:name=>"s", :value=>"Aa7O25Fx7nHlTqJ-.BUSh1t", :path=>"/", :domain=>".facebook.com", :expires=>nil, :secure=>true},
  #              {:name=>"lu", :value=>"RgZR_OhyD3c8JywxQSaTfi6A", :path=>"/", :domain=>".facebook.com", :expires=>'Sun, 23 Oct 2016 09:35:38 +0000', :secure=>true}
  #            ]
  #
  #@account.set_facebook_cookies(cookies)
  #puts @account.get_facebook_cookies
  #puts get_me_the_cookies
  #puts parse_facebook_outgoing_requests.count
  
  #puts( page.all("input[name^=composer_unpublished_photo]").length > 0 )
  
  #post_form_css = %Q{form[action*="ajax/updatestatus.php"]}
  #file_field_mask_css = %Q{#{post_form_css} div[aria-label*="Add photos"]}
  #file_field_mask_css2 = %Q{#{post_form_css} div[aria-label*="Thêm ảnh"]}
  
  #wait_for [file_field_mask_css, file_field_mask_css2], 300
  
  #page.all file_field_mask_css
  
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
  
end
