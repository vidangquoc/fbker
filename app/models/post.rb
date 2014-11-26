class Post < ActiveRecord::Base
  belongs_to :account
  belongs_to :story
end

class << Post
  
  def is_posting_hour_now?
    SystemConfiguration.story_posting_hours.any?{|range| range.include?(DateTime.now.hour + DateTime.now.minute/60.0) }
  end
  
  def get_current_posting_window
    SystemConfiguration.story_posting_hours.select{|window| window.include?(DateTime.now.hour)}.first
  end
  
end
