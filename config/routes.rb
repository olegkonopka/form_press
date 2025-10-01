Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  resources :forms do
    resources :submissions do
      collection do
        get :query
      end
    end
  end

  root "forms#index"
end
