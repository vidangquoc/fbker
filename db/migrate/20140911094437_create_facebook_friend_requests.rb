class CreateFacebookFriendRequests < ActiveRecord::Migration
  def change
    
    create_table :facebook_friend_requests do |t|
      t.integer :account_id
      t.string :facebook_account_id
      t.string :status, default: 'pending'
      t.string :request_type
      t.datetime :created_at
    end
    
    add_index :facebook_friend_requests, :facebook_account_id
    
  end
end
