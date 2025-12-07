Rails.application.routes.draw do
  devise_for :users
  resources :memos

  root "memos#index"
end
