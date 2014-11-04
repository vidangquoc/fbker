class FriendRequestQuota < ActiveRecord::Base
  belongs_to :account
  
  before_create :set_number_of_requests_left
  
  private
  
  def set_number_of_requests_left
    self.number_of_requests_left = number_of_requests
  end
  
end
