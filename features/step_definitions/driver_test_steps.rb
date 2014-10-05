When(/^I visit a web page to test driver$/) do
  
  visit 'http://localhost:3000/drivers/test'
  
  find("input[data-profileid='1212121212121']")
  
end
