set :deploy_to, "/home/vidaica/personal/deployed_projects/facebooker"
set :repo_url,  "file:///home/vidaica/personal/deployed_projects/repositories/facebooker"
set :public_current_path, '/home/vidaica/personal/deployed_projects/facebooker/current'
set :stage, :production
set :branch, 'master'

role :app, "localhost"
role :web, "localhost"
role :db, "localhost", :primary => true