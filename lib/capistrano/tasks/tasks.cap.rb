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

  desc "Upload configuration files"
  task :upload_configuration_files do
    on roles(:web) do
      config_files = ['database.yml', 'puma.rb']
      config_files.each do |file| 
        upload!(File.expand_path("config/#{file}"), "#{ deploy_to }/shared/config/#{file}") if File.exist?(File.expand_path("config/#{file}"))
      end
    end    
  end
  
  desc 'Create cucumber log folder'
  task :create_cucumber_log_folder do
    on roles(:web) do
      execute :mkdir, "#{ deploy_to }/shared/log/cucumber"
    end    
  end
    
end

desc "Backup the database"

namespace :db do
  
  task :backup do
    on roles(:db) do |host|
      backup_path = "#{fetch(:deploy_to)}/backups"
      execute :mkdir, "-p #{backup_path}"
      basename = 'database'

      username, password, database, host = get_remote_database_config(fetch(:stage))
      debug "#{username}, #{password}, #{database}"

      filename = "#{basename}_#{fetch(:stage)}_#{database}_#{Time.now.strftime '%Y-%m-%d_%H:%M:%S'}.sql.bz2"
      debug "We will backup to file: #{backup_path}/#{filename}"

      hostcmd = host.nil? ? '' : "-h #{host}"
      
      updating_query = "UPDATE facebook_friend_requests SET name=null, works_at=null WHERE name IS NOT NULL AND works_at IS NOT NULL AND DATE_ADD(created_at, INTERVAL 3 DAY) <= '#{Time.now.utc.strftime("%Y-%m-%d %H:%M:%S")}'"
      
      puts updating_query
      
      execute :mysql, %Q{-u #{username} --password='#{password}' #{hostcmd} #{database} -e "#{updating_query}"}
      
      execute :mysqldump, "-u #{username} --password='#{password}' #{hostcmd} #{database} accounts facebook_friend_requests schema_migrations stories posts system_configurations | bzip2 -9 > #{backup_path}/#{filename}"
      
      bk_git_path = '/home/vidaica/personal/projects/things/bks'
      execute <<-BASHSCRIPT
        if [ -d #{bk_git_path} ]
          then cp #{backup_path}/#{filename} #{bk_git_path}/#{fetch(:stage)}_facebooker.sql.bz2
          cd #{bk_git_path}/../
          git add -u
          git add .
          git commit -m 'facebooker bk'
          git push origin master
        fi
      BASHSCRIPT
      
      purge_old_backups "#{basename}", "#{backup_path}"
    end
  end

  def get_remote_database_config(db)      
    remote_config = capture("cat #{shared_path}/config/database.yml")
    database = YAML::load(remote_config)
    return database["#{db}"]['username'], database["#{db}"]['password'], database["#{db}"]['database'], 
        database["#{db}"]['host']    
  end

  def purge_old_backups(basename,backup_path)
    max_keep = fetch(:keep_db_backups, 5).to_i
    backup_files = capture("ls -t #{backup_path}/#{basename}*").split.reverse
    if max_keep >= backup_files.length
      info "No old database backups to clean up"
    else
      info "Keeping #{max_keep} of #{backup_files.length} database backups"
      delete_backups = (backup_files - backup_files.last(max_keep)).join(" ")
      execute :rm, "-rf #{delete_backups}"
    end
  end
  
end
 
namespace :puma do
  
  desc "Start the application"  
  task :start do
    on roles(:app) do
      within "#{fetch(:deploy_to)}/current/" do
        with RAILS_ENV: fetch(:stage) do
          execute :bundle , 'exec', 'puma'          
        end
      end
    end
  end
  
  desc "Stop the application"
  task :stop do
    on roles(:app) do
      within "#{fetch(:deploy_to)}/current/" do
        with RAILS_ENV: fetch(:stage) do
          execute :bundle , 'exec', "pumactl -S #{shared_path}/tmp/pids/puma.state stop"
        end
      end
    end
  end
  
  #desc "Restart the application"
  #  task :restart, :roles => :app, :except => { :no_release => true } do
  #  run "cd #{current_path} && RAILS_ENV=#{stage} bundle exec pumactl -S #{shared_path}/sockets/puma.state restart"
  #end
  # 
  #desc "Status of the application"
  #  task :status, :roles => :app, :except => { :no_release => true } do
  #  run "cd #{current_path} && RAILS_ENV=#{stage} bundle exec pumactl -S #{shared_path}/sockets/puma.state stats"
  #end

end