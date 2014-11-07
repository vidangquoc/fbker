When(/^I visit a web page to test driver$/) do
  
  #@account = Account.find(30)
  
  #facebook_login
  
  visit 'http://localhost:3000/drivers/test'
 
  page.all('button.layerConfirm[action="confirm"]').first.click
  
end