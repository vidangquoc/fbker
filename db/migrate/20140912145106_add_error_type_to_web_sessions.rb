class AddErrorTypeToWebSessions < ActiveRecord::Migration
  def change
    add_column :web_sessions, :error_type, :string
    add_column :web_sessions, :message, :binary, :limit => 10.megabyte
    add_column :web_sessions, :error_trace, :binary, :limit => 10.megabyte
  end
end
