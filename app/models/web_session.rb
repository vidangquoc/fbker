class WebSession < ActiveRecord::Base

  scope :status, ->(status){where status: status}

  scope :running, ->{where status: 'running'}
  
  belongs_to :account

  MAX_CONCURRENT_SESSIONS = 2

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
                            
                            "bundle exec cucumber -r features features/#{session_type}.feature | tee -a log/cucumber/#{session.id}.log"
                            
                         )

      Process.detach pid
    
      session.update_attribute :pid, pid
      
      session
      
    end
    
    def start_poller
      
      stop_running_pollers
  
      turn_running_sessions_to_unknown_status

      start_session account_id: -1, session_type: 'session_poller'
      
    end
    
    private
    
    def stop_running_pollers
      where(account_id: -1).running.each(&:stop)
    end
    
    def turn_running_sessions_to_unknown_status
      running.update_all(status: 'unknown')
    end
    
  end
  
end
