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
    
  
  private
  
  def account_params
    params.require(:account).permit(:country,:email_base_name,:email_domain,:email_exist,:reach_max_pending_fb_friend_requests, :facebook_ready_for_polling,:facebook_account_exist,:email_password,:facebook_password)
  end
    
end
