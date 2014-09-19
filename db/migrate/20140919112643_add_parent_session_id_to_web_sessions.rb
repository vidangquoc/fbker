class AddParentSessionIdToWebSessions < ActiveRecord::Migration
  def change
    add_column :web_sessions, :parent_session_id, :integer
  end
end
