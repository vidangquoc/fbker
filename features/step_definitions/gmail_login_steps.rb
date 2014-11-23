Then(/^The program logs in gmail for the account$/) do
  gmail_login
end


def gmail_login(options = {})
  
  email2 = options.fetch(:email2){false}
  
  visit 'http://gmail.com'
  
  fillin 'Email', email2 ? @account.email2 : @account.email
  fillin 'Passwd', email2 ? @account.email2_password : @account.email_password
  uncheck 'PersistentCookie'
  
  click 'signIn'
  
end