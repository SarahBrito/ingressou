Rails.application.routes.draw do
  resources :tickets
  resources :events, except: [ :index, :destroy ] do
    resources :lots, except: [ :index, :show ]
    resources :orders, only: [ :index ], module: :events
  end
  resources :producers, only: [ :new, :create, :show ]
  resources :home, module: :shop

  namespace :shop do
    get "checkout/:id", to: "orders#checkout", as: "checkout"
    post "checkout/:id", to: "orders#process_checkout", as: "process_checkout"
  end

  devise_for :users

  root to: "home#index"

  get "up" => "rails/health#show", as: :rails_health_check

  if Rails.env.development?
    mount Lookbook::Engine, at: "/lookbook"
  end
end
