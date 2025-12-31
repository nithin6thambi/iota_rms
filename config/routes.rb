Rails.application.routes.draw do
  get "recipes/index"
  get "recipes/new"
  get "recipes/edit"
  devise_for :users
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  namespace :api do
    namespace :v1 do
      post "login", to: "auth#login"
      post "dynamic/step1", to: "esp_weights#create"
    end
  end

  resources :recipes do
    member do
      post :submit_for_review
      post :approve
      post :reject
      post :archive
    end
  end

  root "home#index"
  mount ActionCable.server => "/cable"
end
