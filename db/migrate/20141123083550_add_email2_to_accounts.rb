class AddEmail2ToAccounts < ActiveRecord::Migration
  def change
    add_column :accounts, :email2, :string
    add_column :accounts, :email2_password, :string
    add_column :accounts, :email2_exist, :boolean
  end
end
