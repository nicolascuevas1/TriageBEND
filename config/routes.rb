Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  namespace :api do
    namespace :v1 do
      resources :triages, only: [:create, :show]
      resources :symptom_options, only: [:index]
      get "health", to: "health#show"
    end
  end
end
