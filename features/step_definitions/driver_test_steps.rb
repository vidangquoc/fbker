When(/^I visit a web page to test driver$/) do
  
  @account = Account.find(30)
  
  facebook_login
 
  post_form_css = %Q{form[action*="ajax/updatestatus.php"]}
  text_area_css = "#{post_form_css} .uiMentionsInput .innerWrap textarea"
  
   sleep 30
  
  find(text_area_css).set('Feeling good')
  
  sleep 3
  
  facebook_to_page :outgoing_friend_requests
  
  sleep 3
  
  accept_browser_leaving_page_dialog
    
  facebook_to_page :home
  
end


def accept_browser_leaving_page_dialog
     
  page.driver.browser.switch_to.alert.accept    

  find('button.layerConfirm[action="confirm"]').click
  
rescue Selenium::WebDriver::Error::NoAlertPresentError, NoMethodError
end