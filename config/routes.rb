Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"

  # caminho para a def index na pasta tasks_controller
  get "tasks", to: "tasks#index", as: :tasks

  # Rota para mostrar o formulário vazio
  get "tasks/new", to: "tasks#new", as: :new_task

  # Rota para receber os dados e salvar
  post "tasks", to: "tasks#create"

  # Rota para mostrar o formulário preenchido
  get "tasks/:id/edit", to: "tasks#edit", as: :edit_task

    # Rota para receber os dados editados
  patch "tasks/:id", to: "tasks#update"

  # caminho para a def show na pasta tasks_controller
  get "tasks/:id", to: "tasks#show", as: :task

  delete "tasks/:id", to: "tasks#destroy"
end
