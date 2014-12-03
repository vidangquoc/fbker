Then(/^The program polls for web sessions with reusable browser sessions$/) do
  
  child_sessions = []
  
  while @session.running?
    
    child_sessions = child_sessions.select{|session| session.status == 'running'}
    
    running_account_ids = child_sessions.map(&:current_child_session).compact.map(&:account_id)
    
    (SystemConfiguration.sessions_max_concurent - child_sessions.length).times do
      child_sessions.push(session_poller_multi_start_child_session)
    end
    
    idle_sessions = child_sessions.select{|session| session.current_child_ended? }
    
    if !(0..5).include?  DateTime.now.hour
      
      if idle_sessions.length > 0
        
        post_accounts = Account.can_post_story(idle_sessions.length, running_account_ids).to_a
        
        idle_accounts = Account.most_idle(idle_sessions.length - post_accounts.length).to_a
        
        accounts = post_accounts + idle_accounts
        
        if post_accounts.any?
          Log.poller(running_account_ids)
          Log.poller(post_accounts.map(&:id))
          Log.poller(idle_accounts.map(&:id))
          Log.poller(accounts.map(&:id))
          3.times{Log.poller('')}
        end
        
        if accounts.map(&:id).uniq.length != accounts.length
          Log.poller_strange(post_accounts.map(&:id))
          Log.poller_strange(idle_accounts.map(&:id))
          Log.poller_strange(accounts.map(&:id))
          3.times{Log.poller('')}
        end
        
        idle_sessions.first(accounts.length).zip(accounts).each do |idle_session, account|
          
          idle_session.replace_account(account)
          
          wait dev: 1, pro: (10..15)
          
        end
        
      end
          
    end
    
    FriendTotalChange.manage_track
    
    break if ! @session.running?
    
    wait dev: 1, pro: (10..15)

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