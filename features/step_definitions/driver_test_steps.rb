When(/^I visit a web page to test driver$/) do
  
  visit 'http://localhost:3000/drivers/test'
  
  #page.save_screenshot( Rails.root.join('log','cucumber',"#{@session.id}.add_friends.png") )
  
  #Log.send("#{@session.id}.add_friends", page.html, 'cucumber')
  inject_jquery_on_page
  
  inject_control_panel_and_wait_for_execution_permission
  
end
