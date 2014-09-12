When(/^Id of an account is passed to the program$/) do
  @account = Account.find(ENV['ACCOUNT_ID'])
end

Then(/^The program logs in facebook for the account$/) do
  
  login_facebook(@account)
  
end
