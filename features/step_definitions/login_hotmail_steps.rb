Then(/^The program logs in hotmail for the account$/) do
  
  visit 'http://hotmail.com'
  
  fillin 'login', @account.email
  fillin 'passwd', @account.email_password
  
  click 'idSIButton9'
  
end
