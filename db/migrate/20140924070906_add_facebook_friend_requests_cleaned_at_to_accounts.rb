class AddFacebookFriendRequestsCleanedAtToAccounts < ActiveRecord::Migration
  def change
    add_column :accounts, :facebook_friend_requests_cleaned_at, :datetime
  end
end
