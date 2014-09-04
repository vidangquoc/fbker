When(/^Id of an account, facebook account of which has not been registered, is passed to the program$/) do 
  @account = Account.find(ENV['ACCOUNT_ID'])
end

Then(/^The program registers a facebook account for the account$/) do
  
  if @account.email_exist?
    
    if ! @account.facebook_account_exist?
    
      @account.start_registering_facebook
      
      visit 'http://facebook.com'
      
      fillin 'u_0_1', @account.first_name
      fillin 'u_0_3', @account.last_name
      fillin 'u_0_5', @account.email
      fillin 'u_0_8', @account.email
      fillin 'u_0_a', @account.facebook_password
      select_by_value 'month', @account.birthday.month
      select_by_value 'day', @account.birthday.day
      select_by_value 'year', @account.birthday.year     
      choose( @account.gender == 'f' ? 'u_0_d' : 'u_0_e' )     
      
      while @account.is_facebook_being_registered?
        sleep 1
      end
    
    else
    
      SystemMessage.save_message('warning', "Registering facebook account for an account that already has a facebook account, account_id: #{@account.id}")
      
    end

  else
    
    SystemMessage.save_message('warning', "Registering facebook account for an account email of which does not exist: #{@account.id}")
    
  end
  
end
