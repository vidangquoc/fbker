Then(/^The program registers an email for the account$/) do
  
  case @account.email_type
  when :gmail
    gmail_register
  when :hotmail
    hotmail_register
  when :yahoomail
    yahoomail_register
  end
  
end
