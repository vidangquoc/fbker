When(/^Id of an account, hotmail account of which has not been registered, is passed to the program$/) do   
  @account = Account.find(ENV['ACCOUNT_ID'])
end


Then(/^The program registers a hotmail for the account$/) do
   
  hotmail_register
    
end

def hotmail_register(options = {})
  
  
  email2 = options.fetch(:email2){false}
  
  email_base_name = email2 ? @account.email2_base_name : @account.email_base_name
  email_password = email2 ? @account.email2_password : @account.email_password
  email_exist = email2 ? @account.email2_exist? : @account.email_exist?
  
  if ! email_exist
    
    visit 'http://hotmail.com'
    page.all('#idA_SignUp', :visible => true).first.click
    
    fillin 'iFirstName', @account.first_name
    fillin 'iLastName', @account.last_name
    fillin 'imembernamelive', email_base_name
    select_by_value 'idomain', @account.email_domain
    fillin 'iPwd', email_password
    fillin 'iRetypePwd', email_password
    select_by_value 'iCountry', @account.country
    fillin 'iZipCode', @account.zipcode
    select_by_value 'iBirthMonth', @account.birthday.month
    select_by_value 'iBirthDay', @account.birthday.day
    select_by_value 'iBirthYear', @account.birthday.year
    select_by_value 'iGender', @account.gender
    select_by_value 'iSMSCountry', @account.country
    fillin 'iAltEmail', @account.alternate_email
  
  else
    
    SystemMessage.save_message('warning', "Registering hotmail account for an account that already has a hotmail account, account_id: #{@account_id}")
    
  end 

end
