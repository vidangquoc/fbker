class FriendTotalChange < ActiveRecord::Base
  
  def update_friends_per_100_requests
    update_attribute :friends_per_100_requests, (requests_sent != 0 ? (difference.fdiv(requests_sent)*100).round : 0)
  end
   
end

class << FriendTotalChange
  
  def manage_track
    
    today_record = find_by({date: Date.today})
    
    if today_record.nil? || today_record.updated_at < (Time.now - SystemConfiguration.friend_requests_total_tracking_minutes.minute)
      track
    end
    
  end
  
  private
  
  def track()
    
    total_friends = Account.total_friends
    total_warnings = Account.total_invitation_warnings
    requests_sent_today =  Account.facebook_friend_requests_sent_today
    
    previous_change = previous
      
    change = find_or_initialize_by({date: Date.today})
    change.difference         = previous_change.nil? ? 0 : total_friends - previous_change.number_of_friends
    change.number_of_friends  = total_friends
    change.requests_sent      = requests_sent_today
    change.requests_received  = Account.facebook_friend_requests_received_today
    change.warnings           = total_warnings
    change.warning_difference = previous_change.nil? ? 0 : total_warnings - previous_change.warnings
    change.friends_per_100_requests = requests_sent_today != 0 ? (change.difference.fdiv(requests_sent_today)*100).round : 0
    
    change.save
    
  end
  
  def previous
    where(['date < ?', Date.today]).order('date desc').limit(1).first
  end
  
end