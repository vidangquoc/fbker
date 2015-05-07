class UnhandledErrorMessage < ActiveRecord::Base
  def self.not_exists?(message)
    ! where(['message like ?', "%#{message}%"]).exists?
  end
end
