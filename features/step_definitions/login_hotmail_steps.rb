Then(/^The program logs in hotmail for the account$/) do
  
  @account.start_login_hotmail
  
  visit 'http://hotmail.com'
  
  fillin 'login', @account.email
  fillin 'passwd', @account.email_password
  
  click 'idSIButton9'
  
  while @account.is_hotmail_being_logged?
    sleep 1
  end
  
end
