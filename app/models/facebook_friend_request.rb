class FacebookFriendRequest < ActiveRecord::Base
  
  belongs_to :account
  
  REQUEST_MAX_HOURS = 24
  
  scope :with_facebook_account_id_in, ->(ids){ where(facebook_account_id: ids) }
  
  scope :with_facebook_account_id_not_in, ->(ids){ where(['facebook_account_id NOT IN (?)', ids]) }
  
  scope :overdue, ->{ where(['created_at <= ?', DateTime.now - REQUEST_MAX_HOURS.hours]) }
  
  scope :not_overdue, ->{ where(['created_at > ?', DateTime.now - REQUEST_MAX_HOURS.hours]) }
  
  scope :not_confirmed, ->{ where ['status <> "confirmed"'] }
  
  scope :pending, ->{ where ['status = "pending"'] }
  
  scope :ok, ->{where status: ['confirmed', 'accepted']}

  def <=>(other)
    self.number_of_mutual_friends <=> other.number_of_mutual_friends
  end

  def has_a_good_vietnamese_name?
    has_a_vietnamese_name? && name_not_blacklisted?
  end
  
  def is_invitable?
    is_vietnamese? && has_mutual_friends?
  end

  private
  
  def is_vietnamese?
    has_a_good_vietnamese_name? || works_at_vietname?
  end

  def has_mutual_friends?
    self.number_of_mutual_friends > 0
  end
  
  def works_at_vietname?
    (self.works_at != '' && language_detector.detect(self.works_at) == 'vi' )
  end
  
  def has_a_vietnamese_name?

    language_detector.detect(self.name) == 'vi' ||

    ( self.name.split(/\s+/).map(&:strip) & ( Constant::VN_ALL_FAMILY_NAMES | Constant::VN_ALL_NAMES ) ).any?

  end
  
  def name_not_blacklisted?
    ! Constant::VN_BLACK_LIST.any?{|phase| self.name.include?(phase) }
  end

  def language_detector
    FacebookFriendRequest::Language_detector ||= LanguageDetector.new
    FacebookFriendRequest::Language_detector
  end
  
end
