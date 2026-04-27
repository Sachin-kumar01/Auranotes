Rails.application.routes.draw do
  devise_for :users

  resources :notes do
    collection do
      post :ai_generate
    end
  end

  root "notes#index"
end