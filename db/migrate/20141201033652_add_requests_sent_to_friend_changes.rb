class AddRequestsSentToFriendChanges < ActiveRecord::Migration
  def change
    add_column :friend_changes, :requests_sent, :integer, default: 0
  end
end
