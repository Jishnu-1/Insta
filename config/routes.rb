Rails.application.routes.draw do
  devise_for :users
  resources :users do
    resources :posts
  end

  resources :posts do
    collection do
      get :published
      get :drafts
    end
    member do
      put :publish
      put :archive
      post :toggle_like
    end
    resources :comments, only: [:create, :destroy]
  end

  root "posts#index"
end
