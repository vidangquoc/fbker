class WebSessionsController < ApplicationController
  
  #load_and_authorize_resource
  
  def index
    
    respond_to do |format|
      
      format.html
      
      format.json do              
        
        params[:search] = JSON.parse( params[:search] )
        
        result = search(WebSession, params)        

      

        render json: "{\"web_sessions\": #{ result[:query].includes(:account).to_json( :include=>{ :account => { :only => [:id] } } , :methods => [:lifetime_minutes] ) }, \"total_items\": #{result[:count]}}"    


        
      end
      
    end
    
  end
  


  def new   
  end
  
  def create    
    respond_with WebSession.create(web_session_params)    
  end
  




  def edit    
  end

  def update    
    respond_with WebSession.update(params[:id], web_session_params)    
  end
  
  
  
  def destroy
    respond_with WebSession.destroy(params[:id])   
  end

  
  
  private
  
  def web_session_params
    params.require(:web_session).permit(:status,:stopped)
  end
    
end
