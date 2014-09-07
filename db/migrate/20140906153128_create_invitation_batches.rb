class CreateInvitationBatches < ActiveRecord::Migration
  def change
    create_table :invitation_batches do |t|
      t.integer :account_id
      t.integer :invited_people
      t.datetime :created_at
    end
  end
end
