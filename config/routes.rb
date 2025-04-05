Rails.application.routes.draw do
  resources :producers, only: [ :new, :create, :show ]
  devise_for :users

  root to: "home#index"
  resources :dashboard, only: :index

  get "up" => "rails/health#show", as: :rails_health_check

  if Rails.env.development?
    mount Lookbook::Engine, at: "/lookbook"
  end
end
