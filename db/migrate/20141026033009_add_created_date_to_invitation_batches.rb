class AddCreatedDateToInvitationBatches < ActiveRecord::Migration
  def change
    add_column :invitation_batches, :created_date, :date
    add_index :invitation_batches, [:account_id, :created_date]
  end
end
