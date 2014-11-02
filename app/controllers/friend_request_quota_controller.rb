class FriendRequestQuotaController < ApplicationController
  
  #load_and_authorize_resource
  
  def index
    
    respond_to do |format|
      
      format.html
      
      format.json do              
        
        params[:search] = JSON.parse( params[:search] )
        
        result = search(FriendRequestQuota, params)        

      

        render json: "{\"friend_request_quota\": #{ result[:query].includes(:account).to_json( :include=>{ :account => { :only => [:id] } }  ) }, \"total_items\": #{result[:count]}}"    


        
      end
      
    end
    
  end
  


  
  
  def destroy
    respond_with FriendRequestQuota.destroy(params[:id])   
  end

  
  
  private
  
  def friend_request_quota_params
    params.require(:friend_request_quota).permit()
  end
    
end
