class StoriesController < ApplicationController
  
  #load_and_authorize_resource
  
  def index
    
    respond_to do |format|
      
      format.html
      
      format.json do              
        
        params[:search] = JSON.parse( params[:search] )
        
        result = search(Story, params)        

      

        render json: "{\"stories\": #{ result[:query].includes(:facebook_page).to_json( :include=>{ :facebook_page => { :only => [:id, :page_name] } } , :methods => [:image_thumb_url,:image_facebook_url] ) }, \"total_items\": #{result[:count]}}"    


        
      end
      
    end
    
  end
  


  def new   
  end
  
  def create    
    respond_with Story.create(story_params)    
  end
  




  def edit    
  end

  def update    
    respond_with Story.update(params[:id], story_params)    
  end
  
  
  
  def destroy
    respond_with Story.destroy(params[:id])   
  end

  
  
  private
  
  def story_params
    params.require(:story).permit(:story_type,:purpose,:target_page_id,:url,:image,:expected_posted_times,:priority,:active,:title,:title_position,:title_color,:ad_title,:ad_title_position,:ad_title_color)
  end
    
end
