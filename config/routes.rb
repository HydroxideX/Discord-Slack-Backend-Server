Rails.application.routes.draw do
  resources :clientapps, param: :token, only: [:create, :index, :show] do
    resources :chats, only: [:create, :index, :show], param: :number do
      resources :messages, only: [:create, :index, :show] do
        get :search, on: :collection
      end
    end
  end
end
