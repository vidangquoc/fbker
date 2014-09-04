namespace :deploy do
#
  desc 'Restart application'
  task :restart do
    on roles(:app), in: :sequence, wait: 5 do     
      execute :touch, release_path.join('tmp/restart.txt')
    end
  end

  after :publishing, :restart  
  
end

namespace :deploy_custom do    

  desc "Upload database configuration file"
  task :upload_database_configuration do
    on roles(:web) do
      upload!(File.expand_path('config/database.yml'), "#{ deploy_to }/shared/config/database.yml")
    end    
  end  
    
end