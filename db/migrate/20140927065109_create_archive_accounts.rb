class CreateArchiveAccounts < ActiveRecord::Migration
  def change
    create_table :archive_accounts do |t|
      t.string :email
      t.text :data

      t.timestamps
    end
  end
end
