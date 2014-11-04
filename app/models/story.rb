class Story < ActiveRecord::Base
  
  TYPES = {:url => 'URL', :image => 'Image'}
  
  PURPOSES = {:business => 'For Business', 'attract_likes' => 'Attract Likes'}
  
  has_many :posts, dependent: :destroy
  
end
