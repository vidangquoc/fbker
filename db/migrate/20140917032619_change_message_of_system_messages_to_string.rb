class ChangeMessageOfSystemMessagesToString < ActiveRecord::Migration
  def change
    change_column :system_messages, :message, :string
  end
end
