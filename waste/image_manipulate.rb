class IManipulator
  
  include CarrierWave::RMagick

  def frame_image(file)
    #image = Magick::Image.new(400, 400)
    #image = image.frame(25,25,25,25,3,3)
    #
    #txt = Magick::Draw.new
    ##txt.family
    #txt.pointsize = 10
    #txt.gravity = Magick::SouthWestGravity
    #txt.stroke = 'none' #"#000000"
    #title = "Vi Dai Ca"
    #txt.fill = 'green'
    ##source = source.resize_to_fill(400, 400).border(10, 10, "black")
    ##source = source.border(10, 10, "green")
    #image.annotate(txt, 0, 0, 6, 6, title)
    #
    #image.write 'image.jpg'
    
    #canvas = Magick::Image.new(400, 60)
    
    image = Magick::Image.read("app/assets/images/examples/#{file}").first
    #image = Magick::Image.new(400, 400)
    image = image.frame(25,25,25,25,2,2)

    watermark_text = Magick::Draw.new
    watermark_text.annotate(image, 0,0,0,5, 'yennhacangio.vn - yến tổ thiên nhiên') do
      self.gravity = Magick::SouthGravity
      self.pointsize = 14
      #self.font = "whatever.ttf"
      self.fill = 'green'
      self.stroke = "none"
    end
    
    image.write('image.jpg')
      
  end
  
  def text_bottom(file)
    
    image = resize_by_width( Magick::Image.read("app/assets/images/examples/#{file}").first, 470 )
    
    watermark_text = Magick::Draw.new
    watermark_text.annotate(image, 0,0,0,10, "Lịch lãm không thể hiện ở những gì bạn khoác trên người. \n Mà ở hành vi của bạn.") do
      self.gravity = Magick::NorthGravity
      self.pointsize = 14
      #self.font = "whatever.ttf"
      self.fill = 'white' # 'green', 'purple', '#DD133B'
      self.stroke = "none"
    end
    
    canvas = Magick::Image.new(470, image.rows + 22)
    canvas = canvas.composite(image, Magick::NorthWestGravity, 0, 0, Magick::OverCompositeOp)      
    
    watermark_text.annotate(canvas, 0,0,0,5, 'sieuweb.vn') do
      self.gravity = Magick::SouthGravity
      self.pointsize = 12
      #self.font = "whatever.ttf"
      self.fill = 'purple' # 'green', 'purple', '#DD133B'
      self.stroke = "none"
    end      
    
    canvas.write('image.jpg')
    
  end
  
  def resize_by_width(image, new_width)
    
    image.scale(new_width, new_width * image.rows/image.columns)
  
  end

end
