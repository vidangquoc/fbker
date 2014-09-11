class Account < ActiveRecord::Base
  
  has_many :facebook_friend_requests
  
  MAX_PENDING_FB_FRIEND_REQUESTS = 80  
  
  VN_FAMILY_NAMES = [
    'Nguyen',
    'Pham',
    'Le',    
    'Tran',
    'Hoang',
    'Phan',
    'Vu',
    'Vo',
    'Dang',
    'Bui',    
    'Do',
    'Ho',
    'Ngo',
    'Trinh',
    'Duong',
    'Ly',
    'Cao',
    'Luong',
    'Doan',
    'Truong'
  ]
  
  VN_FEMALE_NAMES = [
    'An',
    'Anh',
    'Binh',
    'Cuc',
    'Cam',
    'Chi',
    'Chau',
    'Duyen',
    'Dao',
    'Hong',
    'Ha',
    'Han',
    'Hanh',
    'Huong',
    'Hue',
    'Hoa',
    'Kim',
    'Khanh',
    'Kieu',
    'Lan',
    'Loan',
    'Luu',    
    'Mai',
    'Nuong',
    'Na',
    'Ngoc',
    'Nga',
    'Ngan',
    'Giang',
    'Oanh',
    'Phuong',
    'Suong',
    'Tu',
    'Tam',
    'Tien',
    'Tuyen',
    'Thu',    
    'Thanh',
    'Thuong',
    'Vien',
    'Van',
    'Vi',
    'Yen'
  ]
  
  VN_MALE_NAMES = [
    'An',
    'Anh',
    'Binh',
    'Bang',
    'Ban',
    'Bao',
    'Buu',
    'Bon',
    'Chanh',
    'Chinh',
    'Cong',
    'Chau',
    'Chuyen',
    'Chan',
    'Dat',
    'Danh',
    'Duan',
    'Duc',
    'Dan',
    'Dinh',
    'Giang',
    'Hoang',
    'Hung',
    'Ha',
    'Hieu',
    'Khanh',
    'Khuong',
    'Kham',
    'Lam',
    'Luu',
    'Linh',
    'Lanh',
    'Manh',
    'Man',
    'Mao',
    'Mung',
    'Nam',
    'Phuong',
    'Phi',
    'Phong',
    'Phung',    
    'Sang',
    'Sung',
    'Sam',
    'Tan',
    'Tai',
    'Tuong',
    'Tam',
    'Viet',
    'Vinh',
    'Vi',
    'Vien'
  ]
  
  EMAIL_DOMAINS = ['outlook.com', 'hotmail.com']
  
  COUNTRIES = {
    'VN' => 'Vietnam'
  }
  
  def pending_facebook_friend_requests
    facebook_friend_requests.pending
  end
  
  def number_of_allowable_facebook_friend_requests
    MAX_PENDING_FB_FRIEND_REQUESTS - pending_facebook_friend_requests.count
  end
  
  def number_of_friend_requests_to_send_each_session
    avaiable_number = number_of_allowable_facebook_friend_requests
    random_number = rand(3..7)
    if avaiable_number <= random_number
      avaiable_number
    else
      random_number
    end    
   
  end
  
  def check_if_max_pending_fb_friend_requests_reached
    if number_of_allowable_facebook_friend_requests == 0
      update_attribute :reach_max_pending_fb_friend_requests, true
      #TODO: send notification email
    else
      update_attribute :reach_max_pending_fb_friend_requests, false
    end
  end
  
  def email
    email_base_name + '@' + email_domain
  end
  
  def self.new_account_with_sample_data
    
    account = new
    account.populate_with_sample_data
    account
    
  end
  
  def populate_with_sample_data
    
    self.gender = ['m','f'].sample
    self.first_name = self.gender == 'm' ?  VN_MALE_NAMES.sample : VN_FEMALE_NAMES.sample
    self.last_name = VN_FAMILY_NAMES.sample
    self.email_domain = EMAIL_DOMAINS.sample
    self.email_base_name = create_email_base_name
    self.email_password = random_a_password
    self.country = 'VN'
    self.zipcode = 70999
    self.birthday = random_a_birthday    
    self.facebook_password = random_a_password
    
  end  
  
  def choose_an_alternate_email_randomly
    choose_an_alternate_email
  end
  
  def start_registering_email
    File.write registering_email_file_path, 'w'
  end
  
  def stop_registering_email
    File.delete registering_email_file_path if File.exists? registering_email_file_path
  end
  
  def is_email_being_registered?
    File.exists? registering_email_file_path
  end
  
  def start_registering_facebook
    File.write registering_facebook_file_path, 'w'
  end
  
  def stop_registering_facebook
    File.delete registering_facebook_file_path if File.exists? registering_facebook_file_path
  end
  
  def is_facebook_being_registered?
    File.exists? registering_facebook_file_path
  end
  
  
  def start_login_facebook
    File.write login_facebook_file_path, 'w'
  end
  
  def stop_login_facebook
    File.delete login_facebook_file_path if File.exists? login_facebook_file_path
  end
  
  def is_facebook_being_logged?
    File.exists? login_facebook_file_path
  end
  
  def start_login_hotmail
    File.write login_hotmail_file_path, 'w'
  end
  
  def stop_login_hotmail
    File.delete login_hotmail_file_path if File.exists? login_hotmail_file_path
  end
  
  def is_hotmail_being_logged?
    File.exists? login_hotmail_file_path
  end
  
  private
  
  def registering_email_file_path
    Rails.root.join 'tmp', "registering_email_for_account_#{id}"
  end
  
  def registering_facebook_file_path
    Rails.root.join 'tmp', "registering_facebook_for_account_#{id}"
  end
  
  def login_facebook_file_path
    Rails.root.join 'tmp', "logging_in_facebook_for_account_#{id}"
  end
  
  def login_hotmail_file_path
    Rails.root.join 'tmp', "logging_in_hotmail_for_account_#{id}"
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
    Date.today - rand(31).days - (18 + rand(10)).years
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
  
end
