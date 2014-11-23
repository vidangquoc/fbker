class WebSessionsController < ApplicationController
  
  #load_and_authorize_resource
  
  def index
    
    respond_to do |format|
      
      format.html
      
      format.json do              
        
        params[:search] = JSON.parse( params[:search] )
        
        result = search(WebSession, params)        

      

        render json: "{\"web_sessions\": #{ result[:query].includes(:account).to_json( :include=>{ :account => { :only => [:id] } }  ) }, \"total_items\": #{result[:count]}}"    


        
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
  
  def start
    
    session = WebSession.start_session(account_id: params[:account_id], session_type: params[:session_type])
    
    render json: {session_id: session.id}
    
  end
  
  def stop
    
    WebSession.find(params[:id]).stop
    
    render json: {status: 'ok'}
    
  end
  
  def stop_registering_facebook
    
    session = WebSession.find(params[:id])
    
    session.stop
    
    if params[:success] == 'true'
      session.account.update_attribute :facebook_account_exist, true
      session.account.update_attribute :facebook_registered_at, DateTime.now
    end
    
    render json: session.account
    
  end
  
  def stop_registering_email
    
    session = WebSession.find(params[:id])
    
    session.stop
    
    if params[:success] == 'true'
      session.account.update_attribute :email_exist, true
    end
    
    render json: session.account
    
  end
  
  def stop_registering_email2
    
    session = WebSession.find(params[:id])
    
    session.stop
    
    if params[:success] == 'true'
      session.account.update_attribute :email2_exist, true
    end
    
    render json: session.account
    
  end
  
  def stop_facebook_clean_outgoing_friend_requests_manually
    
    session = WebSession.find(params[:id])
    
    if params[:success] == 'false'
      session.update_attribute :status, 'stop_abnormally'
    end
    
    session.stop
    
    render json: {status: 'ok'}
    
  end

  private
  
  def web_session_params
    params.require(:web_session).permit(:status,:stopped, :error_handled)
  end
    
end
