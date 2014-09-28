Then(/^The program registers an email for the account$/) do
  
  case @account.email_type
  when :email
    gmail_register
  when :hotmail
    hotmail_register
  end
  
end
