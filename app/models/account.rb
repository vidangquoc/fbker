class Account < ActiveRecord::Base
  
  has_many :facebook_friend_requests, dependent: :destroy
  
  has_many :web_sessions, dependent: :nullify
  
  has_many :system_messages, dependent: :nullify
  
  has_many :invitation_batches, dependent: :nullify
  
  has_many :posts, dependent: :destroy
  
  has_one :friend_request_quota_today, -> {where date: Date.today}, class_name: 'FriendRequestQuota'
  
  has_one :configuration, class_name: 'AccountConfiguration'
  
  before_update :update_friend_request_readiness_disabled_date
  
  def number_of_friend_requests_to_send_each_session
    [number_of_allowable_facebook_friend_requests, rand(friend_requests_number_per_session)].min
  end
    
  def update_fb_friend_requests_statistics
    
    self.pending_requests = facebook_friend_requests.pending.count
    
    self.ok_requests = facebook_friend_requests.ok.count
    
    self.requests_older_than_6_hours  = facebook_friend_requests.pending.older_than_hours(6).count
    self.requests_older_than_12_hours = facebook_friend_requests.pending.older_than_hours(12).count
    self.requests_older_than_24_hours = facebook_friend_requests.pending.older_than_hours(24).count
    self.requests_older_than_48_hours = facebook_friend_requests.pending.older_than_hours(48).count
    self.requests_total               = facebook_friend_requests.where(request_type: FacebookFriendRequest::TYPES[:outgoing]).count
    self.friends_per_100_requests     = requests_total == 0 ? 0 : (number_of_friends.to_i/requests_total.to_f).round(2)*100
        
    save
    
  end
  
  def is_facebook_account_invitable?(facebook_account_id)
    existed = FacebookFriendRequest.find_by(facebook_account_id: facebook_account_id, status: FacebookFriendRequest::STATUSES.slice(:pending,:confirmed,:accepted).values)
    if existed.nil?
      existed = facebook_friend_requests.find_by(facebook_account_id: facebook_account_id)
    end
    existed.nil?
  end
  
  def is_facebook_friend_requests_auto_cleanable
    (
      facebook_friend_requests_cleaned_at.nil? ||
      facebook_friend_requests_cleaned_at <= DateTime.now - friend_requests_min_auto_clean_minutes.minutes
    )
  end
  
  def friend_requests_min_auto_clean_minutes
    if configuration && configuration.friend_requests_min_auto_clean_minutes
      configuration.friend_requests_min_auto_clean_minutes
    else
      SystemConfiguration.friend_requests_min_auto_clean_minutes
    end
  end
    
  def update_facebook_friend_requests_cleaned_at
    update_attribute :facebook_friend_requests_cleaned_at, DateTime.now
  end    
      
  def can_post_story?
    Account.can_post_story(nil,[],id).to_a.any?  &&  !get_story_to_post.nil?
  end
  
  def suitable_for_friend_invitation_activities?
    ready_for_friend_request? && (is_facebook_friend_requests_available? || is_facebook_friend_requests_auto_cleanable)
  end
    
  def increase_friend_invitation_warnings
    update_attribute :friend_invitation_warnings, friend_invitation_warnings + 1
    update_attribute :new_friend_invitation_warnings, new_friend_invitation_warnings + 1
  end
  
  def populate_with_sample_data
    
    self.gender               = ['m','f'].sample
    self.first_name           = self.gender == 'm' ?  Constant::VN_MALE_NAMES.sample : Constant::VN_FEMALE_NAMES.sample
    self.last_name            = Constant::VN_FAMILY_NAMES.sample
    self.email                = create_email_base_name + '@' + Constant::EMAIL_DOMAINS.sample
    self.email_password       = random_a_password
    self.country              = 'VN'
    self.zipcode              = 70999
    self.birthday             = random_a_birthday    
    self.facebook_password    = random_a_password
    
  end  
  
  def choose_an_alternate_email_randomly
    choose_an_alternate_email
  end
  
  def email_base_name
    email.sub(/@.*$/,'') if !email.nil?
  end
  
  def email2_base_name
    email2.sub(/@.*$/,'') if !email2.nil?
  end
  
  def email_domain
    email.sub(/^.*@/, '') if !email.nil?
  end
  
  def email2_domain
    email2.sub(/^.*@/, '') if !email2.nil?
  end
  
  def email_type
    email_type_from_domain(email_domain)
  end
  
  def email2_type
    email_type_from_domain(email2_domain)
  end
  
  def move_to_database(target_account_id)
      
    account = Account.new
    account.attributes = attributes
    account.facebook_ready_for_polling = false
    account.id = target_account_id
    
    friend_requests = []
    
    facebook_friend_requests.each do |request|
      
      attributes = request.attributes
      attributes.delete("id")
      attributes.delete(:id)
      
      new_request = FacebookFriendRequest.new
      new_request.attributes = attributes
      new_request.account_id = target_account_id
      new_request.created_at = request.created_at
      friend_requests.push(new_request)
      
    end
    
    #switch_to_target_database
    target_database = Rails.env.development? ? 'real' : 'development'
    Account.establish_connection(target_database)
    FacebookFriendRequest.establish_connection(target_database)
    
    target_account = Account.find_by id: target_account_id
    
    if !target_account.nil?
      target_account.archive
      target_account.destroy
    end
    
    account.save
    FacebookFriendRequest.import friend_requests
    
    #switch_back_to_default_database
    Account.establish_connection("#{Rails.env}")
    FacebookFriendRequest.establish_connection("#{Rails.env}")
    
  end
  
  def archive
    ArchiveAccount.create email: email, data: to_json(:except => [:id])
  end
  
  def is_master?
    false
  end
  
  def new_friends_per_day
    
    time_point = facebook_registered_at.nil? ? created_at : facebook_registered_at
    
    days = (Date.today - time_point.to_date).to_i
    
    if days == 0
      number_of_friends
    else
      (number_of_friends/days).to_i
    end
    
  end
  
  def set_facebook_cookies(cookies)
    
    cookies = cookies.select{|cookie| cookie[:domain] =~ /facebook\.com$/ && !cookie[:expires].nil? }
    
    cookies.each do |cookie|
      cookie[:expires] = cookie[:expires].strftime('%Y-%m-%d %H:%M:%S %z')
    end
    
    update_attribute :facebook_cookies, ActiveSupport::JSON.encode(cookies)
    
  end
  
  def get_facebook_cookies
    
    return [] if facebook_cookies.nil?
    
    cookies = ActiveSupport::JSON.decode(facebook_cookies).map{ |cookie| cookie.symbolize_keys }
    
    cookies.each do |cookie|
      cookie[:expires] = DateTime.strptime(cookie[:expires], '%Y-%m-%d %H:%M:%S %z')
    end
    
  end
  
  def is_my_name?(full_name)
    !!( full_name =~ /#{first_name}/ && full_name =~/#{last_name}/ )
  end
  
  def facebook_account_ids_of_old_requests_for_cleaning(hours)
    
    old_facebook_account_ids = facebook_friend_requests.pending.older_than_hours(hours).map(&:facebook_account_id)
    exclued_old_facebook_account_ids = old_facebook_account_ids.sample( (old_facebook_account_ids.length*0.1).to_i )
    
    fresh_facebook_account_ids = facebook_friend_requests.pending.map(&:facebook_account_id) - old_facebook_account_ids
    included_fresh_facebook_account_ids = fresh_facebook_account_ids.sample( exclued_old_facebook_account_ids.length )
    
    (old_facebook_account_ids + included_fresh_facebook_account_ids - exclued_old_facebook_account_ids)
    .uniq
    .shuffle
    
  end
  
  def get_story_to_post
    
    sql = <<-SQL
    
      SELECT active_stories.* FROM
      
      (
        SELECT stories.* FROM stories
        WHERE stories.id NOT IN
        (
          SELECT stories.id FROM stories
          INNER JOIN posts ON stories.id = posts.story_id
          WHERE stories.active = '1' AND posts.account_id = #{id}
        )
        AND stories.active = '1'
        AND stories.posted_times < stories.expected_posted_times
        AND stories.target_page_id IS NULL
        ORDER BY stories.priority DESC
        LIMIT 20
      )
      
      AS active_stories
      
      ORDER BY priority DESC, RAND()
      
    SQL
    
    stories = Story.find_by_sql(sql)
    stories.length > 0 ? stories.first : nil
    
  end
  
  def friend_requests_max_hours
    if configuration && configuration.friend_requests_max_hours
      configuration.friend_requests_max_hours
    else
      SystemConfiguration.friend_requests_max_hours
    end
  end
  
  def friend_request_readiness_disabled_days
    (Time.now.to_date - friend_request_readiness_disabled_at.to_date).to_i if !friend_request_readiness_disabled_at.nil?
  end
  
  def facebook_friend_requests_sent_today
    facebook_friend_requests.where(['DATE(created_at) = ?', Date.today]).where(request_type: FacebookFriendRequest::TYPES[:outgoing]).count
  end
  
  def facebook_friend_requests_received_today
    facebook_friend_requests.where(['DATE(created_at) = ?', Date.today]).where(request_type: FacebookFriendRequest::TYPES[:incomming]).count
  end
    
  private
  
  def email_type_from_domain(domain)
    case domain
    when /gmail/ then :gmail
    when /hotmail/, /outlook/ then :hotmail
    when /yahoo/ then :yahoomail     
    else
      :unknown
    end
  end  
  
  def is_facebook_friend_requests_available?
    !reach_max_pending_requests && !reach_friend_request_quota_today
  end
  
  def number_of_allowable_facebook_friend_requests
    [
      rand(friend_requests_max_pending) - facebook_friend_requests.pending.count,
      number_of_friend_request_quota_today - facebook_friend_requests_sent_today
    ].min
  end
  
  def friend_requests_max_pending
    if configuration && configuration.friend_requests_max_pending then
      configuration.friend_requests_max_pending .. configuration.friend_requests_max_pending
    else
      SystemConfiguration.friend_requests_max_pending
    end
  end
  
  def number_of_friend_request_quota_today
    
    create_friend_request_quota_today(number_of_requests: rand(friend_request_quota_per_day)) if friend_request_quota_today.nil?
      
    friend_request_quota_today.number_of_requests
      
  end
  
  def friend_request_quota_per_day
    if friend_requests_restricted? then
      SystemConfiguration.friend_requests_quota_per_day_for_restricted_accounts
    elsif configuration && configuration.friend_requests_quota_per_day then
      configuration.friend_requests_quota_per_day .. configuration.friend_requests_quota_per_day
    elsif new_to_facebook?
      SystemConfiguration.friend_requests_quota_per_day_for_new_accounts
    else
      SystemConfiguration.friend_requests_quota_per_day
    end
  end
  
  def friend_requests_number_per_session
    if friend_requests_restricted? then
      SystemConfiguration.friend_requests_number_per_session_for_restricted_accounts
    elsif configuration && configuration.friend_requests_number_per_session then
      configuration.friend_requests_number_per_session .. configuration.friend_requests_number_per_session
    elsif new_to_facebook? then
      SystemConfiguration.friend_requests_number_per_session_for_new_accounts
    else
      SystemConfiguration.friend_requests_number_per_session
    end
  end  
  
  def facebook_friend_requests_left_for_today
    number_of_friend_request_quota_today - facebook_friend_requests_sent_today
  end
  
  def reach_max_pending_requests
    facebook_friend_requests.pending.count >= SystemConfiguration.friend_requests_max_pending.max
  end
  
  def reach_friend_request_quota_today
    facebook_friend_requests_sent_today >= number_of_friend_request_quota_today
  end
  
  def random_a_password
    ( ('A'..'Z').to_a.sample(3) + ('a'..'z').to_a.sample(3) + (0..9).to_a.sample(2) + ';.,[];.,[]'.scan(/./).sample(2)  ).shuffle.join()
  end
    
  def create_email_base_name
    
    original_name = (first_name + ['.', '_'].sample + last_name).downcase
    base_name = original_name
    
    i=1
    
    while ! Account.find_by(email_base_name: base_name, email_domain: self.email_domain).nil?
      base_name = original_name + i.to_s.rjust(3, '0')
      i += 1
    end
    
    base_name
    
  end
  
  def random_a_birthday
    Date.today - rand(31).days - (24 + rand(4)).years
  end
  
  def choose_an_alternate_email
    
    if !email_exist?
      
      alternate_email = 'dangquocvi@gmail.com'
      if Account.where(email_exist: true).count > 0    
        random_account = Account.find(Account.where(email_exist: true).pluck('id').sample)
        alternate_email = random_account.email_base_name + '@' + random_account.email_domain
      end
      update_attribute :alternate_email, alternate_email
      
    end
    
  end
  
  def update_friend_request_readiness_disabled_date
    if ready_for_friend_request_changed?
      if ready_for_friend_request?
        self.friend_requests_restricted = true
        self.new_friend_invitation_warnings = 0
      end
      self.friend_request_readiness_disabled_at = DateTime.now
    end
    if friend_requests_restricted_changed?
      if friend_requests_restricted
        self.friend_request_readiness_disabled_at = DateTime.now
      else
        self.friend_request_readiness_disabled_at = nil
      end
    end
  end
    
       
   
   
   
  class << self
  
    def most_idle(number_of_accounts = -1, excluded_account_ids = [])
  
      sql = <<-SQL
  
        SELECT accounts.*, IFNULL( web_sessions.stopped_at, DATE_SUB(NOW(), INTERVAL CEIL(RAND() * 100) YEAR ) ) as stopped_at
  
        FROM accounts
  
        LEFT JOIN
  
        (
          SELECT account_id, MAX(stopped_at) as stopped_at FROM web_sessions GROUP BY account_id
        )
        AS web_sessions
  
        ON accounts.id = web_sessions.account_id
  
        WHERE accounts.facebook_ready_for_polling = '1'              
  
          AND accounts.id NOT IN ( SELECT account_id FROM web_sessions WHERE status='running' AND account_id IS NOT NULL )
            
          HAVING DATE_ADD(stopped_at, INTERVAL #{SystemConfiguration.session_max_idle_minutes} MINUTE ) < '#{DateTime.now.getutc.to_formatted_s(:db)}'
  
        ORDER BY stopped_at
  
        #{number_of_accounts == -1 ? '' : "LIMIT #{number_of_accounts}"}
  
      SQL
      
      find_by_sql sql
        
    end
    
    def can_post_story(limit = nil, excluded_account_ids = [], account_id = nil)
      
      limit = limit || 15
      
      current_window = Post.get_current_posting_window
      
      return [] if current_window.nil? || !Story.any_valid_for_accounts?
      
      start_window   = today_time_in_hour(current_window.min)
      end_window     = today_time_in_hour(current_window.max)
      
      query = Account.limit(limit)
      .where(facebook_ready_for_polling: true)
      .where(['id NOT IN (SELECT account_id FROM posts WHERE created_at BETWEEN ? AND ?)', start_window, end_window])   
      
      query = query.where(id: account_id) if !account_id.nil?
      query = query.where(['id NOT IN (?)', excluded_account_ids]) if excluded_account_ids.any?
      
      query
           
    end
    
    def new_account_with_sample_data
      
      account = new
      account.populate_with_sample_data
      account
      
    end
    
    def total_friends
      where(facebook_ready_for_polling:true).sum(:number_of_friends)
    end
    
    def total_invitation_warnings
      where(facebook_ready_for_polling:true).sum(:friend_invitation_warnings)
    end
    
    def total_new_invitation_warnings
      where(facebook_ready_for_polling:true).sum(:new_friend_invitation_warnings)
    end
       
    def facebook_friend_requests_sent_today
      where(facebook_ready_for_polling:true).map{|a| a.facebook_friend_requests_sent_today}.sum
    end
    
    def facebook_friend_requests_received_today
      where(facebook_ready_for_polling:true).map{|a| a.facebook_friend_requests_received_today}.sum
    end
    
    private
       
    def today_time_in_hour(hour)
      now   = DateTime.now
      floor_hour =  hour.floor
      minutes    = ((hour - floor_hour)*60).round
      DateTime.new(now.year, now.month, now.day, floor_hour,minutes ,0,now.zone)
    end       
    
  end
  
end
