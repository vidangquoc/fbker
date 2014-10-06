namespace :db do
  
  task :backup do |t|
    system ""    
  end
  
  desc 'change_facebook_friend_request_statuses_to_integer'
  task :change_facebook_friend_request_statuses_to_integer => :environment do
    FacebookFriendRequest::STATUSES.each_pair do |key, value|
      FacebookFriendRequest.where(status: key.to_s).update_all(status: value)
    end
  end
  
  desc 'change_facebook_friend_request_types_to_integer'
  task :change_facebook_friend_request_types_to_integer => :environment do
    FacebookFriendRequest::TYPES.each_pair do |key, value|
      FacebookFriendRequest.where(request_type: key.to_s).update_all(request_type: value)
    end
  end
  
end