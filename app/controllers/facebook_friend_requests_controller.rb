class FacebookFriendRequestsController < ApplicationController
  
  #load_and_authorize_resource
  
  def index
    
    respond_to do |format|
      
      format.html
      
      format.json do              
        
        params[:search] = JSON.parse( params[:search] )
        
        result = search(FacebookFriendRequest, params)        

      

        render json: "{\"facebook_friend_requests\": #{ result[:query].includes(:account).to_json( :include=>{ :account => { :only => [:id] } }  ) }, \"total_items\": #{result[:count]}}"    


        
      end
      
    end
    
  end
  


  
  
  def destroy
    respond_with FacebookFriendRequest.destroy(params[:id])   
  end

  
  
  private
  
  def facebook_friend_request_params
    params.require(:facebook_friend_request).permit()
  end
    
end
