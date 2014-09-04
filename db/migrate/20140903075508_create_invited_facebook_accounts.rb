class CreateInvitedFacebookAccounts < ActiveRecord::Migration
  def change
    create_table :invited_facebook_accounts do |t|
      t.string :facebook_account_id
      t.integer :account_id
      t.datetime :created_at
    end
    add_index :invited_facebook_accounts, :facebook_account_id
  end
end
