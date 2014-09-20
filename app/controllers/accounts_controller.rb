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
    params.require(:account).permit(:email,:email_password,:facebook_password, :number_of_friends,:reach_max_pending_fb_friend_requests, :facebook_ready_for_polling,:email_exist,:facebook_account_exist)
  end
    
end
