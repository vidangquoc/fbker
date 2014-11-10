class AddNewFriendInvitationWarningsToAccounts < ActiveRecord::Migration
  def change
    add_column :accounts, :new_friend_invitation_warnings, :integer, default: 0
  end
end
