class AddWarningsToFriendChanges < ActiveRecord::Migration
  def change
    add_column :friend_changes, :warnings, :integer, default: 0
    add_column :friend_changes, :warning_difference, :integer, default: 0
  end
end
