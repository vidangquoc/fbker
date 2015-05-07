class UnhandledErrorMessage < ActiveRecord::Base
  
  before_save :remove_special_chars
  
  private
  
  def remove_special_chars
    self.message = self.class.remove_special_chars(message).strip
  end
    
end
  
class << UnhandledErrorMessage
  
  def not_exists?(message)
    ! where(['message like ?', "%#{remove_special_chars(message).strip}%"]).exists?
  end
  
  def remove_special_chars(message)
    message.gsub(/[#\[\]\*\=\/\\"'\n]+/,' ')
  end
  
end
