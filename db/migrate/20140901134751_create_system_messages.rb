class CreateSystemMessages < ActiveRecord::Migration
  def change
    create_table :system_messages do |t|
      t.string :message_type
      t.string :message

      t.datetime :created_at
    end
  end
end
