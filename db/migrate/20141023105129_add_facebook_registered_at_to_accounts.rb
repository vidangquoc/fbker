class AddFacebookRegisteredAtToAccounts < ActiveRecord::Migration
  def change
    add_column :accounts, :facebook_registered_at, :datetime
  end
end
