Facebooker::Application.routes.draw do

  resources :accounts do
    get :register_email, on: :member
    post :stop_registering_email, on: :member
  end
  
  root :to => 'accounts#index'
  
end
