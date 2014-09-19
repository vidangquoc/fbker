class Constant

  def initialize

    Constant::VN_FAMILY_NAMES         ||= load_file_of_names('vn_family_names')

    Constant::VN_FEMALE_NAMES         ||= load_file_of_names('vn_female_names')

    Constant::VN_MALE_NAMES           ||=   load_file_of_names('vn_male_names')

    Constant::VN_ALL_FAMILY_NAMES     ||= load_file_of_names('vn_all_family_names')

    Constant::VN_ALL_NAMES            ||= load_file_of_names('vn_all_names')
    
    Constant::VN_BLACK_LIST          ||= load_file_of_names('vn_black_list')

    Constant::EMAIL_DOMAINS           ||= ['outlook.com', 'hotmail.com']

    Constant::COUNTRIES               ||= {
                                            'VN' => 'Vietnam'
                                          }

  end

  private

  def load_file_of_names(file_name)
    File.foreach(Rails.root.join('config', 'names', file_name)).map{|line| line.chomp.strip}.select{|line| line != ''}
  end

end

Constant.new