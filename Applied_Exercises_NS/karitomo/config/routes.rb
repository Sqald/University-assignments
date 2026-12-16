Rails.application.routes.draw do
  root "top#index"

  resources :members, only: [:index, :show] do
    get "search", on: :collection
    resources :reservations, only: [:new, :create] do
      post "confirm", on: :collection
    end
    patch :del_block
    patch :add_bookmark
    patch :del_bookmark
  end

  get "login" => "accounts#login"

  resource :account, except: [:destroy]do
    post "edit" => "accounts#new_edit"
    get "blocked_users"
    get "bookmarks"
  end

  resources :reservations, only: [:index, :show] do
    resources :reviews, only: [:update, :create]
    get "chats", on: :member
    post "chat_send", on: :member
    patch :ok
    patch :ng
    patch :cancel
    patch :pay
    patch :add_block
    resources :reports, only: [:new, :create]
  end

  resources :contacts, only: [:new, :create]

  resource :session, only: [:create, :destroy]

  get "zoom" => "top#zoom"

  namespace :admin do
    root "top#index"
    resources :members, only: [:index, :show, :edit, :update, :destroy] do
      get "search", on: :collection
      resources :reservations, only: [:index]
      patch :ban
    end

    resources :reservations, only: [:show] do
      get "chats", on: :member
      patch :cancel
    end

    resource :session, only: [:create, :destroy]

    resources :tags, only: [:index, :create, :destroy]
    resources :regions, only: [:index, :create, :destroy]

    get "analysis" => "top#analysis"
    resources :reports, only: [:index, :destroy]
    resources :contacts, only: [:index, :destroy]
    resources :reviews, only: [:index, :destroy]
    get "blocks" => "top#blocks"
  end
end
