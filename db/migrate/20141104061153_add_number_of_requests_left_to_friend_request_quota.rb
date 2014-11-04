class AddNumberOfRequestsLeftToFriendRequestQuota < ActiveRecord::Migration
  def change
    add_column :friend_request_quota, :number_of_requests_left, :integer, default:0
  end
end
