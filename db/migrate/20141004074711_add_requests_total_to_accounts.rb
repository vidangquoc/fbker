class AddRequestsTotalToAccounts < ActiveRecord::Migration
  def change
    add_column :accounts, :requests_total, :integer, default: 0
    add_column :accounts, :friends_per_100_requests, :integer, default: 0
  end
end
