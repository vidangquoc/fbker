Then(/^The program waits for accounts being passed and browse facebook with the passed accounts consecutively$/) do
    
  while @session.running?
    
    if ! @session.current_account.nil? && @session.not_current_account?(@account)
      
      @session.stop_current_child('passed')
      
      @account.set_facebook_cookies(get_me_the_cookies) if !@account.is_master?
      @account = @session.current_account
      
      child_session = WebSession.create(
        account_id: @account.id,
        session_type: 'facebook_browse_multi_child',
        parent_session_id: @session.id,
        lifetime_minutes: rand( SystemConfiguration.sessions_lifetime_minutes )
      )
      
      @session.update_attribute :current_child_session, child_session
      
      facebook_browse_with_new_account
      
    end
    
    wait dev: 1, pro: 60
    
  end
  
  @session.stop_current_child('passed')

end


def facebook_browse_with_new_account
  
  facebook_login   
  
  facebook_do_browse_action(facebook_browse_schemas.sample)
  
rescue Exception => e
  
  @session.stop_current_child('failed')
  
  raise e
  
end
