Then(/^The program logs in email for the account$/) do
  
  case @account.email_type
  when :gmail
    gmail_login
  when :hotmail
    hotmail_login
  end
  
end
