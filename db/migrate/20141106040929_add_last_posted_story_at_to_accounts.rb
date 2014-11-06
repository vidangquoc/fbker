class AddLastPostedStoryAtToAccounts < ActiveRecord::Migration
  def change
    add_column :accounts, :last_posted_story_at, :datetime
  end
end
