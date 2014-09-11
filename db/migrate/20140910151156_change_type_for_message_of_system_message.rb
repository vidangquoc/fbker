class ChangeTypeForMessageOfSystemMessage < ActiveRecord::Migration
  def change
    change_column :system_messages, :message, :text
  end
end
