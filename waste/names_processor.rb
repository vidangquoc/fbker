from_path = Rails.root.join('config/names/','vn_black_list')

names = File.readlines(from_path).map{|line| line.chomp.strip }.uniq.sort

to_path = Rails.root.join('config/names/','vn_black_list_2') 

File.write(to_path, names.join("\n"))