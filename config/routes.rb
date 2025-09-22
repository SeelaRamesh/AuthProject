Rails.application.routes.draw do
  use_doorkeeper
  devise_for :admins
  devise_for :users , controllers:{registrations:"users/registrations"} 

    resources :users,only:[:index,:show]

    resources :posts do 
      resources :comments , only:[:index,:edit,:create]
    end



end
