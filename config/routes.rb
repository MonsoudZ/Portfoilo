Rails.application.routes.draw do
  # Set root path to home page
  root "pages#home"

  # Static pages
  get "about", to: "pages#about"
  get "contact", to: "pages#contact"
  get "services", to: "pages#services"
  get "resume", to: "pages#resume"

  # Portfolio resources
  resources :projects
  resources :client_websites
  resources :case_studies

  # Blog
  resources :articles
  get "blog", to: "articles#index", as: :blog

  # Testimonials
  resources :testimonials

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
end
