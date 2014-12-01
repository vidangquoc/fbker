class CreateFriendChanges < ActiveRecord::Migration
  
  def change
    
    create_table :friend_changes do |t|
      t.integer :account_id
      t.date :date
      t.integer :number_of_friends
      t.integer :difference
    end
    
    add_index :friend_changes, [:account_id, :date]
    
  end
  
end
