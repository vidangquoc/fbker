class AddOverdueRequestsToAccounts < ActiveRecord::Migration
  def change
    add_column :accounts, :overdue_requests, :integer, default: 0
  end
end
