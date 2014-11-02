class CreateFriendRequestQuota < ActiveRecord::Migration
  def change
    create_table :friend_request_quota do |t|
      t.integer :account_id
      t.integer :number_of_requests, default: 0
      t.date :date
    end
  end
end
