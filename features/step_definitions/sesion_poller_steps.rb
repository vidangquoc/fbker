When(/^Id of a master account is passed to the program$/) do
  @account = MasterAccount.new
end

Then(/^The program polls for web sessions$/) do
    
  while @session.reload.running?
    
    if !(1..6).include?  DateTime.now.hour

      number_of_running_sessions = WebSession.status('running').where(['session_type <> ?', 'session_poller']).count
  
      if number_of_running_sessions < WebSession::MAX_CONCURRENT_SESSIONS
  
        accounts = Account.most_idle(WebSession::MAX_CONCURRENT_SESSIONS - number_of_running_sessions)
  
        accounts.each do |account|
  
          WebSession.start_session(account_id: account.id, session_type: 'facebook_browse', parent_session_id: @session.id).stop
  
          sleep 180
  
        end
  
      end
  
    end
    
    sleep 180

  end

end