class AddNumberOfMutualFriendsToFacebookFriendRequests < ActiveRecord::Migration
  def change
    add_column :facebook_friend_requests, :number_of_mutual_friends, :integer
    add_column :facebook_friend_requests, :works_at, :string
  end
end
