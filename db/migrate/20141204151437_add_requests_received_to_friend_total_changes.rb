class AddRequestsReceivedToFriendTotalChanges < ActiveRecord::Migration
  def change
    add_column :friend_total_changes, :requests_received, :integer, default: 0
  end
end
