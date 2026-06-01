# frozen_string_literal: true

Rails.application.routes.draw do
  devise_for :admin_users, ActiveAdmin::Devise.config
  ActiveAdmin.routes(self)
  devise_for :doctors
  devise_for :users

  # User profile and appointments
  resource :profile, only: [ :show ]

  resources :categories, only: [ :index, :show ] do
    resources :doctors, only: [ :index, :show ] do
      resources :appointments, only: [ :create ] do
        member do
          patch :cancel # For patients to cancel their appointments
        end
      end
    end
  end

  # Doctor namespace for managing their profile and appointments
  namespace :doctors, as: :doctor do
    get "profiles/show"
    resource :profile, only: [ :show ]
    resources :appointments, only: [ :update ]
  end

    # API namespace for mobile app or external clients
    namespace :api do
    namespace :v1 do
      resources :doctors, only: [ :index, :show ]
    end
  end

  root to: "categories#index"
end
