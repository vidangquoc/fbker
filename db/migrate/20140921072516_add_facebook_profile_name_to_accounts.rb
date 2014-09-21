class AddFacebookProfileNameToAccounts < ActiveRecord::Migration
  def change
    add_column :accounts, :facebook_profile_name, :string
  end
end
