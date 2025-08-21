Rails.application.routes.draw do
  require 'sidekiq/web'
  mount Sidekiq::Web => "/sidekiq"


  devise_for :users
  resource :user_profile, only: [:edit, :update]
  
  

  resources :projects do
    member do
      get :board
      get :manage_members
      post :add_member
      delete :remove_member
    end
    resources :tickets do
      resources :ticket_comments, only: [:create, :destroy]
      resources :ticket_assignees, only: [:update]
    end
  end

  get "/admin", to: "admin/dashboard#tickets"
  get "/admin/analytics", to: "admin/dashboard#analytics"

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  root "user_profiles#show"
end
