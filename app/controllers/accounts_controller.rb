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
    params.require(:account).permit(:email_base_name,:email_domain,:email_password,:email_exist,:facebook_password,:facebook_account_exist,:first_name,:last_name,:country,:zipcode,:birthday,:gender,:alternate_email)
  end
    
end
