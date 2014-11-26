class AddTargetToStories < ActiveRecord::Migration
  def change
    add_column :stories, :target_page_id, :integer
  end
end
