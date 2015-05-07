class CreateUnhandledErrorMessages < ActiveRecord::Migration
  def change
    create_table :unhandled_error_messages do |t|
      t.string :message

      t.timestamps
    end
  end
end
