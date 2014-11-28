class AddFriendRequestsQuotaPerDayToAccounts < ActiveRecord::Migration
  def change
    add_column :accounts, :friend_requests_quota_per_day, :integer
  end
end
