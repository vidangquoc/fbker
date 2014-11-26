class Story < ActiveRecord::Base
  
  mount_uploader :image, StoryImageUploader
  
  TYPES = {:url => 'URL', :image => 'Image', :facebook_post => 'Facebook Post'}
  
  PURPOSES = {:business => 'For Business', 'attract_likes' => 'Attract Likes'}
  
  COLORS = {
    red:    'Red',
    orange: 'Orange',
    yellow: 'Yellow',
    blue:   'Blue',
    green:  'Green',
    purple: 'Purple',
    white:  'White',
    black:  'Black',
    pink:   'Pink',
    gray:   'Gray',
    brown:  'Brown',
  }
  
  POSITIONS = {
    none:   'None',
    north:  'North',
    west:   'West',
    south:  'South',
    east:   'East',
    north_west: 'North West',
    north_east: 'North East',
    south_west: 'South West',
    south_east: 'South East',
    center: 'Center'
  }
  
  AD_POSITIONS = POSITIONS.merge({
    bottom: 'Bottom',
    bottom_west: 'Bottom West',
    bottom_east: 'Bottom East'
  })
  
  has_many :posts, dependent: :destroy
  
  belongs_to :facebook_page, foreign_key: :target_page_id
  
  validates :story_type, presence: true
  validates :url, presence: true, if: ->{image.blank?}
  validates :image, presence: true, if: ->{url.blank?}
  
  validates :ad_title_position, presence: true, if: ->{!ad_title.blank?}
  validates :ad_title_color, presence: true, if: ->{!ad_title.blank?}
  
  validates :title_position, presence: true, if: ->{!title.blank?}
  validates :title_color, presence: true, if: ->{!title.blank?}
  
  after_initialize :set_default
     
  def image_name
    image.url.to_s.gsub(/^.*\//,'') if !image.nil?
  end
  
  def image_thumb_url
    image.thumb.url
  end
  
  def image_facebook_url
    image.facebook.url.to_s + '?' + rand.to_s
  end
  
  def with_image_temp_path
    
    create_temp_images_dir
    
    tmp_image_path = Rails.root.join('tmp', 'images', create_image_tmp_name)
    
    file_path = SystemConfiguration.story_display_ad ? image.facebook_with_ad.current_path : image.facebook.current_path
    
    FileUtils.cp(file_path, tmp_image_path)
    
    yield(tmp_image_path)
    
    FileUtils.rm tmp_image_path
    
  end
  
  def record_post(account)
    account.update_last_posted_story_at
    posts.create(account_id: account.id)
    update_attribute :posted_times, posted_times + 1
    update_attribute :active, false if posted_times >= expected_posted_times
  end
  
  private
  
  def create_temp_images_dir
    FileUtils.mkdir_p( Rails.root.join 'tmp', 'images' )
  end
  
  def create_image_tmp_name
    ( ('A'..'Z').to_a.sample(2)+ 6.times.map{rand(0..9)} ).join + '.' + image.file.extension.downcase
  end
  
  def set_default
    self.ad_title               = SystemConfiguration.story_default_ad_title                if ad_title.blank?
    self.ad_title_position      = SystemConfiguration.story_default_ad_title_position       if ad_title_position.blank?
    self.ad_title_color         = SystemConfiguration.story_default_ad_title_color           if ad_title_color.blank?
    self.priority               = SystemConfiguration.story_default_priority                if priority.blank? || priority == 0
    self.expected_posted_times  = SystemConfiguration.story_default_expected_posted_times   if expected_posted_times.blank? || expected_posted_times == 0
    self.active                 = SystemConfiguration.story_default_active_status           if active.blank?
  end
  
end
