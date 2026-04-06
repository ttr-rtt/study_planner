Rails.application.routes.draw do
  root "courses#index"

  get "/signup", to: "users#new"
  post "/signup", to: "users#create"

  get "/login", to: "sessions#new"
  post "/login", to: "sessions#create"
  delete "/logout", to: "sessions#destroy"

  resources :courses do
    resources :tasks
  end

  resources :tags, only: [:index, :show]

  namespace :api do
    post "/signup", to: "users#create"
    post "/login", to: "sessions#create"

    resources :courses, only: [:index, :show] do
      resources :tasks, only: [:index, :show]
    end
  end
end