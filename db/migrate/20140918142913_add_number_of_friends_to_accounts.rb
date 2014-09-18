class AddNumberOfFriendsToAccounts < ActiveRecord::Migration
  def change
    add_column :accounts, :number_of_friends, :integer
  end
end
