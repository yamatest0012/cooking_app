Rails.application.routes.draw do
  resources :recipes

  get "up" => "rails/health#show", as: :rails_health_check
end