class CreateAccountConfigurations < ActiveRecord::Migration
  def change
    create_table :account_configurations do |t|
      t.integer :account_id
      t.integer :friend_requests_quota_per_day
      t.integer :friend_requests_max_pending
      t.integer :friend_requests_max_hours
      t.integer :friend_requests_min_auto_clean_minutes
      t.integer :friend_requests_number_per_session
    end
  end
end
