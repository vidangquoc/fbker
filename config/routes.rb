Facebooker::Application.routes.draw do

  resources :accounts

  resources :invitation_batches

  resources :system_configurations

  get "drivers/test"
  resources :web_sessions

  resources :facebook_friend_requests

  resources :system_messages

  resources :accounts do
    
    resources :web_sessions, only: [] do
      collection do
        get :start
      end
    end
    
  end
  
  resources :web_sessions, only: [] do
    member do
      get :stop
      get :stop_registering_facebook
      get :stop_registering_email
      get :stop_facebook_clean_outgoing_friend_requests_manually
    end
  end
  
  root :to => 'accounts#index'
  
end
