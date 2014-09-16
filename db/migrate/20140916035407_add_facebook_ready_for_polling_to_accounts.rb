class AddFacebookReadyForPollingToAccounts < ActiveRecord::Migration
  def change
    add_column :accounts, :facebook_ready_for_polling, :boolean, default: false
  end
end
