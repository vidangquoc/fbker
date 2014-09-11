class AddStatusToInvitedFacebookAccounts < ActiveRecord::Migration
  def change
    add_column :invited_facebook_accounts, :status, :string, default: 'pending'
  end
end
