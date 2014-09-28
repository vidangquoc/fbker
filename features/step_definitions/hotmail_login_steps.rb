Then(/^The program logs in hotmail for the account$/) do
  
  hotmail_login
  
end

def hotmail_login
  
  visit 'http://hotmail.com'
  
  fillin 'login', @account.email
  fillin 'passwd', @account.email_password
  
  click 'idSIButton9'
  
end
