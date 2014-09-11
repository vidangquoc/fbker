class AddReachMaxPendingFbFriendRequestsToAccounts < ActiveRecord::Migration
  def change
    add_column :accounts, :reach_max_pending_fb_friend_requests, :boolean, default: false
  end
end
