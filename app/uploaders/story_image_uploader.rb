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
    process :add_title
  end
  
  version :facebook_with_ad do
    process :add_title
    process :add_ad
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
      
  def add_title
    
    manipulate! do |source|
    
      image_width             = 470
      text_font_size          = 14
      
      image   = source.resize_to_fit(image_width)
      
      if model.title_position != 'none' && !model.title.blank?
        
        offset_x, offset_y = get_text_offsets(model.title_position)
        
        write_text_on_image(image, model.title,
                            gravity: get_gravity(model.title_position),
                            color: model.title_color,                            
                            offset_x: offset_x,
                            offset_y: offset_y,
                            pointsize: text_font_size
                          )
      end
      
      image
      
    end
        
  end
  
  def add_ad
    
     manipulate! do |source|
    
      bottom_height           = 50
      horizontal_line_height  = 1
      text_font_size          = 14
      
      image = source
            
      if model.ad_title_position != 'none' && !model.ad_title.blank?
        
        if model.ad_title_position =~ /bottom/
          canvas  = Magick::Image.new(image.columns, image.rows + bottom_height + horizontal_line_height)
          image   = canvas.composite(image, Magick::NorthWestGravity, 0, 0, Magick::OverCompositeOp)
          image   = add_horizontal_line_to_image(image, color: '#D9D9D9', bottom: bottom_height)
          text_font_size          = SystemConfiguration.story_ad_title_font_size
        end
        
        offset_x, offset_y = get_text_offsets(model.ad_title_position)
        
        write_text_on_image(image, model.ad_title,
                            gravity: get_gravity(model.ad_title_position),
                            color: model.ad_title_color,                            
                            offset_x: offset_x,
                            offset_y: offset_y,
                            pointsize: text_font_size
                          )
      end
     
      image
      
    end
     
  end
  
  def resize_by_width(image, new_width)
    
    image.scale(new_width, new_width * image.rows/image.columns)
  
  end

  def write_text_on_image(image, text, options = {})
    
    watermark_text  = Magick::Draw.new   
    offset_x           = options.fetch(:offset_x){0}
    offset_y           = options.fetch(:offset_y){0}
    
    watermark_text.annotate(image,0,0,offset_x,offset_y,text) do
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
  
  def get_gravity(name)
    Object.const_get "Magick::#{name.to_s.sub('bottom', 'south').camelcase}Gravity"
  end
  
  def get_text_offsets(text_position)
    case text_position
    when /bottom/       then [1,1]
    when 'east'         then [5,0]
    when 'west'         then [5,0]
    when 'north'        then [0,5]
    when 'north_west'   then [5,5]
    when 'north_east'   then [5,5]
    when 'south'        then [0,5]
    when 'south_west'   then [5,5]
    when 'south_east'   then [5,5]
    else
      [0,0,0,0]
    end
  end
  
end
