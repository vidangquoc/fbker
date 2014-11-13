# encoding: utf-8

class StoryImageUploader < CarrierWave::Uploader::Base

  # Include RMagick or MiniMagick support:
  include CarrierWave::RMagick
  #include CarrierWave::MiniMagick

  # Choose what kind of storage to use for this uploader:
  storage :file
  # storage :fog

  # Override the directory where uploaded files will be stored.
  # This is a sensible default for uploaders that are meant to be mounted:
  def store_dir
    "uploads/#{model.class.to_s.underscore}/#{mounted_as}/#{model.id}"
  end

  # Provide a default URL as a default if there hasn't been a file uploaded:
  # def default_url
  #   # For Rails 3.1+ asset pipeline compatibility:
  #   # ActionController::Base.helpers.asset_path("fallback/" + [version_name, "default.png"].compact.join('_'))
  #
  #   "/images/fallback/" + [version_name, "default.png"].compact.join('_')
  # end

  # Process files as they are uploaded:
  # process :scale => [200, 300]
  #
  # def scale(width, height)
  #   # do something
  # end

  # Create different versions of your uploaded files:
  version :thumb do
    process :resize_to_fit => [50, 50]
  end
  
  version :facebook do
    process :text_bottom
  end

  # Add a white list of extensions which are allowed to be uploaded.
  # For images you might use something like this:
  def extension_white_list
    %w(jpg jpeg gif png)
  end

  # Override the filename of the uploaded files:
  # Avoid using model.id or version_name here, see uploader/store.rb for details.
  # def filename
  #   "something.jpg" if original_filename
  # end
  
  private
  
  def watermark_with_logo
    manipulate! do |img|
      logo = Magick::Image.read("#{Rails.root}/app/assets/images/sort_desc.png").first
      img = img.composite(logo, Magick::SouthWestGravity, 0, 0, Magick::OverCompositeOp)
    end
  end
    
  def text_bottom
    
    manipulate! do |source|
    
      image = resize_by_width( source, 470 )
      canvas = Magick::Image.new(470, image.rows + 22)
      canvas = canvas.composite(image, Magick::NorthWestGravity, 0, 0, Magick::OverCompositeOp)
      
      watermark_text = Magick::Draw.new
      watermark_text.annotate(canvas, 0,0,0,5, 'sieuweb.vn') do
        self.gravity = Magick::SouthGravity
        self.pointsize = 12
        self.fill = 'purple' # 'green', 'purple', '#DD133B'
        self.stroke = "none"
      end
      
      canvas
      
    end
    
  end
  
  def resize_by_width(image, new_width)
    
    image.scale(new_width, new_width * image.rows/image.columns)
  
  end
  
end
