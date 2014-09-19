class AddOkRequestsToAccounts < ActiveRecord::Migration
  def change
    add_column :accounts, :ok_requests, :integer, default: 0
    add_column :accounts, :pending_requests, :integer, default: 0
  end
end
