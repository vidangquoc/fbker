class AddIdStringToStories < ActiveRecord::Migration
  def change
    add_column :stories, :id_string, :string
  end
end
