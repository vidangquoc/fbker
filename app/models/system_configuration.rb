class SystemConfiguration < ActiveRecord::Base
  
  class << self
    
    def browser
      read(:browser, :symbol, 'chrome')
    end
    
    def facebook_adding_friends_disabled
      read(:facebook_adding_friends_disabled, :string, 0)
    end
    
    def facebook_adding_friends_disabled=(value)
      write :facebook_adding_friends_disabled, value
    end
    
    def session_max_idle_minutes
      read(:max_idle_minutes, :integer, 30)
    end
    
    def max_concurent_sessions
      read(:max_concurent_sessions, :integer, 2)
    end
    
    def max_pending_fb_friend_requests
      read(:max_pending_fb_friend_requests, :range, '60..80')
    end
    
    def session_lifetime_minutes
      read(:session_lifetime_minutes, :range, '5..35')
    end
    
    def number_of_fb_friend_requests_per_session
      read(:number_of_fb_friend_requests_per_session, :range, '20..30')
    end
    
    def number_of_fb_friend_requests_per_session_for_new_account
      read(:number_of_fb_friend_requests_per_session_for_new_account, :range, '8..12')
    end
    
    def facebook_friend_requests_min_auto_clean_minutes
      read(:facebook_friend_requests_min_auto_clean_minutes, :integer, 120)
    end
    
    #def number_of_requests_for_auto_clean
    #  read(:number_of_requests_for_auto_clean, :range, '30..40')
    #end
    
    def friend_request_quota_per_day
      read(:friend_request_quota_per_day, :range, '45..55')
    end
    
    def friend_request_quota_per_day_for_new_account
      read(:friend_request_quota_per_day_for_new_account, :range, '15..25')
    end
    
    def facebook_friend_requests_max_hours
      read(:facebook_friend_requests_max_hours, :integer, 24)
    end      
    
    def max_concurrent_canceling_friend_requests_sessions
      read(:max_concurrent_canceling_friend_requests_sessions, :integer, 2)
    end
    
    def max_concurrent_adding_friend_requests_sessions
      read(:max_concurrent_adding_friend_requests_sessions, :integer, 2)
    end
    
    def max_concurrent_internet_loading_sessions
      read(:max_concurrent_internet_loading_sessions, :integer, 1)
    end
    
    def post_story_interval_minutes
      read(:post_story_interval_minutes, :integer, 120)
    end
    
    def story_ad_title_font_size
      read(:story_ad_title_font_size, :integer, 13)
    end
    
    def default_story_ad_title
      read(:default_story_ad_title, :string, 'thugianxiu.com - giúp bạn thư giãn')
    end
    
    def default_story_ad_title_position
      read(:default_story_ad_title_position, :string, 'bottom_west')
    end
    
    def default_story_ad_title_color
      read(:default_story_ad_title_color, :string, 'purple')
    end
    
    def default_story_expected_posted_times
      read(:default_story_expected_posted_times, :integer, 1000)
    end
    
    def default_story_priority
      read(:default_story_priority, :integer, 2)
    end
    
    def default_story_active_status
      read(:default_story_active_status, :boolean, true)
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
