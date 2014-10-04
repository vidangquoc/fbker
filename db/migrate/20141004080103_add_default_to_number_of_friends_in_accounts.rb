class AddDefaultToNumberOfFriendsInAccounts < ActiveRecord::Migration
  def change
    change_column :accounts, :number_of_friends, :integer, default: 0
  end
end
