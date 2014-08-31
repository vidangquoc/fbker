source 'https://rubygems.org'

# Bundle edge Rails instead: gem 'rails', github: 'rails/rails'
gem 'rails', '4.0.4'

# Use sqlite3 as the database for Active Record
gem 'mysql2'

group :test, :development do
  gem 'cucumber', '1.2.5'
  gem 'cucumber-rails', :require => false  
  gem 'parallel_tests' # run cucumber features accross multi cpu cores
  gem 'rspec-rails'
  gem 'shoulda-matchers'
  gem 'capybara'
  gem 'selenium-webdriver'
  gem "capybara-webkit" # for runing javasript test without opening a browser
  gem 'launchy'
  gem 'spork-rails'
  gem 'factory_girl_rails'
  gem 'database_cleaner'
  gem 'email_spec' # for testing email
  gem "action_mailer_cache_delivery" # for testing emails with Selenium
  gem 'faker'
  gem "thin"# fast ruby on rails server  
  gem "method_source" # to view method source code, example: ActiveRecord::Base.instance_method(:destroy).source.display  
  #gem "db_context", :git => 'git@github.com:vidaica/db_context.git'
  gem "db_context", :path => '../db_context'
  gem "admin_scaffold", :path => '../admin_scaffold'
  gem 'better_errors'
  gem 'binding_of_caller'
  gem 'bullet'
  #gem 'rack-mini-profiler'
  gem 'brakeman' #check for security holes  
  gem 'capistrano', '~> 3.1.0'
  gem 'capistrano-rails', '~> 1.1.0'
  gem 'capistrano-bundler', '~> 1.1.2'
  gem 'capistrano-rvm'  
end