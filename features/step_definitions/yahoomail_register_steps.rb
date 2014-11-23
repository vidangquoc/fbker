Then(/^The program registers a yahoomail for the account$/) do

  yahoomail_register
  
end

def yahoomail_register(options={})
  
  email2 = options.fetch(:email2){false}
  
  email_base_name = email2 ? @account.email2_base_name : @account.email_base_name
  email_password = email2 ? @account.email2_password : @account.email_password
  email_exist = email2 ? @account.email2_exist? : @account.email_exist?
  
  if ! email_exist
    
    visit 'https://na.edit.yahoo.com/registration'
  
    fillin 'first-name',  @account.first_name
    fillin 'last-name',   @account.last_name
    fillin 'user-name',   email_base_name
    fillin 'password',    email_password
      
    inject_jquery_on_page
    page.execute_script <<-SCRIPT
      jQuery('label[for=female]').append('--birth: #{@account.birthday.day}-#{@account.birthday.month}-#{@account.birthday.year}');
      jQuery('label[for=female]').append(', mobile: #{@account.phone}')
      jQuery('label[for=female]').append(', gender: #{@account.gender}')
    SCRIPT
       
      
  else
    
    SystemMessage.save_message('warning', "Registering yahoomail account for an account that already has a yahoomail account, account_id: #{@account_id}")
    
  end 
  
end