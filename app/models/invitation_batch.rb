class InvitationBatch < ActiveRecord::Base
  
  scope :today_batches, ->{where created_date: Date.today}
  
  belongs_to :account
   
end
