class SystemConfiguration < ActiveRecord::Base
  
  class << self
    
    def browser
      read(:browser, :symbol, 'chrome')
    end
    
    def friend_requests_disabled
      read(:friend_requests_disabled, :string, 0)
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
      read(:friend_requests_max_pending, :range, '60..80')
    end
    
    def sessions_lifetime_minutes
      read(:sessions_lifetime_minutes, :range, '5..35')
    end
    
    def friend_requests_number_per_session
      read(:friend_requests_number_per_session, :range, '20..30')
    end
    
    def friend_requests_number_per_session_for_new_accounts
      read(:friend_requests_number_per_session_for_new_accounts, :range, '8..12')
    end
    
    def friend_requests_min_auto_clean_minutes 
      read(:friend_requests_min_auto_clean_minutes , :integer, 120)
    end
    
    #def number_of_requests_for_auto_clean
    #  read(:number_of_requests_for_auto_clean, :range, '30..40')
    #end
    
    def friend_requests_quota_per_day
      read(:friend_requests_quota_per_day, :range, '45..55')
    end
    
    def friend_requests_quota_per_day_for_new_accounts
      read(:friend_requests_quota_per_day_for_new_accounts, :range, '15..25')
    end
    
    def friend_requests_max_hours
      read(:friend_requests_max_hours, :integer, 24)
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
    
    def story_post_interval_minutes
      read(:story_post_interval_minutes, :integer, 120)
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
   
    private
    
    def write(key, value)
      config = find_or_initialize_by(key: key.to_s)
      config.value = value
      config.save
    end
    
    def read(key, datatype = :string, default = nil)
      
      value = default
      
      config = find_by(key: key.to_s)
      
      if config.nil?
        write key, default
      else
        value = config.value
      end
      
      case datatype
      when :string  then String(value)
      when :integer then Integer(value)
      when :range   then eval(value)
      when :symbol  then value.to_sym
      when :boolean then (value == '1' || value == true ? true : false)
      else
        raise ArgumentError, "unknown data type #{datatype.inspect}"
      end
      
    end
    
  end
  
end
