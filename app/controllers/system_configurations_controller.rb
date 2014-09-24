class SystemConfigurationsController < ApplicationController
  
  #load_and_authorize_resource
  
  def index
    
    respond_to do |format|
      
      format.html
      
      format.json do              
        
        params[:search] = JSON.parse( params[:search] )
        
        result = search(SystemConfiguration, params)        



        render json: "{\"system_configurations\": #{result[:query].to_json()}, \"total_items\": #{result[:count]} }"


        
      end
      
    end
    
  end
  


  def new   
  end
  
  def create    
    respond_with SystemConfiguration.create(system_configuration_params)    
  end
  




  def edit    
  end

  def update    
    respond_with SystemConfiguration.update(params[:id], system_configuration_params)    
  end
  
  
  
  def destroy
    respond_with SystemConfiguration.destroy(params[:id])   
  end

  
  
  private
  
  def system_configuration_params
    params.require(:system_configuration).permit(:value)
  end
    
end
