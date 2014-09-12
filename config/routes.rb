Facebooker::Application.routes.draw do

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
    end
  end
  
  root :to => 'accounts#index'
  
end
