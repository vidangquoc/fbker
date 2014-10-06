class ChangeFacebookAccountIdOfFacebookFriendRequestsBackToString < ActiveRecord::Migration
  def change
    change_column :facebook_friend_requests, :facebook_account_id, :string
  end
end
