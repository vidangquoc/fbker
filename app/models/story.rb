class Story < ActiveRecord::Base
  
  mount_uploader :image, StoryImageUploader
  
  TYPES = {:url => 'URL', :image => 'Image', :facebook_post => 'Facebook Post'}
  
  PURPOSES = {:business => 'For Business', 'attract_likes' => 'Attract Likes'}
  
  COLORS = {white: 'White', black: 'Black', purple: 'Purple'}
  
  POSITIONS = {north: 'North', west: 'West', south: 'South', east: 'East', northwest: 'NorthWest', southwest: 'Southwest' ,northeast: 'Northeast', southeast: 'Southeast'}
  
  has_many :posts, dependent: :destroy
  
  validates :story_type, presence: true
  validates :url, presence: true, if: ->{image.blank?}
  validates :image, presence: true, if: ->{url.blank?}
  
  def image_name
    image.url.to_s.gsub(/^.*\//,'') if !image.nil?
  end
  
  def image_thumb_url
    image.thumb.url
  end
  
  def with_image_temp_path
    
    create_temp_images_dir
    
    tmp_image_path = Rails.root.join('tmp', 'images', create_image_tmp_name)
    
    FileUtils.cp(image.facebook.current_path, tmp_image_path)
    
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
  
end
