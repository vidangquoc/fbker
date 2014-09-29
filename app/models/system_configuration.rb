class SystemConfiguration < ActiveRecord::Base
  
  class << self
    
    def read(key, default = nil)
      config = find_by(key: key.to_s)
      if config.nil?
        write key, default
        default
      else
        config.value
      end
    end
    
    def write(key, value)
      config = find_or_initialize_by(key: key.to_s)
      config.value = value
      config.save
    end
    
  end
  
end
