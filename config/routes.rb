Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  root "rooms#index"
  resources :rooms, only: [ :index, :show, :create ] do
    resources :messages, only: [ :create ]
  end
end
