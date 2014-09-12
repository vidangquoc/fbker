class AddPidToWebSessions < ActiveRecord::Migration
  def change
    add_column :web_sessions, :pid, :integer
  end
end
