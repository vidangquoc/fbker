class CreateFailScenarios < ActiveRecord::Migration
  def change
    create_table :fail_scenarios do |t|
      t.integer :account_id
      t.string :error_type
      t.string :message
      t.datetime :created_at
    end
  end
end
