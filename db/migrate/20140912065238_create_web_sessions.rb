class CreateWebSessions < ActiveRecord::Migration
  def change
    create_table :web_sessions do |t|
      t.integer :account_id
      t.string :session_type
      t.boolean :stopped, default: false
      t.string :status, default: 'running'
      t.datetime :created_at
      t.datetime :stopped_at
    end
  end
end
