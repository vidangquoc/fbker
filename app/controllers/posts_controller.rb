class PostsController < ApplicationController
  
  #load_and_authorize_resource
  
  def index
    
    respond_to do |format|
      
      format.html
      
      format.json do              
        
        params[:search] = JSON.parse( params[:search] )
        
        result = search(Post, params)        

      

        render json: "{\"posts\": #{ result[:query].includes(:account,:story).to_json( :include=>{ :account => { :only => [:id] },:story => { :only => [:id] } }  ) }, \"total_items\": #{result[:count]}}"    


        
      end
      
    end
    
  end
  


  
  
  def destroy
    respond_with Post.destroy(params[:id])   
  end

  
  
  private
  
  def post_params
    params.require(:post).permit()
  end
    
end
