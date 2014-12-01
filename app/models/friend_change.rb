class FriendChange < ActiveRecord::Base
  belongs_to :account
end

class << FriendChange
  
  def track(account_id, number_of_friends)
    
    previous_change = previous(account_id)
    
    diff = previous_change.nil? ? 0 : number_of_friends - previous_change.number_of_friends
    
    change = find_or_initialize_by({account_id: account_id, date: Date.today})
    change.difference = diff
    change.number_of_friends = number_of_friends
    change.requests_sent = Account.find(account_id).facebook_friend_requests_sent_today
    
    change.save
    
  end
  
  private
  
  def previous(account_id)
    where(account_id:account_id).where(['date < ?', Date.today]).order('date desc').limit(1).first
  end
  
end