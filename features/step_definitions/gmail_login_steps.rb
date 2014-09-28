Then(/^The program logs in gmail for the account$/) do
  gmail_login
end


def gmail_login
  
  visit 'http://gmail.com'
  
  fillin 'Email', @account.email
  fillin 'Passwd', @account.email_password
  uncheck 'PersistentCookie'
  
  click 'signIn'
  
end