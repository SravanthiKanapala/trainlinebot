Rails.application.routes.draw do
  # Root route — main search page
  root "trains#index"

  # Keep both routes clean and RESTful
  resources :trains, only: [:index] do
    collection do
      get :search
    end
  end
end