class CreateSystemConfigurations < ActiveRecord::Migration
  def change
    create_table :system_configurations do |t|
      t.string :key
      t.string :value
    end
    add_index :system_configurations, :key, unique: true
  end
end
