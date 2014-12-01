class CreateFriendMicroChanges < ActiveRecord::Migration
  def change
    create_table :friend_micro_changes do |t|
      t.integer :account_id
      t.integer :number_of_friends, default: 0
      t.integer :difference
      t.integer :requests_sent
      t.date :date
      t.datetime :created_at
    end
  end
end
