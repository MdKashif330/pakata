Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  get "searchkeyword/index"

  namespace :admin do
    resources :promotions
    resources :cities
    resources :brands
    resources :search_keywords, only: [ :index ]
    resources :reviews
    resources :users
    resources :products do
      resources :images, only: [ :destroy ]
    end
    resources :colors
    resources :sizes
    resources :orders
    resources :store_settings
    resources :testimonials
    resources :categories
    resources :deal_of_days
  end

  resources :promotions

  devise_for :customers, controllers: { registrations: "customers_registration" }
  resources :customers

  devise_for :users, controllers: { registrations: "registrations", sessions: "sessions" }
  devise_scope :user do
    get "logout" => "devise/sessions#destroy"
  end

  resources :brands
  resources :carts
  resources :orders
  resources :cities
  resources :vendors
  resources :reviews
  resources :categories, only: [ :index, :show ]
  resources :products, only: [ :index, :show ]
  resources :admin, only: [ :index ]

  get "home/set_session", to: "home#change_languages", as: "languagepath"
  post "home/newsletter", to: "statics#news_subscriber", as: "newssubscriber"
  get "admin/get_color_and_size", to: "admin/products#get_size_and_color_of_product", as: "getsizecolor"
  post "signin", to: "customers#login"
  get "line_items/changequantity", to: "line_items#adjust_quantity", as: "changequantity"
  get "checkout", to: "orders#checkout", as: "checkout"
  match "checkout/details", to: "orders#details", as: "checkout_details", via: [ :get, :patch, :post ]
  match "checkout/confirmationpage", to: "orders#confirmation_page", as: "confirmation_message", via: [ :get, :patch, :post ]
  match "aboutus", to: "statics#about_us", as: "aboutus", via: [ :get, :patch, :post ]
  match "contact-us", to: "statics#contact_us", as: "contactus", via: [ :get, :patch, :post ]

  root "home#index"
end
