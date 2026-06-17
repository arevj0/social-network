Rails.application.routes.draw do
  root "home#index"
  get "home/index"
  get "register", to: "users#new"
  post "register", to: "users#create"
  resources :users, only: [:show, :index, :edit, :update] do
    resource :follow, only: [:create, :destroy]
    resource :ban, only: [:create, :destroy]
  end
  get "login", to: "sessions#new"
  post "login", to: "sessions#create"
  get "logout", to: "sessions#destroy"
  resources :posts, only: [:new, :create, :destroy, :index] do
    resources :likes, only: [:create, :destroy]
    resources :comments, only: [:create, :destroy] do
      resources :comment_likes, only: [:create, :destroy]
    end
  end
  get "search", to: "users#search", as: :search
end



