class CreateFriendTotalChanges < ActiveRecord::Migration
  def change
    create_table :friend_total_changes do |t|
      t.date :date
      t.integer :number_of_friends
      t.integer :difference
      t.integer :requests_sent
      t.datetime :updated_at
    end
  end
end
