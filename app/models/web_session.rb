class WebSession < ActiveRecord::Base
  
  belongs_to :account
  
  FEATURE_FILES = {
    'facebook_register' => 'register_facebook',
    'facebook_login' => 'login_facebook',
    'facebook_adding_friends' => 'add_facebook_friends_on_friend_requests_page',
    'facebook_cleaning_pending_requests' => 'tidy_up_facebook_pending_requests',
    'facebook_handle_incomming_friend_requests' => 'handle_facebook_incoming_friend_requests_on_dropdown',
    'hotmail_register' => 'register_hotmail',
    'hotmail_login' => 'login_hotmail'
  }
  
  def stop
    update_attribute :stopped, true
  end
  
  def running?
    ! stopped
  end
  
  class << self
    
    def start_session(options)
      
      account_id = options.fetch(:account_id)
      session_type = options.fetch(:session_type)
      
      session = WebSession.create!(account_id: account_id, session_type: session_type)
      
      pid = Process.spawn(
                            {
                              'ACCOUNT_ID' => account_id.to_s,
                              'SESSION_ID'=> session.id.to_s
                            },
                            
                            "bundle exec cucumber -r features features/#{FEATURE_FILES.fetch(session_type)}.feature",
                            
                            {
                              :out => Rails.env.development? ? STDOUT : 'log/cucumber.log',
                              :err => Rails.env.development? ? STDOUT : 'log/cucumber.error.log'
                            }
                         )

      Process.detach pid
    
      session.update_attribute :pid, pid
      
      session
      
    end
    
  end
  
end
