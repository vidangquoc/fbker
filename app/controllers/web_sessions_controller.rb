class WebSessionsController < ApplicationController
  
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
  
end
