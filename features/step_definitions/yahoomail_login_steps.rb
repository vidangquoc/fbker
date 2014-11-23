Then(/^The program logs in yahoomail for the account$/) do
  
  yahoomail_login
  
end

def yahoomail_login(options = {})
  
  email2 = options.fetch(:email2){false}
  
  visit 'http://mail.yahoo.com'
  
  fillin 'username', email2 ? @account.email2 : @account.email
  fillin 'passwd', email2 ? @account.email2_password : @account.email_password
  
  click 'Sign In'
  
end
