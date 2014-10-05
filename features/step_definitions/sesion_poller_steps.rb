When(/^Id of a master account is passed to the program$/) do
  @account = MasterAccount.new
end

Then(/^The program polls for web sessions$/) do
  
  child_sessions = []
  
  SystemConfiguration.max_concurent_sessions.times do
  
    session = WebSession.start_session(
                                        account_id: 0,
                                        session_type: 'facebook_browse_multi',
                                        parent_session_id: @session.id
                                      )
            
    child_sessions.push(session)
  
  end
  
  while @session.running?
    
    idle_sessions = child_sessions.select{|session| session.current_child_lifetime_ended? }
    
    idle_sessions.each do |session|
      session.stop_current_child('passed')
    end      
    
    if !(1..6).include?  DateTime.now.hour
      
      if idle_sessions.length > 0
        
        accounts = Account.most_idle
                  .select(&:suitable_for_friend_invitation_activities)
                  .first(idle_sessions.length)
        
        idle_sessions.first(accounts.length).zip(accounts).each do |idle_session, account|
          
          idle_session.replace_account(account)
          
          wait dev: 1, pro: 60
          
        end
        
      end
          
    end
    
    break if ! @session.running?
    
    wait dev: 1, pro: 60

  end
  
  child_sessions.each do |session|
    session.stop_current_child('passed')
    session.stop
  end

end