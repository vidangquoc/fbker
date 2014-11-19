class FriendRequestQuota < ActiveRecord::Base
  
  scope :today, ->{where date: Date.today}
  
  belongs_to :account
  
  before_create :set_number_of_requests_left
  
  private
  
  def set_number_of_requests_left
    self.number_of_requests_left = number_of_requests
  end
  
end

class << FriendRequestQuota
  
  def total_sent_today
    today.sum('number_of_requests') - total_left_today
  end
  
  def total_left_today
    today.sum('number_of_requests_left')
  end
  
end
