class RemoveEmailBaseNameFromAccounts < ActiveRecord::Migration
  def change
    remove_column :accounts, :email_base_name
    remove_column :accounts, :email_domain
  end
end
