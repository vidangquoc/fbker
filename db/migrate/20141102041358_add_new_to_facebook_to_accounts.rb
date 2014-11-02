class AddNewToFacebookToAccounts < ActiveRecord::Migration
  def change
    add_column :accounts, :new_to_facebook, :boolean, default: false
  end
end
