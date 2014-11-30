class RemoveFriendRequestsQuotaPerDayFromAccounts < ActiveRecord::Migration
  def change
    remove_column :accounts, :friend_requests_quota_per_day
  end
end
