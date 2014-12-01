class FriendMicroChangesController < ApplicationController
  
  #load_and_authorize_resource
  
  def index
    
    respond_to do |format|
      
      format.html
      
      format.json do              
        
        params[:search] = JSON.parse( params[:search] )
        
        result = search(FriendMicroChange, params)        

      

        render json: "{\"friend_micro_changes\": #{ result[:query].includes(:account).to_json( :include=>{ :account => { :only => [:id] } }  ) }, \"total_items\": #{result[:count]}}"    


        
      end
      
    end
    
  end
  


  
  
  def destroy
    respond_with FriendMicroChange.destroy(params[:id])   
  end

  
  
  private
  
  def friend_micro_change_params
    params.require(:friend_micro_change).permit()
  end
    
end
