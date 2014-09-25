class Log
  
  class << self
    
    def method_missing(method_name, *args, &block)
      
      singleton_class.class_eval do
           
        define_method method_name do |message, dir = ''|
          
          if dir != '' && ! Dir.exists?( Rails.root.join('log', dir) )
            Dir.mkdir Rails.root.join('log', dir)
          end
          
          File.open(Rails.root.join('log', dir, "#{method_name}.log"), 'a') do |file|
            file.puts("#{Time.now.to_s(:db)} #{message}")
          end
          
        end
        
      end
      
      send method_name, *args
      
    end
    
    private
    
    def singleton_class
      class << self; self; end
    end
    
  end
  
end  
