class ChangeStatusOfFacebookFriendRequestToInteger < ActiveRecord::Migration
  def change
    change_column :facebook_friend_requests, :status, :integer, limit: 1, default: 0
    change_column :facebook_friend_requests, :request_type, :integer, limit: 1
    change_column :facebook_friend_requests, :account_id, :integer, limit: 2
    change_column :facebook_friend_requests, :number_of_mutual_friends, :integer, limit: 2
  end
end
