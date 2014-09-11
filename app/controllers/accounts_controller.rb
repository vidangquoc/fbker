class AccountsController < ApplicationController
  
  #load_and_authorize_resource
  
  def index
    
    respond_to do |format|
      
      format.html
      
      format.json do              
        
        params[:search] = JSON.parse( params[:search] )
        
        result = search(Account, params)        



        render json: "{\"accounts\": #{result[:query].to_json()}, \"total_items\": #{result[:count]} }"


        
      end
      
    end
    
  end
  


  def new   
  end
  
  def create    
    respond_with Account.create(account_params)    
  end
  




  def edit    
  end

  def update    
    respond_with Account.update(params[:id], account_params)    
  end
  
  
  
  def destroy
    respond_with Account.destroy(params[:id])   
  end
    
  def register_email
       
    system "bundle exec cucumber ACCOUNT_ID=#{params[:id]} -r features features/register_hotmail.feature"
       
    render json: Account.find(params[:id])
        
  end
  
  def stop_registering_email
    
    @account = Account.find(params[:id])
    
    success = params[:success]
    
    if success == 'true'
      @account.update_attribute :email_exist, true
    end
    
    @account.stop_registering_email
    
    render json: {status: 'ok'}
        
  end
  
  def register_facebook
       
    system "bundle exec cucumber ACCOUNT_ID=#{params[:id]} -r features features/register_facebook.feature"
       
    render json: Account.find(params[:id])
        
  end
  
  def stop_registering_facebook
    
    @account = Account.find(params[:id])
    
    success = params[:success]
    
    if success == 'true'
      @account.update_attribute :facebook_account_exist, true
    end
    
    @account.stop_registering_facebook
    
    render json: {status: 'ok'}
        
  end
  
  def add_facebook_friends
       
    system "bundle exec cucumber ACCOUNT_ID=#{params[:id]} -r features features/add_friends.feature"
       
    render json: {status: 'ok'}
        
  end
  
  def login_facebook
    
    system "bundle exec cucumber ACCOUNT_ID=#{params[:id]} -r features features/login_facebook.feature"
       
    render json: {status: 'ok'}
    
  end
  
  def stop_login_facebook
    
    Account.find(params[:id]).stop_login_facebook
    
    render json: {status: 'ok'}
    
  end
  
  def login_hotmail
    
    system "bundle exec cucumber ACCOUNT_ID=#{params[:id]} -r features features/login_hotmail.feature"
       
    render json: {status: 'ok'}
    
  end
  
  def stop_login_hotmail
    
    Account.find(params[:id]).stop_login_hotmail
    
    render json: {status: 'ok'}
    
  end    
  
  private
  
  def account_params
    params.require(:account).permit(:country,:email_base_name,:email_domain,:email_exist,:facebook_account_exist,:email_password,:facebook_password)
  end
    
end
