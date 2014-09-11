class InvitedFacebookAccountsController < ApplicationController
  
  def clean_pending_requests
    
    system "bundle exec cucumber ACCOUNT_ID=#{params[:account_id]} -r features features/tidy_up_facebook_pending_requests.feature"
       
    render json: {status: 'ok'}
    
  end
  
  def stop_cleaning_pending_requests
    
    InvitedFacebookAccount.stop_cleaning_pending_requests(params[:account_id])
    
    render json: {status: 'ok'}
    
  end
  
  #def mark_facebook_pending_requests_page_as_ready_for_parsing
  #  
  #  InvitedFacebookAccount.mark_pending_requests_page_as_ready_for_parsing(params[:account_id])
  #  
  #  render json: {status: 'ok'}
  #  
  #end
  
end
