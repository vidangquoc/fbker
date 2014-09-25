When(/^I visit a web page to test driver$/) do
  
  visit 'http://localhost:3000/drivers/test'
  
  page.save_screenshot( Rails.root.join('log','cucumber',"#{@session.id}.add_friends.png") )
  
  Log.send("#{@session.id}.add_friends", page.html, 'cucumber')
  
end
