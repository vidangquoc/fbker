class WebSession < ActiveRecord::Base
  
  belongs_to :account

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
                            
                            "bundle exec cucumber -r features features/#{session_type}.feature",
                            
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
