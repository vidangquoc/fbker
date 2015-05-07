class AddErrorMessageToWebSessions < ActiveRecord::Migration
  def change
    add_column :web_sessions, :error_message, :string
  end
end
