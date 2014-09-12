class FacebookFriendRequestsController < ApplicationController
  
  def clean_pending_requests
    
    system "bundle exec cucumber ACCOUNT_ID=#{params[:account_id]} -r features features/tidy_up_facebook_pending_requests.feature"
       
    render json: {status: 'ok'}
    
  end
  
  def stop_cleaning_pending_requests
    
    FacebookFriendRequest.stop_cleaning_pending_requests(params[:account_id])
    
    render json: {status: 'ok'}
    
  end  
  
end
