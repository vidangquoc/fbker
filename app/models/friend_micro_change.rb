class FriendMicroChange < ActiveRecord::Base
  belongs_to :account
end

class << FriendMicroChange
  
  def track(account_id, number_of_friends)
    
    previous_change = previous(account_id)
    
    diff = previous_change.nil? ? 0 : number_of_friends - previous_change.number_of_friends
    
    create(
            account_id:account_id,
            number_of_friends: number_of_friends,
            date: Date.today,
            difference:diff,
            requests_sent: Account.find(account_id).facebook_friend_requests_sent_today
          )
    
  end
  
  private
  
  def previous(account_id)
    where(account_id:account_id).where(['created_at < ?', DateTime.now]).order('created_at desc').limit(1).first
  end
  
end
