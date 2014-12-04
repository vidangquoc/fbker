class FriendChange < ActiveRecord::Base
  belongs_to :account
  
  def update_friends_per_100_requests
    update_attribute :friends_per_100_requests, (requests_sent != 0 ? (difference.fdiv(requests_sent)*100).round : 0)
  end
  
end

class << FriendChange
  
  def track(account_id, number_of_friends)
    
    account = Account.find(account_id)
    previous_change = previous(account_id)
    requests_sent_today = account.facebook_friend_requests_sent_today
       
    change = find_or_initialize_by({account_id: account_id, date: Date.today})
    change.difference = previous_change.nil? ? 0 : number_of_friends - previous_change.number_of_friends
    change.number_of_friends = number_of_friends
    change.requests_sent = requests_sent_today
    change.requests_received = account.facebook_friend_requests_received_today
    change.warnings = account.friend_invitation_warnings
    change.warning_difference = previous_change.nil? ? 0 : account.friend_invitation_warnings - previous_change.warnings
    change.friends_per_100_requests = requests_sent_today != 0 ? (change.difference.fdiv(requests_sent_today)*100).round : 0
    
    change.save
    
  end
  
  private
  
  def previous(account_id)
    where(account_id:account_id).where(['date < ?', Date.today]).order('date desc').limit(1).first
  end
  
end