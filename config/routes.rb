Facebooker::Application.routes.draw do

  resources :accounts do
    
    member do
      get :register_email
      post :stop_registering_email
      get :register_facebook
      post :stop_registering_facebook
      get :add_facebook_friends
      get :login_facebook
      get :stop_login_facebook
      get :login_hotmail
      get :stop_login_hotmail      
    end
    
    resources :invited_facebook_accounts do
      collection do
        get :clean_pending_requests
        get :stop_cleaning_pending_requests
        #get :mark_facebook_pending_requests_page_as_ready_for_parsing
      end
    end
    
    
  end
  
  root :to => 'accounts#index'
  
end
