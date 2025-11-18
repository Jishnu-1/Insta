Rails.application.routes.draw do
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
    end
  end

  root "posts#index"
end