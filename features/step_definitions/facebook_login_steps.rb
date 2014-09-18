When(/^Id of an account is passed to the program$/) do
  @account = Account.find(ENV['ACCOUNT_ID'])
end

Then(/^The program logs in facebook for the account$/) do
  
  facebook_login(@account)
  
end
