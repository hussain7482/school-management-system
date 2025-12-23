Rails.application.routes.draw do
  namespace :student do
    get "dashboard/index"
    resources :enrollments, only: [:index, :create]
    get "classmates/:batch_id", to: "classmates#index", as: :classmates
  end
  
  namespace :school_admin do
    get "dashboard/index"
    resource :school, only: [:edit, :update]
    resources :courses do
      resources :batches do
        member do
          post :add_student
        end
      end
    end
    resources :enrollments, only: [:index] do
      member do
        patch :approve
        patch :deny
      end
    end
  end
  
  namespace :admin do
    resources :schools
    resources :school_admins, only: [:index, :new, :create]
    get "dashboard/index"
  end
  
  devise_for :users, skip: [:registrations]
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  root "admin/dashboard#index"

  # Catch all unmatched routes and show 404 page
  match "*path", to: "errors#not_found", via: :all
end
