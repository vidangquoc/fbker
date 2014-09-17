class DropMessageAndErrorTraceFromWebSessions < ActiveRecord::Migration
  def change
    remove_column :web_sessions, :message
    remove_column :web_sessions, :error_trace
  end
end
