class AddLifetimeMinutesToWebSessions < ActiveRecord::Migration
  def change
    add_column :web_sessions, :lifetime_minutes, :integer
  end
end
