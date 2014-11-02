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
      read(:number_of_fb_friend_requests_per_session, :range, '8..12')
    end
    
    def number_of_fb_friend_requests_per_session_for_new_account
      read(:number_of_fb_friend_requests_per_session_for_new_account, :range, '8..12')
    end
    
    def facebook_friend_requests_min_auto_clean_minutes
      read(:facebook_friend_requests_min_auto_clean_minutes, :integer, 120)
    end
    
    def number_of_requests_for_auto_clean
      read(:number_of_requests_for_auto_clean, :range, '30..40')
    end
    
    def max_facebook_friend_requests_per_day
      read(:max_facebook_friend_requests_per_day, :integer, 50)
    end
    
    def max_facebook_friend_requests_per_day_for_new_account
      read(:max_facebook_friend_requests_per_day_for_new_account, :integer, 25)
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
    #def min_number_of_overdue_requests_for_auto_clean
    #  read(:min_number_of_overdue_requests_for_auto_clean, :integer, 20)
    #end
    
    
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
      else
        raise ArgumentError, "unknown data type #{datatype.inspect}"
      end
      
    end
    
  end
  
end
