Rails.application.routes.draw do
  resources :events, only: [ :index, :show, :new, :create, :edit, :update ]
  resources :producers, only: [ :new, :create, :show ]
  devise_for :users

  root to: "home#index"

  get "up" => "rails/health#show", as: :rails_health_check

  if Rails.env.development?
    mount Lookbook::Engine, at: "/lookbook"
  end
end
