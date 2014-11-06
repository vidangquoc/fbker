class StoriesController < ApplicationController
  
  #load_and_authorize_resource
  
  def index
    
    respond_to do |format|
      
      format.html
      
      format.json do              
        
        params[:search] = JSON.parse( params[:search] )
        
        result = search(Story, params)        



        render json: "{\"stories\": #{result[:query].to_json(methods: [:image_thumb_url])}, \"total_items\": #{result[:count]} }"


        
      end
      
    end
    
  end
  


  def new   
  end
  
  def create
    Log.debug(params)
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
    params.require(:story).permit(:title,:story_type,:purpose,:url,:image,:expected_posted_times,:priority,:active)
  end
    
end
