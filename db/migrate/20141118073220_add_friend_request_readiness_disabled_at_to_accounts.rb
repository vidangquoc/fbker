class AddFriendRequestReadinessDisabledAtToAccounts < ActiveRecord::Migration
  def change
    add_column :accounts, :friend_request_readiness_disabled_at, :datetime
  end
end
