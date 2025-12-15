Rails.application.routes.draw do
  resources :goats
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"

  # BENJAMIN: my own stuff here:
  get "/bucks", to: "goats#bucks"
  get "/cohort/:cohort", to: "goats#cohort"
  get "/for-sale", to: "goats#for_sale"
  get "/does-for-sale", to: "goats#does_for_sale"
  get "/bucks-for-sale", to: "goats#bucks_for_sale"
  get "/wethers-for-sale", to: "goats#wethers_for_sale"
  get "/livestock-guardian-dogs", to: "home#livestock_guardian_dogs"
end
