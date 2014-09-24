class SystemConfiguration < ActiveRecord::Base
  
  class << self
    
    def read(key)
      find_by(key: key.to_s).value rescue nil
    end
    
    def write(key, value)
      config = find_or_initialize_by(key: key.to_s)
      config.value = value
      config.save
    end
    
  end
  
end
