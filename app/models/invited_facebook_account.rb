class InvitedFacebookAccount < ActiveRecord::Base
  
  REQUEST_MAX_HOURS = 18
  
  scope :with_facebook_account_id_in, ->(ids){ where(facebook_account_id: ids) }
  
  scope :with_facebook_account_id_not_in, ->(ids){ where(['facebook_account_id NOT IN (?)', ids]) }
  
  scope :overdue, ->{ where(['created_at <= ?', DateTime.now - REQUEST_MAX_HOURS.hours]) }
  
  scope :not_confirmed, ->{ where ['status <> "confirmed"'] }
  
  scope :pending, ->{ where ['status = "pending"'] }
  
  
  
  def self.start_cleaning_pending_requests(account_id)
    File.write cleaning_pending_requests_file_path(account_id), 'w'
  end
  
  def self.stop_cleaning_pending_requests(account_id)
    File.delete cleaning_pending_requests_file_path(account_id) if File.exists? cleaning_pending_requests_file_path(account_id)
  end
  
  def self.is_pending_requests_being_cleaned?(account_id)
    File.exists? cleaning_pending_requests_file_path(account_id)
  end
   
  #def self.mark_pending_requests_page_as_ready_for_parsing(account_id)
  #  File.write pending_requests_page_ready_for_parsing_file_path(account_id), 'w'
  #end
  #
  #def self.mark_pending_requests_page_as_not_ready_for_parsing(account_id)
  #  File.delete pending_requests_page_ready_for_parsing_file_path(account_id) if File.exists? pending_requests_page_ready_for_parsing_file_path(account_id)
  #end
  #
  #def self.is_pending_requests_page_ready_for_parsing?(account_id)
  #  File.exists? pending_requests_page_ready_for_parsing_file_path(account_id)
  #end
  
  private
  
  class << self
    
    def cleaning_pending_requests_file_path(account_id)
      Rails.root.join 'tmp', "cleaning_facebook_pending_requests_for_account_#{account_id}"
    end
    
    #def pending_requests_page_ready_for_parsing_file_path(account_id)
    #  Rails.root.join 'tmp', "pending_requests_page_ready_for_parsing_file_path_#{account_id}"
    #end
    
  end
  
end
