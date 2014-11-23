Then(/^The program registers a gmail for the account$/) do
  
  gmail_register
  
end

def gmail_register(options={})
  
  email2 = options.fetch(:email2){false}
  
  email_base_name = email2 ? @account.email2_base_name : @account.email_base_name
  email_password = email2 ? @account.email2_password : @account.email_password
  email_exist = email2 ? @account.email2_exist? : @account.email_exist?
  
  if ! email_exist
    
    visit 'https://accounts.google.com/SignUp'
    
    fillin 'FirstName', @account.first_name
    fillin 'LastName', @account.last_name
    fillin 'GmailAddress', email_base_name
    fillin 'Passwd', email_password
    fillin 'PasswdAgain', email_password
    fillin 'BirthDay', @account.birthday.day
    fillin 'BirthYear', @account.birthday.year
    fillin 'RecoveryPhoneNumber', @account.phone
    fillin 'RecoveryEmailAddress', @account.alternate_email
    check 'TermsOfService'
    
    inject_jquery_on_page
    page.execute_script <<-SCRIPT
      jQuery('#BirthdayLabel').append('<span> - #{@account.birthday.month}</span>');
      jQuery('#GenderLabel').append('<span> - #{@account.gender}</span>');
    SCRIPT
  
  else
    
    SystemMessage.save_message('warning', "Registering hotmail account for an account that already has a hotmail account, account_id: #{@account_id}")
    
  end 
  
end
