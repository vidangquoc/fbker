class InvitationBatch < ActiveRecord::Base
  
  scope :today_batches, ->{where created_date: Date.today}
  
  belongs_to :account
  
  after_create :track_friend_request_quota
  
  private
  
  def track_friend_request_quota
    
    request_quota = FriendRequestQuota.find_by({account_id: account_id, date: Date.today})
    
    if ! request_quota.nil?
      request_quota.number_of_requests_left = request_quota.number_of_requests_left - self.invited_people
      request_quota.save
    end
    
  end
   
end
