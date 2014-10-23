class FacebookFriendRequest < ActiveRecord::Base
  
  STATUSES = {
    pending:    0,
    confirmed:  1,
    canceled:   2,
    accepted:   3,
    rejected:   4
  }
  
  STATUSES_TEXT = {
    0 => 'pending',
    1 => 'confirmed',
    2 => 'canceled',
    3 => 'accepted',
    4 => 'rejected'
  }
  
  TYPES = {
    outgoing: 0,
    incomming: 1
  }
  
  TYPES_TEXT = {
    0 => 'outgoing',
    1 => 'incomming'
  }
  
  belongs_to :account
  
  scope :with_facebook_account_id_in, ->(ids){ where(facebook_account_id: ids) }
  
  scope :with_facebook_account_id_not_in, ->(ids){ where(['facebook_account_id NOT IN (?)', ids]) if ids.any? }
  
  scope :older_than_hours, ->(hours){ where(['created_at <= ?', DateTime.now - hours.hours]) }
  
  scope :not_confirmed, ->{ where ["status <> #{STATUSES[:confirmed]}"] }
  
  scope :pending, ->{ where ["status = #{STATUSES[:pending]}"] }
  
  scope :ok, ->{where status: [ STATUSES[:confirmed], STATUSES[:accepted] ]}

  def <=>(other)
    self.number_of_mutual_friends <=> other.number_of_mutual_friends
  end

  def has_a_good_vietnamese_name?
    has_a_vietnamese_name? && name_not_blacklisted?
  end
  
  def is_invitable?
    (has_a_vietnamese_name? || works_at_vietname?) && name_not_blacklisted? && has_mutual_friends?
  end

  private
   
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
