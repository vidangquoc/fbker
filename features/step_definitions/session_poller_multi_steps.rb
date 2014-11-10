Then(/^The program polls for web sessions with reusable browser sessions$/) do
  
  child_sessions = []
  
  SystemConfiguration.max_concurent_sessions.times do
      
    child_sessions.push(session_poller_multi_start_child_session)
  
  end
  
  while @session.running?
    
    child_sessions = child_sessions.select{|session| session.status == 'running'}
    
    (SystemConfiguration.max_concurent_sessions - child_sessions.length).times do
      child_sessions.push(session_poller_multi_start_child_session)
    end
    
    idle_sessions = child_sessions.select{|session| session.current_child_lifetime_ended? }
    
    if !(1..6).include?  DateTime.now.hour
      
      if idle_sessions.length > 0
        
        accounts = Account.most_idle
                  .select(&:suitable_for_running_session?)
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
    session.stop
  end

end

def session_poller_multi_start_child_session
  WebSession.start_session(
                            account_id: 0,
                            session_type: 'facebook_browse_multi',
                            parent_session_id: @session.id
                          )
end