When(/^Id of an account is passed to the program$/) do
  @account = Account.find(ENV['ACCOUNT_ID'])
end

Then(/^The program logs in facebook for the account$/) do
  
  @account.start_login_facebook
  
  login_facebook(@account)
  
  while @account.is_facebook_being_logged?
    sleep 1
  end
  
  logout_facebook
  
end
