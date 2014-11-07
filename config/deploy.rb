# config valid only for Capistrano 3.1
lock '3.1.0'

set :bundle_gemfile, -> { release_path.join('Gemfile') }
set :bundle_dir, -> { shared_path.join('bundle') }
set :bundle_binstubs, -> { shared_path.join('bin') }

set :application, 'facebooker'
set :rails_env, 'production'
set :ssh_options, { user: 'vidaica' }

#after "deploy:setup", "deploy_custom:after_setup"
#before "deploy:assets:precompile", "deploy_custom:before_precompile"
#before "bundler:install", "deploy_custom:link_folders_to_public"
#before :updating, 'db:backup'
after "deploy:restart", "deploy:cleanup"

# Default branch is :master
# ask :branch, proc { `git rev-parse --abbrev-ref HEAD`.chomp }

# Default deploy_to directory is /var/www/my_app
# set :deploy_to, '/var/www/my_app'

# Default value for :scm is :git
# set :scm, :git

# Default value for :format is :pretty
# set :format, :pretty

# Default value for :log_level is :debug
# set :log_level, :debug

# Default value for :pty is false
#set :pty, true

# Default value for :linked_files is []
set :linked_files, %w{config/database.yml config/puma.rb}

# Default value for linked_dirs is []
set :linked_dirs, %w{log tmp/pids tmp/cache tmp/sockets vendor/bundle public/system public/uploads}
set :shared_children, shared_children + %w{public/uploads}

#set :linked_files, %w{config/database.yml}

# Default value for default_env is {}
# set :default_env, { path: "/opt/ruby/bin:$PATH" }

# Default value for keep_releases is 5
# set :keep_releases, 5