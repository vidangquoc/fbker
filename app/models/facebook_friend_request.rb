class FacebookFriendRequest < ActiveRecord::Base
  
  REQUEST_MAX_HOURS = 18
  
  scope :with_facebook_account_id_in, ->(ids){ where(facebook_account_id: ids) }
  
  scope :with_facebook_account_id_not_in, ->(ids){ where(['facebook_account_id NOT IN (?)', ids]) }
  
  scope :overdue, ->{ where(['created_at <= ?', DateTime.now - REQUEST_MAX_HOURS.hours]) }
  
  scope :not_confirmed, ->{ where ['status <> "confirmed"'] }
  
  scope :pending, ->{ where ['status = "pending"'] }
  
end
