class WebSession < ActiveRecord::Base  
  
  scope :status, ->(status){where status: status}

  scope :running, ->{where status: 'running'}
  
  belongs_to :account
  
  belongs_to :current_child_session, class_name: 'WebSession', foreign_key: :current_child_session_id
  
  STATUSES = {
    running: 'Running',
    passed:  'Passed',
    failed:  'Failed',
    unknown: 'Unknown'
  }

  def stop
    update_attribute :stopped, true
  end
  
  def running?
    !reload.stopped
  end
  
  def lifetime_ended?
    created_at + lifetime_minutes.minutes < DateTime.now
  end
    
  def current_child_ended?
    reload.current_child_session.nil? || current_child_session.lifetime_ended? || current_child_session.stopped?
  end
  
  def stop_current_child(status)
    if !reload.current_child_session.nil?
      current_child_session.update_attributes stopped: true, status: status, stopped_at: DateTime.now
    end
  end
  
  def replace_account(account)
    update_attribute :account, account
  end
  
  def not_current_account?(account)
    reload.account_id != account.id
  end
  
  def current_account
    reload.account
  end
  
  def is_ready?
    reload.ready
  end
  
  def is_error_handled?
    reload.error_handled?
  end
  
  class << self
    
    def start_session(options)
      
      account_id = options.fetch(:account_id)
      session_type = options.fetch(:session_type)
      parent_session_id = options[:parent_session_id]
      
      before_starting_a_poller if session_type =~ /^session_poller/
      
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
