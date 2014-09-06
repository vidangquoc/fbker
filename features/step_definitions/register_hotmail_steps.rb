When(/^Id of an account, hotmail account of which has not been registered, is passed to the program$/) do   
  @account = Account.find(ENV['ACCOUNT_ID'])
end


Then(/^The program registers a hotmail for the account$/) do
   raise 'AAAAAAAAAAAA'
  if ! @account.email_exist?
    
    @account.start_registering_email
    @account.choose_an_alternate_email_randomly
    
    visit 'http://hotmail.com'
         
    page.all('#idA_SignUp', :visible => true).first.click
      
    fillin 'iFirstName', @account.first_name
    fillin 'iLastName', @account.last_name
    fillin 'imembernamelive', @account.email_base_name
    select_by_value 'idomain', @account.email_domain
    fillin 'iPwd', @account.email_password
    fillin 'iRetypePwd', @account.email_password
    select_by_value 'iCountry', @account.country
    fillin 'iZipCode', @account.zipcode
    select_by_value 'iBirthMonth', @account.birthday.month
    select_by_value 'iBirthDay', @account.birthday.day
    select_by_value 'iBirthYear', @account.birthday.year
    select_by_value 'iGender', @account.gender
    select_by_value 'iSMSCountry', @account.country
    fillin 'iAltEmail', @account.alternate_email
    
    while @account.is_email_being_registered?
      sleep 1
    end

  else
    
    SystemMessage.save_message('warning', "Registering hotmail account for an account that already has a hotmail account, account_id: #{@account_id}")
    
  end    
    
end
