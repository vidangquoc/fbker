class AddNameToFacebookFriendRequests < ActiveRecord::Migration
  def change
    add_column :facebook_friend_requests, :name, :string
  end
end
