class AddFriendRequestsRestrictedToAccounts < ActiveRecord::Migration
  def change
    add_column :accounts, :friend_requests_restricted, :boolean
  end
end
