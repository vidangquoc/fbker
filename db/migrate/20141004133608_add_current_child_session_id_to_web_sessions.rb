class AddCurrentChildSessionIdToWebSessions < ActiveRecord::Migration
  def change
    add_column :web_sessions, :current_child_session_id, :integer
  end
end
