class FriendChangesController < ApplicationController
  
  #load_and_authorize_resource
  
  def index
    
    respond_to do |format|
      
      format.html
      
      format.json do              
        
        params[:search] = JSON.parse( params[:search] )
        
        result = search(FriendChange, params)        

      

        render json: "{\"friend_changes\": #{ result[:query].includes(:account).to_json( :include=>{ :account => { :only => [:id] } } , :methods => [:request_sent] ) }, \"total_items\": #{result[:count]}}"    


        
      end
      
    end
    
  end
  


  
  
  def destroy
    respond_with FriendChange.destroy(params[:id])   
  end

  
  
  private
  
  def friend_change_params
    params.require(:friend_change).permit()
  end
    
end
