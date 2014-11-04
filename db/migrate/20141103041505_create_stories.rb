class CreateStories < ActiveRecord::Migration
  def change
    create_table :stories do |t|
      t.string :title
      t.string :story_type
      t.string :purpose
      t.string :url
      t.integer :expected_posted_times, default: 0
      t.integer :posted_times, default: 0
      t.integer :priority, default: 0
      t.boolean :active, default: false
      t.datetime :created_at
    end
  end
end
