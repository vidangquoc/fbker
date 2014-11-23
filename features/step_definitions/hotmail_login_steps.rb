Then(/^The program logs in hotmail for the account$/) do
  
  hotmail_login
  
end

def hotmail_login(options = {})
  
  email2 = options.fetch(:email2){false}
  
  visit 'http://hotmail.com'
  
  fillin 'login', email2 ? @account.email2 : @account.email
  fillin 'passwd', email2 ? @account.email2_password : @account.email_password
  
  click 'idSIButton9'
  
end
