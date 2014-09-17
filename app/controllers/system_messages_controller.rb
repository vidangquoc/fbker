class SystemMessagesController < ApplicationController
  
  #load_and_authorize_resource
  
  def index
    
    respond_to do |format|
      
      format.html
      
      format.json do              
        
        params[:search] = JSON.parse( params[:search] )
        
        result = search(SystemMessage, params)        



        render json: "{\"system_messages\": #{result[:query].to_json()}, \"total_items\": #{result[:count]} }"


        
      end
      
    end
    
  end
  


  
  
  def destroy
    respond_with SystemMessage.destroy(params[:id])   
  end

  
  
  private
  
  def system_message_params
    params.require(:system_message).permit()
  end
    
end
