class SystemMessage < ActiveRecord::Base
  
  def self.save_message(message_type, message)
    create(message_type: message_type, message: message)
  end
  
end
