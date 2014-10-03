class AddRequestsOtherThan6HoursToAccounts < ActiveRecord::Migration
  def change
    add_column :accounts, :requests_older_than_6_hours, :integer, default: 0
    add_column :accounts, :requests_older_than_12_hours, :integer, default: 0
    add_column :accounts, :requests_older_than_24_hours, :integer, default: 0
    rename_column :accounts, :overdue_requests, :requests_older_than_48_hours
  end
end
