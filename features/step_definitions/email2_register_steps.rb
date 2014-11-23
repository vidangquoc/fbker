Then(/^The program registers the second email for the account$/) do
  
  case @account.email2_type
  when :gmail
    gmail_register(email2: true)
  when :hotmail
    hotmail_register(email2: true)
  when :yahoomail
    yahoomail_register(email2: true)
  end
  
end
