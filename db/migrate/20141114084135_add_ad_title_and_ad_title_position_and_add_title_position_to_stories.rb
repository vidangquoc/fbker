class AddAdTitleAndAdTitlePositionAndAddTitlePositionToStories < ActiveRecord::Migration
  def change
    add_column :stories, :ad_title, :string
    add_column :stories, :ad_title_position, :string
    add_column :stories, :ad_title_color, :string
  end
end
