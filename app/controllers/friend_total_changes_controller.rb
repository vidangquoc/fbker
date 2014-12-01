class FriendTotalChangesController < ApplicationController
  
  #load_and_authorize_resource
  
  def index
    
    respond_to do |format|
      
      format.html
      
      format.json do              
        
        params[:search] = JSON.parse( params[:search] )
        
        result = search(FriendTotalChange, params)        



        render json: "{\"friend_total_changes\": #{result[:query].to_json()}, \"total_items\": #{result[:count]} }"


        
      end
      
    end
    
  end
  


  
  
  def destroy
    respond_with FriendTotalChange.destroy(params[:id])   
  end

  
  
  private
  
  def friend_total_change_params
    params.require(:friend_total_change).permit()
  end
    
end
