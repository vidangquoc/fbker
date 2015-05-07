class UnhandledErrorMessagesController < ApplicationController
  
  #load_and_authorize_resource
  
  def index
    
    respond_to do |format|
      
      format.html
      
      format.json do              
        
        params[:search] = JSON.parse( params[:search] )
        
        result = search(UnhandledErrorMessage, params)        



        render json: "{\"unhandled_error_messages\": #{result[:query].to_json()}, \"total_items\": #{result[:count]} }"


        
      end
      
    end
    
  end
  


  def new   
  end
  
  def create    
    respond_with UnhandledErrorMessage.create(unhandled_error_message_params)    
  end
  




  def edit    
  end

  def update    
    respond_with UnhandledErrorMessage.update(params[:id], unhandled_error_message_params)    
  end
  
  
  
  def destroy
    respond_with UnhandledErrorMessage.destroy(params[:id])   
  end

  
  
  private
  
  def unhandled_error_message_params
    params.require(:unhandled_error_message).permit(:message)
  end
    
end
