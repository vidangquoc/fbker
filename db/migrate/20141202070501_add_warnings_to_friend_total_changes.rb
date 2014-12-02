class AddWarningsToFriendTotalChanges < ActiveRecord::Migration
  def change
    add_column :friend_total_changes, :warnings, :integer, default: 0
    add_column :friend_total_changes, :warning_difference, :integer, default: 0
  end
end
