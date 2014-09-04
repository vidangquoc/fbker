When(/^Id of an account is passed to the program$/) do
  @account = Account.find(ENV['ACCOUNT_ID'])
end

Then(/^The program logs in facebook for the account$/) do
  
  @account.start_login_facebook
  
  visit 'https://facebook.com'
  
  fillin 'email', @account.email
  fillin 'pass', @account.facebook_password
  
  click 'u_0_l'
  
  while @account.is_facebook_being_logged?
    sleep 1
  end
  
end
