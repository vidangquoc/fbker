class ChangeFacebookAccountIdOfFacebookFriendRequestsToDecimal < ActiveRecord::Migration
  def change
    change_column :facebook_friend_requests, :facebook_account_id, :decimal, precision: 15, scale: 0
  end
end
