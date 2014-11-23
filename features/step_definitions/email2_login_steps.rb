Then(/^The program logs in the second email for the account$/) do
  
  case @account.email2_type
  when :gmail     
    gmail_login(email2: true)
  when :hotmail
    hotmail_login(email2: true)
  when :yahoomail
    yahoomail_login(email2: true)
  end
  
end
