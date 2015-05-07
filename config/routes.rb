Facebooker::Application.routes.draw do

  resources :unhandled_error_messages

  resources :friend_total_changes

  resources :friend_micro_changes

  resources :friend_changes

  resources :account_configurations

  resources :posts

  resources :facebook_pages

  resources :facebook_friend_requests

  resources :stories

  resources :friend_request_quota

  resources :accounts

  resources :invitation_batches

  resources :system_configurations

  resources :web_sessions

  resources :facebook_friend_requests do
    collection do
      get :sent_today
    end
  end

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
      get :stop_registering_email2
      get :stop_facebook_clean_outgoing_friend_requests_manually
    end
  end
  
  get "drivers/test"
  
  get "requests_sent_today" => "facebook_friend_requests#sent_today"
  
  root :to => 'accounts#index'
  
end
