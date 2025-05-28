Rails.application.routes.draw do
  resources :events, except: [ :index, :destroy ] do
    resources :lots, except: [ :index, :show ]
    resources :orders, only: [ :index ], module: :events
  end
  resources :producers, only: [ :new, :create, :show ]
  devise_for :users

  root to: "home#index"

  get "up" => "rails/health#show", as: :rails_health_check

  if Rails.env.development?
    mount Lookbook::Engine, at: "/lookbook"
  end
end
