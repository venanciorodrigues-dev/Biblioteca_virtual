Rails.application.routes.draw do
  get "home/index"
  resources :livros
  resources :pessoas
  resources :emprestimos do
    member do
      patch :devolver
    end
  end

  root "home#index"

end
