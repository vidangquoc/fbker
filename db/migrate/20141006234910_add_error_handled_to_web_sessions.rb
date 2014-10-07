class AddErrorHandledToWebSessions < ActiveRecord::Migration
  def change
    add_column :web_sessions, :error_handled, :boolean
  end
end
