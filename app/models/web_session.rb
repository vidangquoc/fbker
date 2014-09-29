class WebSession < ActiveRecord::Base
  
  attr_accessor :lifetime_minutes

  scope :status, ->(status){where status: status}

  scope :running, ->{where status: 'running'}
  
  belongs_to :account

  def stop
    update_attribute :stopped, true
  end
  
  def running?
    !reload.stopped
  end
  
  def lifetime_ended?
    created_at + lifetime_minutes.minutes < DateTime.now
  end  
  
  class << self
    
    def start_session(options)
      
      account_id = options.fetch(:account_id)
      session_type = options.fetch(:session_type)
      parent_session_id = options[:parent_session_id]
      
      before_starting_a_poller if session_type == 'session_poller'
      
      session = WebSession.create!(
                                   account_id: account_id,
                                   session_type: session_type,
                                   parent_session_id: parent_session_id                         
                                  )
      
      session.lifetime_minutes = options[:lifetime_minutes]
      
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
        
    def number_of_running_sessions
      
      status('running').where(['session_type <> ?', 'session_poller']).count
       
    end
    
    def max_concurent_sessions
      SystemConfiguration.read(:max_concurent_sessions, 2).to_i
    end
    
    private
       
    def before_starting_a_poller
      
      stop_running_pollers
  
      turn_running_sessions_to_unknown_status
      
    end
    
    def stop_running_pollers
      where(account_id: 0).running.each(&:stop)
    end
    
    def turn_running_sessions_to_unknown_status
      running.update_all(status: 'unknown')
    end      
    
  end
  
end
