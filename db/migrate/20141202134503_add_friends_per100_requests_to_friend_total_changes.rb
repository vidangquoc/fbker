class AddFriendsPer100RequestsToFriendTotalChanges < ActiveRecord::Migration
  def change
    add_column :friend_total_changes, :friends_per_100_requests, :integer, default:0
  end
end
