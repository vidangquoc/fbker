When(/^Id of a master account is passed to the program$/) do
  @account = MasterAccount.new
end

Then(/^The program polls for web sessions$/) do
  
  child_sessions = []
    
  while @session.running?
    
    ended_sessions = child_sessions.select{|session| session.lifetime_ended? }
    child_sessions = child_sessions - ended_sessions
    
    ended_sessions.each do |session|
      session.stop
      Log.session_poller("Session #{session.id} ended, lifetime: #{session.lifetime_minutes}\n")
    end
    
    if !(1..6).include?  DateTime.now.hour

      number_of_running_sessions = WebSession.number_of_running_sessions
  
      if number_of_running_sessions < SystemConfiguration.max_concurent_sessions
          
        accounts = Account.most_idle
                  .select(&:suitable_for_friend_invitation_activities)
                  .first(SystemConfiguration.max_concurent_sessions - number_of_running_sessions)
  
        accounts.each do |account|
  
          session = WebSession.start_session(
                                              account_id: account.id,
                                              session_type: 'facebook_browse',
                                              parent_session_id: @session.id,
                                              lifetime_minutes: rand( SystemConfiguration.session_lifetime_minutes )
                                            )
          
          child_sessions.push(session)
          
          Log.session_poller("Start session #{session.id}\n")
  
          wait dev: 5, pro: 60
          
          break if ! @session.running?
  
        end
  
      end
  
    end
    
    break if ! @session.running?
    
    wait dev: 5, pro: 60

  end
  
  child_sessions.each do |session|
    session.stop
    Log.session_poller("Session #{session.id} ended early, lifetime: #{session.lifetime_minutes}\n")
  end

end