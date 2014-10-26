class InvitationBatch < ActiveRecord::Base
  
  scope :today_batches, ->{where created_date: Date.today}
  
  belongs_to :account
  
  def after_initialize
    self.created_date = Date.today if new_record?
  end
  
end
