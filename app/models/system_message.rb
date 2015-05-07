class SystemMessage < ActiveRecord::Base
  
  belongs_to :account
  
  TYPES = {
    fatal: 'Fatal',
    error: 'Error',
    notice: 'Notice',
    important: 'Important',
    good: 'Good'
  }
  
  def self.save_message(message_type, message, account_id = nil)
    create(message_type: message_type, message: message, account_id: account_id)
  end
  
end