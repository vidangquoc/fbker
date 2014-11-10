class AddReadyForFriendRequestToAccounts < ActiveRecord::Migration
  def change
    add_column :accounts, :ready_for_friend_request, :boolean, default: false
  end
end
