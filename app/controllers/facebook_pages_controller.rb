class FacebookPagesController < ApplicationController
  
  #load_and_authorize_resource
  
  def index
    
    respond_to do |format|
      
      format.html
      
      format.json do              
        
        params[:search] = JSON.parse( params[:search] )
        
        result = search(FacebookPage, params)        



        render json: "{\"facebook_pages\": #{result[:query].to_json()}, \"total_items\": #{result[:count]} }"


        
      end
      
    end
    
  end
  


  def new   
  end
  
  def create    
    respond_with FacebookPage.create(facebook_page_params)    
  end
  




  def edit    
  end

  def update    
    respond_with FacebookPage.update(params[:id], facebook_page_params)    
  end
  
  
  
  def destroy
    respond_with FacebookPage.destroy(params[:id])   
  end

  
  
  private
  
  def facebook_page_params
    params.require(:facebook_page).permit(:facebook_id,:page_name)
  end
    
end
