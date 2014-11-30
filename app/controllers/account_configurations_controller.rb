class AccountConfigurationsController < ApplicationController
  
  #load_and_authorize_resource
  
  def index
    
    respond_to do |format|
      
      format.html
      
      format.json do              
        
        params[:search] = JSON.parse( params[:search] )
        
        result = search(AccountConfiguration, params)        

      

        render json: "{\"account_configurations\": #{ result[:query].includes(:account).to_json( :include=>{ :account => { :only => [:id] } }  ) }, \"total_items\": #{result[:count]}}"    


        
      end
      
    end
    
  end
  


  def new   
  end
  
  def create    
    respond_with AccountConfiguration.create(account_configuration_params)    
  end
  




  def edit    
  end

  def update    
    respond_with AccountConfiguration.update(params[:id], account_configuration_params)    
  end
  
  
  
  def destroy
    respond_with AccountConfiguration.destroy(params[:id])   
  end

  
  
  private
  
  def account_configuration_params
    params.require(:account_configuration).permit(:account_id,:friend_requests_quota_per_day,:friend_requests_max_pending,:friend_requests_max_hours,:friend_requests_min_auto_clean_minutes,:friend_requests_number_per_session)
  end
    
end
