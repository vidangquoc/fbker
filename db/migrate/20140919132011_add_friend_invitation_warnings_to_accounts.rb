class AddFriendInvitationWarningsToAccounts < ActiveRecord::Migration
  def change
    add_column :accounts, :friend_invitation_warnings, :integer, default: 0
    add_column :accounts, :friend_suggestion_dialogs, :integer, default: 0
  end
end
