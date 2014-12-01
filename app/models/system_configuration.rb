class SystemConfiguration < ActiveRecord::Base
end

class << SystemConfiguration
  
  def browser
    read(:browser, :symbol, :chrome)
  end
  
  def friend_requests_disabled
    read(:friend_requests_disabled, :boolean, false)
  end
  
  def friend_requests_disabled=(value)
    write :friend_requests_disabled, value
  end
  
  def session_max_idle_minutes
    read(:max_idle_minutes, :integer, 30)
  end
  
  def sessions_max_concurent
    read(:sessions_max_concurent, :integer, 2)
  end
  
  def friend_requests_max_pending
    read(:friend_requests_max_pending, :range, 60..80)
  end
  
  def sessions_lifetime_minutes
    read(:sessions_lifetime_minutes, :range, 5..35)
  end
  
  def friend_requests_number_per_session
    read(:friend_requests_number_per_session, :range, 20..30)
  end
  
  def friend_requests_number_per_session_for_new_accounts
    read(:friend_requests_number_per_session_for_new_accounts, :range, 8..12)
  end
  
  def friend_requests_number_per_session_for_restricted_accounts
    read(:friend_requests_number_per_session_for_restricted_accounts, :range, 2..3)
  end
  
  def friend_requests_min_auto_clean_minutes 
    read(:friend_requests_min_auto_clean_minutes , :integer, 120)
  end
  
  def friend_requests_quota_per_day
    read(:friend_requests_quota_per_day, :range, 45..55)
  end
  
  def friend_requests_quota_per_day_for_new_accounts
    read(:friend_requests_quota_per_day_for_new_accounts, :range, 15..25)
  end
  
  def friend_requests_quota_per_day_for_restricted_accounts
    read(:friend_requests_quota_per_day_for_restricted_accounts, :range, 9..11)
  end
  
  def friend_requests_max_hours
    read(:friend_requests_max_hours, :integer, 24)
  end
  
  def friend_requests_wait_time
    read(:friend_requests_wait_time, :range, 3..7)
  end
  
  def friend_requests_total_tracking_minutes
    read(:friend_requests_total_tracking_minutes, :integer, 30)
  end
  
  def sessions_max_concurrent_for_canceling_friend_requests
    read(:sessions_max_concurrent_for_canceling_friend_requests, :integer, 2)
  end
  
  def sessions_max_concurrent_for_adding_friend_requests
    read(:sessions_max_concurrent_for_adding_friend_requests, :integer, 2)
  end
  
  def sessions_max_concurrent_for_internet_loading
    read(:sessions_max_concurrent_for_internet_loading, :integer, 1)
  end
    
  def story_ad_title_font_size
    read(:story_ad_title_font_size, :integer, 13)
  end
  
  def story_default_ad_title
    read(:story_default_ad_title, :string, 'thugianxiu.com - giúp bạn thư giãn')
  end
  
  def story_default_ad_title_position
    read(:story_default_ad_title_position, :string, 'bottom_west')
  end
  
  def story_default_ad_title_color 
    read(:story_default_ad_title_color , :string, 'purple')
  end
  
  def story_default_expected_posted_times
    read(:story_default_expected_posted_times, :integer, 1000)
  end
  
  def story_default_priority
    read(:story_default_priority, :integer, 2)
  end
  
  def story_default_active_status
    read(:story_default_active_status, :boolean, true)
  end
  
  def story_display_ad
    read(:story_display_ad, :boolean, true)
  end
  
  def story_posting_hours
    read(:story_posting_hours, :object, [(10..11), (15..16), (21..22)])
  end
 
  private
  
  def write(key, value)
    config = find_or_initialize_by(key: key.to_s)
    config.value = value.to_s
    config.save
  end
  
  def read(key, datatype = :string, default = nil)
    
    value = default
    
    config = find_by(key: key.to_s)
    
    if config.nil?
      write key, default
    else
      value = case datatype
      when :string  then config.value
      else
        eval(config.value)
      end
    end
    
    value
    
  end
    
end
