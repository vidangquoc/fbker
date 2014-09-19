class AddAccountIdToSystemMessages < ActiveRecord::Migration
  def change
    add_column :system_messages, :account_id, :integer
  end
end
