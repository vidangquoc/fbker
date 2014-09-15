set :deploy_to, "/home/vidaica/personal/deployed_projects/facebooker_development"
set :repo_url,  "file:///home/vidaica/personal/deployed_projects/repositories/facebooker"
set :stage, :development
set :branch, 'master'

role :app, "localhost"
role :web, "localhost"
role :db, "localhost", :primary => true