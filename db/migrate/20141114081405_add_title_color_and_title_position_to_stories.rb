class AddTitleColorAndTitlePositionToStories < ActiveRecord::Migration
  def change
    add_column :stories, :title_color, :string
    add_column :stories, :title_position, :string
  end
end
