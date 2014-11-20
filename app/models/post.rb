class Post < ActiveRecord::Base
  belongs_to :account
  belongs_to :story
end

class << Post
  def is_posting_hour_now?
    SystemConfiguration.story_posting_hours.map(&:to_a).flatten.include? DateTime.now.hour
  end
end
