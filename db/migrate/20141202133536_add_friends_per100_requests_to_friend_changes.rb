class AddFriendsPer100RequestsToFriendChanges < ActiveRecord::Migration
  def change
    add_column :friend_changes, :friends_per_100_requests, :integer, default:0
  end
end
