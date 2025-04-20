require 'sidekiq/web'

Rails.application.routes.draw do
  resources :feature_flags
  resources :announcements
  resources :integration_settings
  resources :integrations
  resources :webhook_events
  resources :webhooks
  resources :audit_logs
  resources :user_sessions
  resources :user_settings
  resources :navbar_permissions
  resources :navbar_groups
  resources :navbar_items
  resources :notification_deliveries
  resources :notification_preferences
  resources :notifications
  resources :task_recurrences
  resources :task_templates
  resources :task_dependencies
  resources :task_assignments
  resources :tasks
  resources :file_uploads do
    member do
      get 'download'
      get 'preview'
    end
    collection do
      get 'images'
      get 'documents'
      get 'media'
    end
  end
  resources :api_keys
  resources :llm_models
  resources :api_usages
  resources :ledger_credits
  resources :ledger_debits
  resources :ledger_entries
  resources :ledger_accounts
  resources :activity_logs
  resources :article_taggings
  resources :tags
  resources :timeline_events
  resources :comments
  resources :articles
  resources :knowledge_bases
  resources :projects
  resources :teams
  resources :organizations
  resources :posts
  resources :prompts do
    member do
      get 'run'
      post 'run'
    end
  end
  devise_for :admin_users, ActiveAdmin::Devise.config
  ActiveAdmin.routes(self)
  # Devise routes with OmniAuth callbacks
  devise_for :users, controllers: { omniauth_callbacks: 'users/omniauth_callbacks' }, skip: [:sessions, :registrations, :passwords]
  resources :users
  # Add back only needed devise session routes for :users
  as :user do
    get    'users/sign_in'  => 'devise/sessions#new',     as: :new_user_session
    post   'users/sign_in'  => 'devise/sessions#create',  as: :user_session
    delete 'users/sign_out' => 'devise/sessions#destroy', as: :destroy_user_session
  end

  # Agent routes
  resources :agents do
    member do
      post 'execute'
    end
    resources :agent_tasks, path: 'tasks'
  end
  mount Rswag::Ui::Engine => '/api-docs'
  mount Rswag::Api::Engine => '/api-docs'
  
  # Sidekiq web UI - protect with admin authentication
  authenticate :admin_user do
    mount Sidekiq::Web => '/sidekiq'
  end
  
  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check
  
  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  
  # API routes
  namespace :api do
    namespace :v1 do
      resources :items, only: [:index, :show, :create]
      
      # Agent endpoints
      resources :agents, only: [:index, :show, :create, :update, :destroy] do
        member do
          post 'execute'
        end
        resources :tasks, only: [:index, :show, :create, :destroy]
      end
      
      # OpenAI endpoints
      namespace :openai do
        # Chat endpoints
        post 'chat', to: 'chat#create'
        post 'chat/stream', to: 'chat#stream'
        
        # Image endpoints
        post 'images', to: 'images#create'
        post 'images/edit', to: 'images#edit'
        post 'images/variations', to: 'images#variations'
        
        # Audio endpoints
        post 'audio/transcriptions', to: 'audio#transcribe'
        post 'audio/translations', to: 'audio#translate'
        post 'audio/speech', to: 'audio#speech'
        
        # Embeddings endpoint
        post 'embeddings', to: 'embeddings#create'
        
        # Moderation endpoint
        post 'moderations', to: 'moderations#create'
        
        # Assistants endpoints
        namespace :assistants do
          resources :assistants, only: [:index, :show, :create, :update, :destroy]
          resources :threads, only: [:create, :show, :destroy] do
            resources :messages, only: [:index, :create, :show]
            resources :runs, only: [:create, :show, :update] do
              post 'cancel', on: :member
              post 'submit_tool_outputs', on: :member
            end
          end
          post 'threads/runs', to: 'threads#create_and_run'
        end
        
        # Vector store endpoints
        namespace :vector_stores do
          resources :stores, only: [:index, :show, :create, :update, :destroy] do
            post 'search', on: :member
            resources :files, only: [:index, :show, :create, :destroy]
            resources :file_batches, only: [:show, :create] do
              post 'cancel', on: :member
            end
          end
        end
      end
    end
    
    namespace :admin do
      resources :code_changes, param: :path, only: [:index, :show, :update]
    end
  end
  
  # Admin API documentation
  namespace :admin do
    resources :api_docs, only: [:index]
    get 'api_docs/openai', to: 'api_docs#openai'
  end
  
  # Defines the root path route ("/")
  root "search#index"
  
  # Search routes
  get '/search', to: 'search#index'
  get '/search/suggestions', to: 'search#suggestions'
  
  # Chatbot UI route
  get '/chat', to: 'chat#index'
  
  # Semantic search for models
  get 'semantic_search/:resource', to: 'semantic_search#index', as: :semantic_search
  
  # Shortcut to admin panel
  get '/admin', to: redirect('/admin/dashboard')
end
