When(/^Id of a master account is passed to the program$/) do
  @account = MasterAccount.new
end

Then(/^The program polls for web sessions$/) do
  
  child_sessions = []
    
  while @session.running?
    
    child_sessions.each do |session|
      if session.lifetime_ended?
        session.stop
        WebSession.log("Session #{session.id} ended at #{Time.now.to_s(:db)}, lifetime: #{session.lifetime_minutes}\n")
      end
    end
    
    if !(1..6).include?  DateTime.now.hour

      number_of_running_sessions = WebSession.number_of_running_sessions
  
      if number_of_running_sessions < WebSession::MAX_CONCURRENT_SESSIONS
  
        accounts = Account.most_idle(WebSession::MAX_CONCURRENT_SESSIONS - number_of_running_sessions)
  
        accounts.each do |account|
  
          session = WebSession.start_session(
                                              account_id: account.id,
                                              session_type: 'facebook_browse',
                                              parent_session_id: @session.id,
                                              lifetime_minutes: rand(20..40)
                                            )
          
          child_sessions.push(session)
          
          WebSession.log("Start session #{session.id} at #{Time.now.to_s(:db)}\n")
  
          sleep 180
  
        end
  
      end
  
    end
    
    sleep 180

  end
  
  child_sessions.each do |session|
    session.stop
    WebSession.log("Session #{session.id} ended early at #{Time.now.to_s(:db)}, lifetime: #{session.lifetime_minutes}\n")
  end

end