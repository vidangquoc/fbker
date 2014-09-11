class ChangeTypeForMessageOfSystemMessage2 < ActiveRecord::Migration
  def change
    change_column :system_messages, :message, :binary, :limit => 10.megabyte
  end
end
