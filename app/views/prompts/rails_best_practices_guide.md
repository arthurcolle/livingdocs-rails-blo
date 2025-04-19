# Ruby on Rails: Best Practices for Modern, Scalable Applications

## Table of Contents
1. [Introduction](#introduction)
2. [Project Setup and Configuration](#project-setup-and-configuration)
3. [Rails Architecture Best Practices](#rails-architecture-best-practices)
4. [Modern Frontend Integration](#modern-frontend-integration)
5. [Database Design and Performance](#database-design-and-performance)
6. [Authentication and Authorization](#authentication-and-authorization)
7. [API Design Patterns](#api-design-patterns)
8. [Testing and Quality Assurance](#testing-and-quality-assurance)
9. [Deployment and DevOps](#deployment-and-devops)
10. [Monitoring and Maintenance](#monitoring-and-maintenance)
11. [Specific Example: Organization Scaffold](#specific-example-organization-scaffold)
12. [Additional Resources](#additional-resources)

## Introduction

This guide provides comprehensive best practices for developing modern, scalable Ruby on Rails applications. It's designed to be a reference for autonomous agents building production-quality Rails applications with modern UI integration and scalability in mind.

### Target Rails Version

This guide focuses on Rails 7.x, which introduced several significant improvements:
- Hotwire (Turbo and Stimulus) for JavaScript-free reactivity
- Import maps for modern JavaScript without transpiling
- CSS bundling with modern approaches
- Asynchronous querying with ActiveJob

## Project Setup and Configuration

### Initial Project Creation

```bash
# Create a new Rails project with PostgreSQL
rails new my_app --database=postgresql --css=tailwind

# For API-only applications
rails new my_api --api --database=postgresql
```

### Essential Gems for Modern Rails

```ruby
# Gemfile - Essential gems for modern Rails apps

# Core functionality
gem 'devise'                 # Authentication
gem 'pundit'                 # Authorization
gem 'view_component'         # Reusable view components
gem 'pagy'                   # Pagination
gem 'sidekiq'                # Background job processing
gem 'strong_migrations'      # Safer database migrations

# API & Data
gem 'jsonapi-serializer'     # JSON:API serialization
gem 'rack-cors'              # CORS support for APIs
gem 'oj'                     # Fast JSON parsing

# Development & Testing
group :development, :test do
  gem 'rspec-rails'          # Testing framework
  gem 'factory_bot_rails'    # Test data generation
  gem 'faker'                # Fake data generation
  gem 'pry-rails'            # Better console
  gem 'rubocop-rails'        # Code quality
  gem 'brakeman'             # Security analysis
  gem 'bullet'               # N+1 query detection
end

# Monitoring & Performance
gem 'skylight'               # Performance monitoring
gem 'sentry-rails'           # Error tracking
```

### Configuration Best Practices

1. **Environment Variables**: Use `dotenv-rails` or Rails credentials for sensitive configuration.

```ruby
# config/application.rb - Example configuration setup
module MyApp
  class Application < Rails::Application
    # Load dotenv before other initializers
    Dotenv::Railtie.load if defined?(Dotenv)
    
    # Application config settings
    config.time_zone = 'UTC'
    config.active_job.queue_adapter = :sidekiq
    config.active_storage.service = :amazon
    
    # Ensure mailer URLs are set properly
    config.action_mailer.default_url_options = {
      host: ENV.fetch('APPLICATION_HOST', 'localhost'),
      port: ENV.fetch('APPLICATION_PORT', 3000)
    }
  end
end
```

2. **Database Configuration**: Optimize your database setup.

```yaml
# config/database.yml - Example with performance settings
default: &default
  adapter: postgresql
  encoding: unicode
  pool: <%= ENV.fetch("RAILS_MAX_THREADS") { 5 } %>
  prepared_statements: true
  statement_timeout: 5000
  connect_timeout: 2

development:
  <<: *default
  database: my_app_development

test:
  <<: *default
  database: my_app_test

production:
  <<: *default
  database: my_app_production
  username: <%= ENV['DATABASE_USERNAME'] %>
  password: <%= ENV['DATABASE_PASSWORD'] %>
  host: <%= ENV['DATABASE_HOST'] %>
  port: <%= ENV['DATABASE_PORT'] || 5432 %>
  pool: <%= ENV.fetch("DB_POOL", 10) %>
```

## Rails Architecture Best Practices

### Directory Structure and Organization

The standard Rails structure can be extended for better organization:

```
app/
  ├── controllers/
  │   ├── api/              # API controllers
  │   └── concerns/         # Controller concerns
  ├── models/
  │   └── concerns/         # Model concerns
  ├── services/             # Service objects for business logic
  ├── queries/              # Query objects for complex database queries
  ├── policies/             # Pundit authorization policies
  ├── serializers/          # JSON serializers
  ├── components/           # ViewComponents
  ├── javascript/           # JavaScript organization
  │   ├── controllers/      # Stimulus controllers
  │   └── components/       # JavaScript components
  ├── views/
  │   └── layouts/          # Layout templates
  └── workers/              # Background job workers
lib/
  ├── tasks/                # Custom Rake tasks
  └── modules/              # Utility modules
```

### Service Objects

Service objects handle complex business logic and keep controllers clean:

```ruby
# app/services/application_service.rb
class ApplicationService
  def self.call(*args, **kwargs)
    new(*args, **kwargs).call
  end
end

# app/services/organizations/creator.rb
module Organizations
  class Creator < ApplicationService
    attr_reader :params, :user
    
    def initialize(params:, user:)
      @params = params
      @user = user
    end
    
    def call
      organization = Organization.new(params)
      organization.created_by = user
      
      if organization.save
        ServiceResult.success(organization)
      else
        ServiceResult.failure(organization.errors.full_messages)
      end
    end
  end
end

# app/services/service_result.rb
class ServiceResult
  attr_reader :success, :data, :errors
  
  def initialize(success:, data: nil, errors: [])
    @success = success
    @data = data
    @errors = Array(errors)
  end
  
  def self.success(data = nil)
    new(success: true, data: data)
  end
  
  def self.failure(errors)
    new(success: false, errors: errors)
  end
  
  def success?
    @success
  end
  
  def failure?
    !@success
  end
end
```

### Query Objects

Query objects handle complex database queries:

```ruby
# app/queries/application_query.rb
class ApplicationQuery
  def self.call(*args, **kwargs)
    new(*args, **kwargs).call
  end
end

# app/queries/organizations/search_query.rb
module Organizations
  class SearchQuery < ApplicationQuery
    attr_reader :params
    
    def initialize(params: {})
      @params = params
    end
    
    def call
      scope = Organization.all
      
      scope = scope.where("name ILIKE ?", "%#{params[:name]}%") if params[:name].present?
      scope = scope.where(industry: params[:industry]) if params[:industry].present?
      scope = scope.where(active: params[:active]) unless params[:active].nil?
      
      scope = scope.order(created_at: :desc)
      scope
    end
  end
end
```

### Form Objects

Form objects validate user input for non-ActiveRecord cases:

```ruby
# app/forms/application_form.rb
class ApplicationForm
  include ActiveModel::Model
  include ActiveModel::Attributes
  
  def self.model_name
    ActiveModel::Name.new(self, nil, self.name.gsub(/Form$/, ''))
  end
  
  def persisted?
    false
  end
end

# app/forms/organization_search_form.rb
class OrganizationSearchForm < ApplicationForm
  attribute :name, :string
  attribute :industry, :string
  attribute :active, :boolean
  
  def search
    Organizations::SearchQuery.call(params: attributes.compact_blank)
  end
end
```

## Modern Frontend Integration

### ViewComponents

ViewComponents provide a more maintainable approach to reusable UI elements:

```ruby
# app/components/card_component.rb
class CardComponent < ViewComponent::Base
  renders_one :header
  renders_one :body
  renders_one :footer
  
  def initialize(classes: "")
    @classes = classes
  end
end
```

```erb
<!-- app/components/card_component.html.erb -->
<div class="card <%= @classes %>">
  <% if header? %>
    <div class="card-header">
      <%= header %>
    </div>
  <% end %>
  
  <div class="card-body">
    <%= body %>
  </div>
  
  <% if footer? %>
    <div class="card-footer">
      <%= footer %>
    </div>
  <% end %>
</div>
```

### Setting Up Tailwind CSS and Shadcn-Inspired Components

1. Install Tailwind CSS with Rails

```bash
bin/rails tailwindcss:install
```

2. Create a component system inspired by Shadcn UI

```erb
<!-- app/components/button_component.html.erb -->
<button 
  class="
    px-4 py-2 rounded-md font-medium
    <%= case @variant
      when :primary then 'bg-indigo-600 hover:bg-indigo-700 text-white'
      when :secondary then 'bg-gray-200 hover:bg-gray-300 text-gray-900'
      when :danger then 'bg-red-600 hover:bg-red-700 text-white'
      else 'bg-white hover:bg-gray-100 text-gray-800 border border-gray-300'
    end %>
    <%= 'opacity-50 cursor-not-allowed' if @disabled %>
    <%= @class %>"
  <%= "disabled" if @disabled %>
  type="<%= @type %>"
  <%= @attributes %>
>
  <%= content %>
</button>
```

```ruby
# app/components/button_component.rb
class ButtonComponent < ViewComponent::Base
  def initialize(variant: :default, type: "button", disabled: false, class: "", **attributes)
    @variant = variant
    @type = type
    @disabled = disabled
    @class = class
    @attributes = attributes.map { |k, v| "#{k}=\"#{v}\"" }.join(" ")
  end
end
```

### Hotwire (Turbo + Stimulus)

For reactive interfaces without heavy JavaScript:

```ruby
# app/controllers/organizations_controller.rb
class OrganizationsController < ApplicationController
  def create
    @organization = Organization.new(organization_params)
    
    respond_to do |format|
      if @organization.save
        format.html { redirect_to @organization, notice: "Organization was successfully created." }
        format.turbo_stream { flash.now[:notice] = "Organization was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.turbo_stream { render turbo_stream: turbo_stream.replace("organization_form", partial: "form", locals: { organization: @organization }) }
      end
    end
  end
end
```

```erb
<!-- app/views/organizations/create.turbo_stream.erb -->
<%= turbo_stream.prepend "organizations" do %>
  <%= render partial: "organization", locals: { organization: @organization } %>
<% end %>

<%= turbo_stream.update "organization_form" do %>
  <%= render partial: "form", locals: { organization: Organization.new } %>
<% end %>

<%= turbo_stream.update "flash" do %>
  <%= render partial: "shared/flash" %>
<% end %>
```

### Stimulus JS Controllers

Stimulus provides behavior for HTML elements:

```javascript
// app/javascript/controllers/dropdown_controller.js
import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["menu"]
  
  toggle() {
    this.menuTarget.classList.toggle("hidden")
  }
  
  hide(event) {
    if (!this.element.contains(event.target)) {
      this.menuTarget.classList.add("hidden")
    }
  }
  
  connect() {
    document.addEventListener("click", this.hide.bind(this))
  }
  
  disconnect() {
    document.removeEventListener("click", this.hide.bind(this))
  }
}
```

## Database Design and Performance

### Migration Best Practices

1. **Safe Database Migrations**:

```ruby
# Add indexes concurrently (for PostgreSQL)
class AddIndexToOrganizationsName < ActiveRecord::Migration[7.0]
  disable_ddl_transaction!
  
  def change
    add_index :organizations, :name, algorithm: :concurrently
  end
end
```

2. **Use Strong Migrations Gem**:

```ruby
# Safely add a non-nullable column
class AddIndustryToOrganizations < ActiveRecord::Migration[7.0]
  def change
    # First add column as nullable
    add_column :organizations, :industry, :string
    
    # Later backfill with data
    # Execute data migration in a separate deploy
    
    # Finally set NOT NULL constraint in another migration
    # change_column_null :organizations, :industry, false
  end
end
```

### Optimizing Active Record

1. **Use scopes effectively**:

```ruby
# app/models/organization.rb
class Organization < ApplicationRecord
  scope :active, -> { where(active: true) }
  scope :by_industry, ->(industry) { where(industry: industry) if industry.present? }
  scope :recent, -> { order(created_at: :desc) }
  
  # Composite scopes
  scope :active_recent, -> { active.recent }
end
```

2. **Eager loading to avoid N+1 queries**:

```ruby
# BAD - N+1 problem
def index
  @organizations = Organization.all
  # Each organization.created_by will trigger a separate query
end

# GOOD - Eager loading
def index
  @organizations = Organization.includes(:created_by)
  # All created_by records are loaded in a single query
end
```

3. **Using counter caches**:

```ruby
class Organization < ApplicationRecord
  has_many :employees, counter_cache: true
end

# Migration
class AddEmployeesCountToOrganizations < ActiveRecord::Migration[7.0]
  def change
    add_column :organizations, :employees_count, :integer, default: 0, null: false
  end
end
```

### Database Indexes

```ruby
# Add appropriate indexes for common queries
class AddIndexesToOrganizations < ActiveRecord::Migration[7.0]
  def change
    add_index :organizations, :name
    add_index :organizations, :industry
    add_index :organizations, [:active, :industry]
    add_index :organizations, :metadata, using: :gin # For JSONB columns
  end
end
```

### Using JSONB Effectively

```ruby
# Querying JSONB fields
Organization.where("metadata->>'founded_year' = ?", '2010')

# Indexing JSONB fields
add_index :organizations, "(metadata->'founded_year')", using: :btree

# Setting JSONB values in Rails
organization.update(metadata: organization.metadata.merge(founded_year: 2010))
```

## Authentication and Authorization

### Authentication with Devise

```ruby
# Setup Devise
class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable,
         :confirmable, :lockable, :timeoutable, :trackable
         
  # Additional fields
  validates :first_name, :last_name, presence: true
  
  def full_name
    "#{first_name} #{last_name}"
  end
end
```

### Authorization with Pundit

```ruby
# app/policies/application_policy.rb
class ApplicationPolicy
  attr_reader :user, :record

  def initialize(user, record)
    @user = user
    @record = record
  end

  def index?
    false
  end

  def show?
    false
  end

  def create?
    false
  end

  def update?
    false
  end

  def destroy?
    false
  end
end

# app/policies/organization_policy.rb
class OrganizationPolicy < ApplicationPolicy
  def index?
    true
  end
  
  def show?
    true
  end
  
  def create?
    user.present?
  end
  
  def update?
    record.created_by == user || user.admin?
  end
  
  def destroy?
    record.created_by == user || user.admin?
  end
  
  class Scope < Scope
    def resolve
      if user.admin?
        scope.all
      else
        scope.where(active: true)
      end
    end
  end
end
```

## API Design Patterns

### JSON:API for Consistent APIs

```ruby
# app/serializers/organization_serializer.rb
class OrganizationSerializer
  include JSONAPI::Serializer
  
  attributes :name, :description, :industry, :website_url, :active
  
  attribute :logo_url do |object|
    Rails.application.routes.url_helpers.rails_blob_url(object.logo) if object.logo.attached?
  end
  
  attribute :established_date do |object|
    object.established_date&.iso8601
  end
  
  attribute :metadata, if: Proc.new { |_, params| params[:include_metadata] }
  
  belongs_to :created_by, serializer: UserSerializer, if: Proc.new { |_, params| params[:include_created_by] }
end

# app/controllers/api/v1/organizations_controller.rb
module Api
  module V1
    class OrganizationsController < ApiController
      def index
        @organizations = policy_scope(Organization)
        @organizations = Organizations::SearchQuery.call(params: search_params)
        
        render json: OrganizationSerializer.new(@organizations, 
          params: { include_metadata: params[:include_metadata] },
          include: params[:include]
        )
      end
      
      private
      
      def search_params
        params.permit(:name, :industry, :active)
      end
    end
  end
end
```

### API Versioning and Documentation

```ruby
# config/routes.rb
Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      resources :organizations
    end
  end
end
```

### Rate Limiting and Throttling

```ruby
# Using rack-attack gem
# config/initializers/rack_attack.rb
class Rack::Attack
  # Throttle all requests by IP
  throttle('req/ip', limit: 300, period: 5.minutes) do |req|
    req.ip
  end
  
  # Throttle login attempts
  throttle('logins/email', limit: 5, period: 20.seconds) do |req|
    if req.path == '/users/sign_in' && req.post?
      req.params['email'].to_s.downcase
    end
  end
end
```

## Testing and Quality Assurance

### RSpec for Testing

```ruby
# spec/models/organization_spec.rb
require 'rails_helper'

RSpec.describe Organization, type: :model do
  subject { build(:organization) }
  
  it { should validate_presence_of(:name) }
  it { should belong_to(:created_by).class_name('User') }
  
  describe 'scopes' do
    let!(:active_org) { create(:organization, active: true) }
    let!(:inactive_org) { create(:organization, active: false) }
    
    it 'returns active organizations' do
      expect(Organization.active).to include(active_org)
      expect(Organization.active).not_to include(inactive_org)
    end
  end
end

# spec/requests/api/v1/organizations_spec.rb
require 'rails_helper'

RSpec.describe "Api::V1::Organizations", type: :request do
  let(:user) { create(:user) }
  let!(:organizations) { create_list(:organization, 3, created_by: user) }
  
  describe "GET /api/v1/organizations" do
    before do
      sign_in user
      get api_v1_organizations_path
    end
    
    it "returns a successful response" do
      expect(response).to have_http_status(:success)
    end
    
    it "returns all organizations" do
      json = JSON.parse(response.body)
      expect(json['data'].size).to eq(3)
    end
  end
end
```

### Factory Bot for Test Data

```ruby
# spec/factories/organizations.rb
FactoryBot.define do
  factory :organization do
    name { Faker::Company.name }
    description { Faker::Company.catch_phrase }
    established_date { Faker::Date.between(from: 10.years.ago, to: Date.today) }
    industry { Faker::Company.industry }
    website_url { Faker::Internet.url }
    active { true }
    metadata { { employees: Faker::Number.between(from: 10, to: 1000) } }
    
    association :created_by, factory: :user
    
    trait :inactive do
      active { false }
    end
    
    trait :with_logo do
      after(:build) do |organization|
        organization.logo.attach(
          io: File.open(Rails.root.join('spec/fixtures/files/logo.png')),
          filename: 'logo.png',
          content_type: 'image/png'
        )
      end
    end
  end
end
```

### System Testing with Capybara

```ruby
# spec/system/organizations_spec.rb
require 'rails_helper'

RSpec.describe "Organizations", type: :system do
  let(:user) { create(:user) }
  
  before do
    driven_by(:selenium_chrome_headless)
    sign_in user
  end
  
  it "creates a new organization" do
    visit new_organization_path
    
    fill_in "Name", with: "Test Organization"
    fill_in "Description", with: "Test Description"
    fill_in "Industry", with: "Technology"
    click_button "Create Organization"
    
    expect(page).to have_content("Organization was successfully created")
    expect(page).to have_content("Test Organization")
  end
end
```

## Deployment and DevOps

### Docker Setup

```dockerfile
# Dockerfile
FROM ruby:3.2.2

# Install dependencies
RUN apt-get update -qq && apt-get install -y \
    build-essential \
    libpq-dev \
    nodejs

# Set working directory
WORKDIR /app

# Install gems
COPY Gemfile Gemfile.lock ./
RUN bundle install

# Copy the main application
COPY . .

# Precompile assets
RUN bundle exec rake assets:precompile

# Run migrations and seed the database
CMD ["bin/rails", "server", "-b", "0.0.0.0"]
```

```yaml
# docker-compose.yml
version: '3'
services:
  db:
    image: postgres:15
    volumes:
      - postgres_data:/var/lib/postgresql/data
    environment:
      POSTGRES_PASSWORD: password
    ports:
      - "5432:5432"
      
  redis:
    image: redis:7
    ports:
      - "6379:6379"
    
  web:
    build: .
    command: bundle exec rails server -p 3000 -b '0.0.0.0'
    volumes:
      - .:/app
    ports:
      - "3000:3000"
    depends_on:
      - db
      - redis
    environment:
      DATABASE_URL: postgres://postgres:password@db:5432/myapp_development
      REDIS_URL: redis://redis:6379/0
      
  sidekiq:
    build: .
    command: bundle exec sidekiq
    volumes:
      - .:/app
    depends_on:
      - db
      - redis
    environment:
      DATABASE_URL: postgres://postgres:password@db:5432/myapp_development
      REDIS_URL: redis://redis:6379/0

volumes:
  postgres_data:
```

### GitHub Actions for CI/CD

```yaml
# .github/workflows/ci.yml
name: CI/CD

on:
  push:
    branches: [ main ]
  pull_request:
    branches: [ main ]

jobs:
  test:
    runs-on: ubuntu-latest
    services:
      postgres:
        image: postgres:15
        env:
          POSTGRES_PASSWORD: postgres
        ports: ['5432:5432']
        options: >-
          --health-cmd pg_isready
          --health-interval 10s
          --health-timeout 5s
          --health-retries 5
          
    steps:
    - uses: actions/checkout@v3
    
    - name: Set up Ruby
      uses: ruby/setup-ruby@v1
      with:
        ruby-version: 3.2.2
        bundler-cache: true
        
    - name: Setup test database
      env:
        RAILS_ENV: test
        DATABASE_URL: postgres://postgres:postgres@localhost:5432/myapp_test
      run: |
        bundle exec rails db:create
        bundle exec rails db:schema:load
        
    - name: Run tests
      env:
        RAILS_ENV: test
        DATABASE_URL: postgres://postgres:postgres@localhost:5432/myapp_test
      run: bundle exec rspec
      
    - name: Run security check
      run: bundle exec brakeman -q
      
    - name: Run linting
      run: bundle exec rubocop
```

## Monitoring and Maintenance

### Application Monitoring

```ruby
# Skylight for performance monitoring
# config/skylight.yml
---
authentication: YOUR_SKYLIGHT_API_TOKEN
```

### Background Jobs with Sidekiq

```ruby
# app/workers/organization_logo_processor_worker.rb
class OrganizationLogoProcessorWorker
  include Sidekiq::Worker
  sidekiq_options queue: 'default', retry: 3
  
  def perform(organization_id)
    organization = Organization.find_by(id: organization_id)
    return unless organization&.logo&.attached?
    
    # Process the logo - resize, optimize, etc.
    organization.logo.variant(resize_to_limit: [200, 200]).processed
  end
end

# Triggering the job
OrganizationLogoProcessorWorker.perform_async(organization.id)
```

### Caching Strategy

```ruby
# Fragment caching in views
# app/views/organizations/index.html.erb
<% cache [organization, 'v1'] do %>
  <div class="organization-card">
    <h3><%= organization.name %></h3>
    <p><%= organization.description %></p>
  </div>
<% end %>

# Low-level caching
Rails.cache.fetch(['organizations', params[:page]], expires_in: 1.hour) do
  Organization.page(params[:page]).per(10).to_a
end
```

## Specific Example: Organization Scaffold

### Generating the Scaffold

```bash
rails generate scaffold Organization name:string description:text logo:attachment established_date:date industry:string website_url:string address:text contact_email:string phone:string metadata:jsonb active:boolean
```

### Enhancing the Generated Model

```ruby
# app/models/organization.rb
class Organization < ApplicationRecord
  has_one_attached :logo
  
  belongs_to :created_by, class_name: 'User'
  has_many :employees, dependent: :destroy
  
  validates :name, presence: true, uniqueness: true
  validates :contact_email, format: { with: URI::MailTo::EMAIL_REGEXP }, if: -> { contact_email.present? }
  validates :website_url, format: { with: URI::DEFAULT_PARSER.make_regexp(%w[http https]) }, if: -> { website_url.present? }
  
  # Scopes
  scope :active, -> { where(active: true) }
  scope :by_industry, ->(industry) { where(industry: industry) if industry.present? }
  scope :recent, -> { order(created_at: :desc) }
  
  # Callbacks
  after_create :process_logo
  
  # Methods
  def logo_url
    Rails.application.routes.url_helpers.rails_blob_url(logo) if logo.attached?
  end
  
  private
  
  def process_logo
    OrganizationLogoProcessorWorker.perform_async(id) if logo.attached?
  end
end
```

### Controller with Proper Error Handling

```ruby
# app/controllers/organizations_controller.rb
class OrganizationsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_organization, only: [:show, :edit, :update, :destroy]
  after_action :verify_authorized, except: :index
  after_action :verify_policy_scoped, only: :index
  
  def index
    @organizations = policy_scope(Organization)
    @pagy, @organizations = pagy(@organizations.recent)
  end
  
  def show
    authorize @organization
  end
  
  def new
    @organization = Organization.new
    authorize @organization
  end
  
  def edit
    authorize @organization
  end
  
  def create
    @organization = Organization.new(organization_params)
    @organization.created_by = current_user
    authorize @organization
    
    respond_to do |format|
      if @organization.save
        format.html { redirect_to @organization, notice: "Organization was successfully created." }
        format.json { render :show, status: :created, location: @organization }
        format.turbo_stream { flash.now[:notice] = "Organization was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @organization.errors, status: :unprocessable_entity }
        format.turbo_stream { render turbo_stream: turbo_stream.replace("organization_form", partial: "form", locals: { organization: @organization }) }
      end
    end
  end
  
  def update
    authorize @organization
    
    respond_to do |format|
      if @organization.update(organization_params)
        format.html { redirect_to @organization, notice: "Organization was successfully updated." }
        format.json { render :show, status: :ok, location: @organization }
        format.turbo_stream { flash.now[:notice] = "Organization was successfully updated." }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @organization.errors, status: :unprocessable_entity }
        format.turbo_stream { render turbo_stream: turbo_stream.replace("organization_form", partial: "form", locals: { organization: @organization }) }
      end
    end
  end
  
  def destroy
    authorize @organization
    
    @organization.destroy
    
    respond_to do |format|
      format.html { redirect_to organizations_path, notice: "Organization was successfully destroyed." }
      format.json { head :no_content }
      format.turbo_stream { flash.now[:notice] = "Organization was successfully destroyed." }
    end
  end
  
  private
  
  def set_organization
    @organization = Organization.find(params[:id])
  end
  
  def organization_params
    params.require(:organization).permit(
      :name, :description, :logo, :established_date, :industry,
      :website_url, :address, :contact_email, :phone, :active,
      metadata: {}
    )
  end
end
```

### Modern View with View Components and Tailwind

```erb
<!-- app/views/organizations/index.html.erb -->
<div class="container mx-auto px-4 py-8">
  <div class="flex justify-between items-center mb-6">
    <h1 class="text-2xl font-bold">Organizations</h1>
    <%= link_to "New Organization", new_organization_path, class: "px-4 py-2 bg-indigo-600 text-white rounded hover:bg-indigo-700", data: { turbo_frame: "new_organization" } %>
  </div>
  
  <%= turbo_frame_tag "new_organization" %>
  
  <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6" id="organizations">
    <%= render partial: "organization", collection: @organizations %>
  </div>
  
  <div class="mt-6">
    <%== pagy_nav(@pagy) %>
  </div>
</div>

<!-- app/views/organizations/_organization.html.erb -->
<%= turbo_frame_tag dom_id(organization) do %>
  <%= render(CardComponent.new(classes: "h-full")) do |c| %>
    <% c.with_header do %>
      <div class="flex items-center">
        <% if organization.logo.attached? %>
          <%= image_tag organization.logo.variant(resize_to_limit: [50, 50]), class: "mr-3 rounded" %>
        <% else %>
          <div class="w-12 h-12 bg-gray-200 rounded flex items-center justify-center mr-3">
            <span class="text-gray-500 font-semibold"><%= organization.name[0] %></span>
          </div>
        <% end %>
        <h3 class="text-lg font-semibold"><%= organization.name %></h3>
      </div>
    <% end %>
    
    <% c.with_body do %>
      <div class="mb-3">
        <p class="text-gray-600"><%= truncate(organization.description, length: 100) %></p>
      </div>
      
      <div class="text-sm text-gray-500 mb-2">
        <% if organization.industry.present? %>
          <div class="mb-1">
            <span class="font-medium">Industry:</span> <%= organization.industry %>
          </div>
        <% end %>
        
        <% if organization.established_date.present? %>
          <div class="mb-1">
            <span class="font-medium">Established:</span> <%= organization.established_date.year %>
          </div>
        <% end %>
      </div>
    <% end %>
    
    <% c.with_footer do %>
      <div class="flex justify-between items-center">
        <span class="<%= organization.active? ? 'text-green-600' : 'text-red-600' %>">
          <%= organization.active? ? 'Active' : 'Inactive' %>
        </span>
        
        <div class="flex space-x-2">
          <%= link_to "View", organization, class: "text-indigo-600 hover:text-indigo-800" %>
          
          <% if policy(organization).edit? %>
            <%= link_to "Edit", edit_organization_path(organization), class: "text-yellow-600 hover:text-yellow-800" %>
          <% end %>
          
          <% if policy(organization).destroy? %>
            <%= link_to "Delete", organization, method: :delete, data: { confirm: "Are you sure?", turbo_confirm: "Are you sure?" }, class: "text-red-600 hover:text-red-800" %>
          <% end %>
        </div>
      </div>
    <% end %>
  <% end %>
<% end %>
```

### API Version of Organization Controller

```ruby
# app/controllers/api/v1/organizations_controller.rb
module Api
  module V1
    class OrganizationsController < ApiController
      before_action :authenticate_user!
      before_action :set_organization, only: [:show, :update, :destroy]
      after_action :verify_authorized, except: :index
      after_action :verify_policy_scoped, only: :index
      
      def index
        @organizations = policy_scope(Organization)
        @organizations = Organizations::SearchQuery.call(params: search_params)
        
        render json: OrganizationSerializer.new(@organizations, 
          params: { include_metadata: params[:include_metadata] == 'true' },
          include: params[:include]&.split(',')
        )
      end
      
      def show
        authorize @organization
        
        render json: OrganizationSerializer.new(@organization,
          params: { include_metadata: true },
          include: params[:include]&.split(',')
        )
      end
      
      def create
        @organization = Organization.new(organization_params)
        @organization.created_by = current_user
        authorize @organization
        
        if @organization.save
          render json: OrganizationSerializer.new(@organization), status: :created
        else
          render json: { errors: @organization.errors }, status: :unprocessable_entity
        end
      end
      
      def update
        authorize @organization
        
        if @organization.update(organization_params)
          render json: OrganizationSerializer.new(@organization)
        else
          render json: { errors: @organization.errors }, status: :unprocessable_entity
        end
      end
      
      def destroy
        authorize @organization
        
        if @organization.destroy
          head :no_content
        else
          render json: { errors: @organization.errors }, status: :unprocessable_entity
        end
      end
      
      private
      
      def set_organization
        @organization = Organization.find(params[:id])
      end
      
      def organization_params
        params.require(:organization).permit(
          :name, :description, :logo, :established_date, :industry,
          :website_url, :address, :contact_email, :phone, :active,
          metadata: {}
        )
      end
      
      def search_params
        params.permit(:name, :industry, :active)
      end
    end
  end
end
```

## Additional Resources

### Books and Documentation

1. **The Rails Way** by Obie Fernandez
2. **Practical Object-Oriented Design in Ruby** by Sandi Metz
3. **Rails Guides**: https://guides.rubyonrails.org/
4. **Rails API Documentation**: https://api.rubyonrails.org/

### Performance Optimization

1. **Bullet Gem**: https://github.com/flyerhzm/bullet
2. **Rack Mini Profiler**: https://github.com/MiniProfiler/rack-mini-profiler
3. **Skylight**: https://www.skylight.io/

### Security Resources

1. **Brakeman**: https://brakemanscanner.org/
2. **Ruby Security Checklist**: https://guides.rubyonrails.org/security.html
3. **OWASP Rails Cheatsheet**: https://cheatsheetseries.owasp.org/cheatsheets/Ruby_on_Rails_Cheat_Sheet.html

### Modern UI Resources

1. **Tailwind CSS**: https://tailwindcss.com/
2. **ViewComponent**: https://viewcomponent.org/
3. **Hotwire**: https://hotwired.dev/
4. **Stimulus JS**: https://stimulus.hotwired.dev/

### Scalability Resources

1. **Strong Migrations**: https://github.com/ankane/strong_migrations
2. **Sidekiq**: https://github.com/mperham/sidekiq
3. **Solid Queue**: https://github.com/rails/solid_queue
4. **Horizontal Scaling with Rails**: https://blog.heroku.com/rails-scale