Rails.application.routes.draw do
  get "tags/index"
  get "tags/show"
  get "tasks/index"
  get "tasks/show"
  get "tasks/new"
  get "tasks/create"
  get "tasks/edit"
  get "tasks/update"
  get "tasks/destroy"
  get "courses/index"
  get "courses/show"
  get "courses/new"
  get "courses/create"
  get "courses/edit"
  get "courses/update"
  get "courses/destroy"
  root "courses#index"

  get "/signup", to: "users#new"
  post "/signup", to: "users#create"

  get "/login", to: "sessions#new"
  post "/login", to: "sessions#create"
  delete "/logout", to: "sessions#destroy"

  resources :courses do
    resources :tasks
  end

  resources :tags
end
