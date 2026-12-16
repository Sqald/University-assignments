Rails.application.routes.draw do
  root "friends#index"
  resources :friends, except: [:index, :show] do
    resources :telephones, only: [:index, :create, :destroy]
  end
end
