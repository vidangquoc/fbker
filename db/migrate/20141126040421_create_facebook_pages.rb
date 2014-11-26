class CreateFacebookPages < ActiveRecord::Migration
  def change
    create_table :facebook_pages do |t|
      t.string :facebook_id
      t.string :page_name

      t.timestamps
    end
  end
end
