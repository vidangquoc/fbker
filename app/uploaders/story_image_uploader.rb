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
    
      bottom_height           = 24
      horizontal_line_height  = 1
      image_width             = 470
      text_font_size          = 14
      
      image   = resize_by_width( source, image_width )
      canvas = Magick::Image.new(image.columns, image.rows + bottom_height + horizontal_line_height)
      canvas = canvas.composite(image, Magick::NorthWestGravity, 0, 0, Magick::OverCompositeOp)
      
      canvas = add_horizontal_line_to_image(canvas, color: '#D9D9D9', bottom: bottom_height)
      
      write_text_on_image(canvas, 'sieuweb.vn - ai cũng có thể làm web', gravity: Magick::SouthGravity, color: 'purple', bottom: (bottom_height-text_font_size)/2, pointsize: text_font_size)
     
      canvas
      
    end
    
  end
  
  def resize_by_width(image, new_width)
    
    image.scale(new_width, new_width * image.rows/image.columns)
  
  end

  def write_text_on_image(image, text, options = {})
    
    watermark_text  = Magick::Draw.new
    top             = options.fetch(:top){0}
    right           = options.fetch(:right){0}
    bottom          = options.fetch(:bottom){0}
    left            = options.fetch(:left){0}
    
    watermark_text.annotate(image,left,top,right,bottom,text) do
      self.gravity =    options.fetch(:gravity){ Magick::NorthGravity }
      self.pointsize =  options.fetch(:pointsize){ 14 }
      self.fill =       options.fetch(:color){ 'black' } #'white', 'green', 'purple', '#DD133B'
      self.stroke =     options.fetch(:stroke){ 'none' }
    end
    
  end
  
  def add_horizontal_line_to_image(image, options = {})
    
    color           = options.fetch(:color){ 'black' }
    line_width      = options.fetch(:line_width){ 1 }
    bottom          = options.fetch(:bottom){ 1 }
    
    line   = Magick::Image.new(image.columns, line_width){|l| l.background_color = color }
    
    image.composite(line, Magick::SouthGravity, 0, bottom, Magick::OverCompositeOp)
    
  end
  
end
