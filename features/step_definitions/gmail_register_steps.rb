Then(/^The program registers a gmail for the account$/) do
  
  gmail_register
  
end

def gmail_register
  
  if ! @account.email_exist?
  
    visit 'https://accounts.google.com/SignUp'
    
    @account.choose_an_alternate_email_randomly
    
    fillin 'FirstName', @account.first_name
    fillin 'LastName', @account.last_name
    fillin 'GmailAddress', @account.email_base_name
    fillin 'Passwd', @account.email_password
    fillin 'PasswdAgain', @account.email_password
    fillin 'BirthDay', @account.birthday.month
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
