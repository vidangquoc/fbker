class InvitationBatchesController < ApplicationController
  
  #load_and_authorize_resource
  
  def index
    
    respond_to do |format|
      
      format.html
      
      format.json do              
        
        params[:search] = JSON.parse( params[:search] )
        
        result = search(InvitationBatch, params)        

      

        render json: "{\"invitation_batches\": #{ result[:query].includes(:account).to_json( :include=>{ :account => { :only => [:id] } }  ) }, \"total_items\": #{result[:count]}}"    


        
      end
      
    end
    
  end
  


  
  
  def destroy
    respond_with InvitationBatch.destroy(params[:id])   
  end

  
  
  private
  
  def invitation_batch_params
    params.require(:invitation_batch).permit()
  end
    
end
